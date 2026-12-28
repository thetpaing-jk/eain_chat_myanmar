$ErrorActionPreference = 'Stop'
$seedFiles = @('../supabase/seed.sql', '../supabase/seeds/catalog-drafts.sql')
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$statements = foreach ($seedFile in $seedFiles) {
    Get-Content -LiteralPath (Join-Path $PSScriptRoot $seedFile) -Encoding UTF8 -Raw
}

(@('begin;') + $statements + @('commit;') -join "`n") |
    docker exec -i -e PGCLIENTENCODING=UTF8 supabase_db_myanmar-recipes psql -U postgres -d postgres -v ON_ERROR_STOP=1

if ($LASTEXITCODE -ne 0) {
    throw 'The local catalog import failed. Check the Docker-backed Supabase stack and the SQL error above.'
}
