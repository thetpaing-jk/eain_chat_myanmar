-- Initial recipe catalog. Apply through the Supabase CLI.
begin;

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  name_mm text not null unique check (btrim(name_mm) <> ''),
  name_en text,
  slug text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);

create table public.recipes (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  name_mm text not null check (btrim(name_mm) <> ''),
  name_en text,
  description_mm text,
  category_id uuid not null references public.categories(id) on delete restrict,
  region text,
  image_url text,
  prep_minutes integer check (prep_minutes >= 0),
  cook_minutes integer check (cook_minutes >= 0),
  servings integer check (servings > 0),
  difficulty text check (difficulty in ('easy', 'medium', 'hard')),
  source_url text,
  source_license text,
  review_status text not null default 'draft' check (review_status in ('draft', 'verified', 'archived')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.ingredients (
  id uuid primary key default gen_random_uuid(),
  name_mm text not null unique check (btrim(name_mm) <> ''),
  name_en text,
  category text not null check (btrim(category) <> ''),
  image_url text,
  is_pantry_staple boolean not null default false
);

create table public.ingredient_aliases (
  id uuid primary key default gen_random_uuid(),
  ingredient_id uuid not null references public.ingredients(id) on delete cascade,
  alias text not null check (btrim(alias) <> ''),
  normalized_alias text generated always as (lower(regexp_replace(btrim(normalize(alias, NFC)), '[[:space:]]+', ' ', 'g'))) stored,
  unique (ingredient_id, normalized_alias)
);

create table public.recipe_ingredients (
  id uuid primary key default gen_random_uuid(),
  recipe_id uuid not null references public.recipes(id) on delete cascade,
  ingredient_id uuid not null references public.ingredients(id) on delete restrict,
  quantity numeric(12,3) check (quantity > 0),
  unit text,
  quantity_text text,
  role text not null default 'required' check (role in ('main', 'required', 'optional')),
  preparation_note text,
  sort_order integer not null check (sort_order > 0),
  unique (recipe_id, sort_order),
  check (quantity is null or (unit is not null and btrim(unit) <> ''))
);

create table public.recipe_steps (
  id uuid primary key default gen_random_uuid(),
  recipe_id uuid not null references public.recipes(id) on delete cascade,
  step_number integer not null check (step_number > 0),
  instruction_mm text not null check (btrim(instruction_mm) <> ''),
  image_url text,
  duration_minutes integer check (duration_minutes >= 0),
  unique (recipe_id, step_number)
);

create index recipes_category_idx on public.recipes(category_id);
create index recipes_verified_idx on public.recipes(category_id, name_mm) where review_status = 'verified';
create index ingredients_category_idx on public.ingredients(category);
create index ingredient_aliases_normalized_idx on public.ingredient_aliases(normalized_alias);
create index recipe_ingredients_lookup_idx on public.recipe_ingredients(ingredient_id, recipe_id);
create index recipe_ingredients_roles_idx on public.recipe_ingredients(recipe_id, role, ingredient_id);

create function public.set_recipe_updated_at() returns trigger
language plpgsql set search_path = '' as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

create trigger recipes_set_updated_at before update on public.recipes
for each row execute function public.set_recipe_updated_at();

-- Public catalog is read-only; unverified recipes and their child rows are hidden.
alter table public.categories enable row level security;
alter table public.recipes enable row level security;
alter table public.ingredients enable row level security;
alter table public.ingredient_aliases enable row level security;
alter table public.recipe_ingredients enable row level security;
alter table public.recipe_steps enable row level security;

revoke all on table public.categories, public.recipes, public.ingredients,
  public.ingredient_aliases, public.recipe_ingredients, public.recipe_steps from public, anon, authenticated;
grant select on table public.categories, public.recipes, public.ingredients,
  public.ingredient_aliases, public.recipe_ingredients, public.recipe_steps to anon, authenticated;
grant select, insert, update, delete on table public.categories, public.recipes, public.ingredients,
  public.ingredient_aliases, public.recipe_ingredients, public.recipe_steps to service_role;

create policy categories_read on public.categories for select to anon, authenticated using (true);
create policy ingredients_read on public.ingredients for select to anon, authenticated using (true);
create policy ingredient_aliases_read on public.ingredient_aliases for select to anon, authenticated using (true);
create policy recipes_read_verified on public.recipes for select to anon, authenticated using (review_status = 'verified');
create policy recipe_ingredients_read_verified on public.recipe_ingredients for select to anon, authenticated
  using (exists (select 1 from public.recipes r where r.id = recipe_id and r.review_status = 'verified'));
create policy recipe_steps_read_verified on public.recipe_steps for select to anon, authenticated
  using (exists (select 1 from public.recipes r where r.id = recipe_id and r.review_status = 'verified'));

commit;
