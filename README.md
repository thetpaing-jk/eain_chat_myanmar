# ထမင်းဝိုင်း · Myanmar Recipes

Choose the ingredients you have, see which Myanmar dishes you can cook and what's missing, and open the cooking steps. The Burmese-first frontend reads verified recipes from the project's Supabase catalog.

## Run the frontend

1. Run `npm ci` and `npm run dev` from this directory. Open [the recipe finder](http://127.0.0.1:5173/).
2. To connect the local catalog, copy `.env.example` to `.env.local` and fill in the publishable key from `npm run db:status`. Restart Vite after editing the file.
3. Build the frontend with `npm run build`.

An explicitly labelled sample catalog is shown when no database is configured, the verified catalog is empty, or Supabase cannot be reached. Sample recipes stay in the frontend and are never inserted into the database.

The kitchen chalkboard shows a verified recipe from the live Supabase catalog, rotating by Myanmar calendar day (`Asia/Yangon`). The chalkboard and recipe cards open stable `/recipes/<slug>` URLs. When deploying the Vite build, serve `index.html` for these routes so direct visits and refreshes reach the client router.

## Local setup (Windows)

1. Start Docker Desktop and wait for the Linux engine to be ready.
2. Open a PowerShell terminal in this directory (`D:\vite_code\myanmar-recipes` on the current PC).
3. Run `npm run db:setup`. It installs the Supabase CLI from `package-lock.json` if needed, starts the Docker-backed stack, and prints the connection details. Internet access is needed for the first install and image download. Supabase applies the SQL migration on the first start.
4. Open the Studio URL shown by the CLI (normally `http://127.0.0.1:54323`).
5. Run `npm run db:test` for the Supabase pgTAP smoke test. For full SQL integration checks, execute `scripts/verify-schema.sql` against the local development database using `psql -v ON_ERROR_STOP=1` and the local DB URL printed by `supabase status`. It inserts test rows, validates behavior, and rolls back. Do not run it on production.
6. Stop the local stack with `npm run db:stop` when done. Start it again with `npm run db:start`.

On Docker Desktop, use **Default local port binding** so the Windows listeners are reachable only from this machine. Supabase CLI expects its default Docker network for `db:test`. Use a publishable key for frontend environment variables. [Docker Desktop settings reference](https://docs.docker.com/desktop/enterprise/hardened-desktop/settings-management/settings-reference/#port-binding-behavior)

Local analytics is disabled. Its log collector expects a Docker API endpoint on Windows that this setup leaves disabled.

## Local recipe catalog

Run `npm run db:seed` with local Supabase running. The import loads the eight starter recipes from `supabase/seed.sql` and 92 additional recipes from `supabase/seeds/catalog-drafts.sql`. It runs in one transaction and preserves existing records when rerun. The initial catalog contains 100 editorially reviewed recipes. Only verified recipes appear in the public UI, and all 100 qualify for the daily rotation.

The Burmese recipes were authored for this project. Cooking has yet to be tested. Review references cover [produce handling](https://www.fda.gov/food/buy-store-serve-safe-food/selecting-and-serving-produce-safely), [minimum internal temperatures](https://www.foodsafety.gov/food-safety-charts/safe-minimum-internal-temperatures), [stuffed seafood](https://www.fda.gov/media/164194/download#page=84), [cooked rice](https://www.food.gov.uk/print/pdf/node/4286#page=2), [bamboo shoots](https://www.foodstandards.gov.au/consumer/prevention-of-foodborne-illness/cassava), [edible taro](https://www.cfs.gov.hk/english/multimedia/multimedia_pub/multimedia_pub_fsf_243_03.html), and [bitter bottle gourds](https://www.hokeniryo1.metro.tokyo.lg.jp/shokuhin/eng/dokusou/28.html).

## Schema

| Table | Purpose |
| --- | --- |
| categories | Recipe classifications |
| recipes | Recipe metadata and publication state |
| ingredients | Canonical ingredient dictionary |
| ingredient_aliases | Search aliases, normalized automatically (NFC, whitespace, case) |
| recipe_ingredients | Many-to-many recipe ingredient association; main, required, optional; quantitative or free-text amounts; ordered lines |
| recipe_steps | Ordered instructions |

Every table has RLS. Anonymous and authenticated readers can only read verified recipes and their associated ingredient rows and steps. Reference tables are readable. Regular users have no writes. Trusted database administration uses Studio or a secure backend with elevated permissions. Publish recipes after reviewing quality, food safety, and rights. When an alias matches multiple ingredients, the user should choose which ingredient they meant.

## Future deployment

Link a hosted Supabase project, inspect `npx supabase db push --dry-run`, and apply migrations only when ready. Import reviewed recipes, configure Storage for recipe images as needed, and set the frontend's Supabase URL and publishable key for that project.
