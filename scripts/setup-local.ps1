$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
docker info --format '{{.ServerVersion}}'
if ($LASTEXITCODE -ne 0) { throw 'Start Docker Desktop and wait for the Linux engine before running this script.' }
if (-not (Test-Path 'node_modules/.bin/supabase.cmd')) {
    npm ci --include=dev
    if ($LASTEXITCODE -ne 0) { throw 'Supabase CLI installation failed. Check npm registry connectivity.' }
}
if (-not ((Test-Path 'supabase/config.toml') -or (Test-Path 'supabase/config.jsonc'))) {
    npx supabase init
    if ($LASTEXITCODE -ne 0) { throw 'Supabase init failed.' }
}
npm run db:start
if ($LASTEXITCODE -ne 0) { throw 'Local Supabase did not start.' }
