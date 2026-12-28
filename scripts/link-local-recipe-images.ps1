$ErrorActionPreference = 'Stop'

$manifestPath = Join-Path $PSScriptRoot '../recipe-image-review/manifest.json'
$publicPath = Join-Path $PSScriptRoot '../public'
$manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
$linkedAssets = @($manifest.samples | Where-Object { $_.reviewStatus -in @('approved pilot', 'visually reviewed') })
if ($linkedAssets.Count -eq 0) {
    throw 'The image manifest has no reviewed assets to link.'
}

$slugs = [System.Collections.Generic.HashSet[string]]::new()
$values = foreach ($entry in $linkedAssets) {
    $slug = $entry.slug
    if ($slug -cnotmatch '^[a-z0-9]+(?:-[a-z0-9]+)*$' -or -not $slugs.Add($slug)) {
        throw "Invalid or duplicate recipe slug in image manifest: $slug"
    }
    $asset = "images/recipes/$slug.webp"
    if ($entry.webPath -cne "/$asset" -or -not (Test-Path -LiteralPath (Join-Path $publicPath $asset) -PathType Leaf)) {
        throw "Missing local WebP for $slug."
    }
    "('$slug', '/$asset')"
}
$imageRows = $values -join ",`n"

# Preserve updated_at as well as editorial fields during this local asset backfill.
# The trigger change and checks are transactional and take place under one lock.
$sqlTemplate = @'
begin;
lock table public.recipes in access exclusive mode;
create temporary table recipe_image_links (slug text primary key, image_url text not null) on commit drop;
insert into recipe_image_links values
__IMAGE_ROWS__;

do $checks$
begin
  if exists (
    select 1 from recipe_image_links i left join public.recipes r on r.slug = i.slug
    where r.id is null or r.review_status <> 'verified'
  ) then
    raise exception 'An image slug has no verified local recipe';
  end if;
  if exists (
    select 1 from recipe_image_links i join public.recipes r on r.slug = i.slug
    where nullif(btrim(r.image_url), '') is not null and r.image_url <> i.image_url
  ) then
    raise exception 'An existing recipe image URL would be replaced';
  end if;
end
$checks$;

create temporary table recipe_before_images on commit drop as
select id, to_jsonb(r) - 'image_url' as other_fields from public.recipes r;

alter table public.recipes disable trigger recipes_set_updated_at;
update public.recipes r set image_url = i.image_url
from recipe_image_links i where i.slug = r.slug and r.image_url is distinct from i.image_url;
alter table public.recipes enable trigger recipes_set_updated_at;

do $verify$
begin
  if exists (
    select 1 from recipe_before_images b full join public.recipes r on r.id = b.id
    where b.id is null or r.id is null or b.other_fields is distinct from (to_jsonb(r) - 'image_url')
  ) then
    raise exception 'A recipe field other than image_url changed';
  end if;
  if exists (
    select 1 from recipe_image_links i join public.recipes r on r.slug = i.slug
    where r.image_url is distinct from i.image_url
  ) then
    raise exception 'A local recipe image URL does not match the manifest';
  end if;
end
$verify$;

select count(*) as linked_local_recipe_images
from recipe_image_links i join public.recipes r on r.slug = i.slug and r.image_url = i.image_url;
commit;
'@
$sql = $sqlTemplate.Replace('__IMAGE_ROWS__', $imageRows)
$sql | docker exec -i supabase_db_myanmar-recipes psql -X -U postgres -d postgres -v ON_ERROR_STOP=1
if ($LASTEXITCODE -ne 0) {
    throw 'The local recipe image update failed and was rolled back.'
}
