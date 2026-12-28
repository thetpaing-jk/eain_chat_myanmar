# Myanmar Recipes — agent instructions

## Start here

- Read `PROJECT_CONTEXT.md` when starting a new conversation in this project. It records agreed requirements, current implementation, prior work, and open decisions.
- Read `PRODUCT.md`, `DESIGN.md`, and `README.md` as relevant. Inspect actual source files, migrations, and package scripts before editing; the working tree takes precedence over stale documentation. Inspect `../myanmar-recipe-website-plan.md` for earlier planning history if needed.
- Work in the existing `myanmar-recipes` directory. Do not recreate the project, database, or frontend in a new folder.

## Product and engineering rules

- Burmese-first interface. The core experience is selecting ingredients a user already has, finding Myanmar dishes they can make or nearly make, and reading the cooking steps.
- Own PostgreSQL recipe catalog: local Supabase via Docker for development; managed Supabase for deployment. Do not introduce a dependency on third-party recipe APIs.
- Preserve the existing Vite/vanilla JavaScript frontend and design direction unless the user explicitly requests a change. Do not replace it based on an earlier proposed React stack.
- Keep the normalized six-table schema and make schema changes through versioned SQL migrations. Use stable ingredient IDs, explicit main/required/optional roles, and deduplicate required ingredient IDs when matching.
- Only expose reviewed recipes under RLS; do not label newly drafted or generated recipes as verified without review. Keep sample frontend fallback distinct from database data. Use original or rights-cleared content and assets.
- Never expose service-role keys, secrets, or `.env.local` contents. Follow local/production separation. Do not reset databases, delete existing recipes, or deploy to production without the user's approval.
- Prefer existing project scripts. Verify `npm run build` when changing frontend code, and use `npm run db:test` plus local integration checks when changing the schema. If Docker or network permissions block testing, say so; do not claim that tests passed.

## Keep context current

- After meaningful changes, update the status, decisions, validation, and next work in `PROJECT_CONTEXT.md`. Leave unrelated sections intact. Record user-reported or previously recorded results separately from checks actually run in the current session.
- Preserve another chat's changes. Reread relevant files before changing them, and do not overwrite concurrent work. Ask before committing to a major unresolved product choice. Planning-only requests must not implement changes.
