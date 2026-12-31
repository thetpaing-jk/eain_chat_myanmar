# ထမင်းဝိုင်း — Myanmar Recipes Project Context

The website now uses the Burmese name **ထမင်းဝိုင်း** and the English transliteration **Htamin Waing**. The rename covers the header, footer, accessibility label, and browser titles for home and recipe routes. The Vite build passed.

**Last synchronized:** 2026-12-28 (Asia/Bangkok). This handoff summarizes the planning conversation and the existing project files for future chats. It is not a guarantee of the current live database state.

## Goal and agreed scope

- User's main idea: “ရှိတာနဲ့ ဘာချက်လို့ရမလဲ?” A user chooses ingredients available at home and sees Myanmar dishes they can cook, what else is needed, and the cooking instructions.
- Build a Burmese-first recipe site, not a generic international recipe platform. English names/aliases are useful secondary metadata.
- The user explicitly chose an owned recipe database, with no runtime dependency on third-party recipe APIs, and chose Supabase/PostgreSQL with Docker for local development. Use hosted Supabase for production deployment later.
- The user wants a first catalog of **100 Myanmar recipes**. Preserve the existing 8 starter recipe slugs; prepare the remaining 92 distinct recipes to reach 100 catalog entries. Actual database row counts must be checked before any import, since another chat may have added data.
- Keep the focus on ingredient selection, exact/near matches, recipe details and ordered cooking steps. The current product does not require accounts, favorites, reviews, nutrition, or an AI recipe-generation service.

## Current architecture and files

Project root: `D:\vite_code\myanmar-recipes`.

| Area | Current implementation |
| --- | --- |
| Frontend | Vite 8.4.6, vanilla JavaScript, HTML/CSS (not React or TypeScript at present) |
| Catalog | `src/catalog.js` fetches Supabase REST data and supplies a clearly labelled frontend-only sample fallback |
| Daily recipe | `src/daily-recipe.js` rotates verified recipe slugs at midnight in `Asia/Yangon`; links open `/recipes/<slug>` |
| UI and matching | `src/main.js` handles ingredient search and matching and uses the History API for home and recipe routes. `src/recipe-detail.js` renders recipe details. |
| Styling | `src/style.css`, Noto Sans Myanmar and Fraunces fonts; see `DESIGN.md` for the approved visual direction |
| Hero artwork | `public/images/myanmar-kitchen.webp` and `public/images/myanmar-kitchen-small.webp`; earlier paddy artwork is retained in `public/images/` |
| Backend | PostgreSQL via local Supabase CLI 3.8.0 and Docker Desktop; CLI version pinned in `package-lock.json` |
| Local config | `supabase/config.jsonc`; `.env.example` documents frontend settings, `.env.local` is private and must not be exposed |
| Schema | `supabase/migrations/20261228000100_initial_schema.sql` |
| Seed | `supabase/seed.sql` and `supabase/seeds/catalog-drafts.sql`, loaded via `scripts/seed-local.ps1` / `npm run db:seed`. Both now contain reviewed recipes. |
| Tests | `supabase/tests/schema.test.sql` (pgTAP), `scripts/verify-schema.sql` (transactional integration checks) |
| Additional docs | `PRODUCT.md`, `DESIGN.md`, `README.md`; earlier detailed planning notes at `../myanmar-recipe-website-plan.md` |

### Database schema

Six normalized tables, with constraints, indexes, foreign keys, and RLS. Consult the actual migration as the definitive schema.

| Table | Key data |
| --- | --- |
| `categories` | id, bilingual names, slug |
| `recipes` | id, slug, Burmese/English names, description, category, region, image, prep/cook minutes, servings, difficulty, source URL/license, review status, timestamps |
| `ingredients` | id, canonical Burmese/English name, category, image, pantry-staple flag |
| `ingredient_aliases` | ingredient id, alias, generated normalized alias (NFC, trimmed/collapsed whitespace, case) |
| `recipe_ingredients` | recipe and ingredient IDs, quantity/unit or quantity text, role (`main`, `required`, `optional`), preparation notes, display order |
| `recipe_steps` | recipe id, ordered step number, Burmese instruction, optional image/duration |

Public anonymous/authenticated readers can read verified recipes and their child rows under RLS; no ordinary public writes. Reference tables are readable. Keep service-role keys server-side only. Unreviewed recipes must not be published as verified.

## Matching behavior

- Use canonical ingredient IDs rather than raw string matching. Name and alias search accommodates Burmese variants and English names.
- With nothing selected, the home page shows up to six easy recipes ranked by unique ingredient count and cooking time. Once ingredients are selected, it shows only recipes using a selected non-staple ingredient and puts cookable recipes first, followed by increasing missing ingredient count. Optional ingredients can qualify a match without being required, and the missing count deduplicates ingredient IDs.
- The current UI selects ingredient presence, not available quantities. Recipe quantities are displayed. Quantity-aware matching was discussed for a possible future version, but not explicitly approved.
- Oil and salt are assumed available for matching. Neither counts as missing or qualifies a recipe on its own. Other main and required ingredients must be selected for a recipe to be cookable.
- Ambiguous aliases should be disambiguated rather than arbitrarily mapped to one ingredient. Substitution suggestions are a possible later feature.

## Current progress and validation

**Observed directly from project files on 2026-12-28:**

- Supabase config, pinned CLI dependency, frontend files, build output (`dist/`), initial schema migration, seed SQL, and seed script exist.
- `supabase/seed.sql` holds 8 starter recipes and `supabase/seeds/catalog-drafts.sql` holds 92 additional original Burmese-language drafts. Starter slugs: `tomato-scrambled-eggs`, `garlic-fried-rice`, `potato-curry`, `tomato-and-onion-salad`, `cucumber-chickpea-salad`, `pumpkin-garlic-soup`, `boiled-egg-tomato-curry`, `garlic-water-spinach-stir-fry`.
- `npm run db:seed` applies both files in a single local transaction. The seed preserves existing recipe slugs and editorial edits on reruns. Supabase's local initialization seed list uses the same file order.
- Source validation found 100 distinct slugs and Burmese names across both files, with 686 ingredient lines and 209 ordered steps. The frontend sample fallback is separate from the database catalog.

**Verified against local Supabase on 2026-12-28:**

- Imported 100 drafts from an empty catalog. SQL confirmed 0 verified recipes, 11 categories, 94 canonical ingredients, 51 aliases, 686 ingredient lines, and 209 steps. Every recipe had a main ingredient and at least two steps. A second import left all catalog table rows identical.
- The anonymous role returned 0 recipes, 0 linked ingredient rows, and 0 steps. The public recipe REST endpoint returned HTTP 200 and an empty array. `npm run db:test` reported 10 passing pgTAP tests and `scripts/verify-schema.sql` passed its rollback-only integration checks.
- Recipe editorial review and practical cooking tests are pending. The public frontend continues to show its labelled fallback until recipes are reviewed and verified.

**`Main.png` UI update:**

- Implemented the supplied kitchen composition, illustrated ingredient tiles and recipe-card grid in the existing Vite frontend. The initial view shows up to 10 ingredients and 6 recipes, with controls to reveal more. Selection, search, cookable count, filters, match badges and expandable instructions remain interactive. The frontend-only fallback contains seven examples.
- Browser verification covered desktop and mobile layouts, including a 320-pixel viewport, reduced motion, hover, keyboard navigation, search, filtering, pagination, and successful local Supabase REST calls. SQL reconfirmed the local database has 100 drafts. No draft was promoted as part of the visual update.

**Local Supabase and daily recipe update:**

- The frontend now displays the verified rows and their available ingredients from Supabase. The illustrated chalkboard shows one recipe per Myanmar calendar day. Its link opens the corresponding recipe, including on a direct page load. The chalkboard shows an empty state if the live catalog is unavailable. Only the main finder uses the labelled frontend fallback in that case.
- Editorially reviewed and verified four local plant-based recipes: `cabbage-turmeric-stir-fry`, `okra-garlic-pan-fry`, `pumpkin-garlic-soup`, and `red-lentil-garlic-dal`. Checked source ownership, ingredient coverage, amounts, cooking instructions, and produce handling. Added relevant produce washing and preparation details. Practical cooking tests are pending. The seed records these review statuses for fresh local databases and preserves existing rows on reruns.
- Local SQL verified 100 recipes total, with 4 verified and 96 drafts. The anonymous role returned only the four reviewed recipes. Browser checks passed for the live catalog, recipe link and direct reload, keyboard focus, mobile layout, offline empty state, and the transition across a simulated Yangon midnight from different browser time zones. `npm run build` passed.

**Full catalog editorial review:**

- Compared all live recipes to their seed records before editing. Reviewed the remaining 96 Burmese recipes for source provenance, measured ingredients, agreement between ingredient lists and steps, practical method, and food-safety guidance. Updated relevant preparation, safe endpoints, and handling notes, including for cooked rice, stuffed squid, bamboo shoots, taro, and bitter bottle gourd. No practical cooking trials were performed.
- Published the 96 reviewed recipes to the local database in one transaction. The local catalog and seed files now contain 100 verified recipes, 686 linked ingredient entries, and 209 ordered steps. The anonymous role returned 100 unique recipes. No production database or deployment was changed.
- The browser loaded all 100 recipes from local Supabase. Verified pagination, a mobile daily link for a recipe outside the initial page, direct reload, and one complete 100-day rotation with no repeated recipe. The production frontend build, repeat seed import, and database tests passed.

**Numbered recipe pagination:**

- Recipe results show up to six per page with page numbers and previous/next controls. Filters and pantry selection changes restart at page one. Daily-recipe and direct recipe links open the correct page and expand the target card. Ingredient expansion keeps its existing Show More control.
- Browser checks covered all 100 recipes across 17 pages, boundary controls, filter and selection resets, 320-pixel mobile layout, recipe links and offline sample results. `npm run build` passed.

**Home recipe states and desktop layout:**

- The unselected recipe list is capped at six and hides match-specific controls. Matching results retain numbered pages, display names for one or two missing ingredients, and offer a reset action for an empty match. The 960px-and-up layout uses a sticky, internally scrolling 320px pantry with three tiles across and two recipe cards per row. Smaller screens keep the stacked layout.
- Daily and direct recipe links open a recipe dialog independently of the visible results. Browser checks used the live catalog to verify initial ranking, pantry-only empty state, reset, Burmese counts, named and cookable badges, all matching pages, sticky sidebar, mobile layout, and recipe links. `npm run build` passed.

**Recipe detail pages:**

- The hero has a single pantry button and uses the measured sticky-header height as its scroll offset. The whole recipe card and its visible action open `/recipes/<slug>`. UUID routes and legacy recipe fragments resolve to recipe details as well. Home History entries preserve ingredient selections, active filter, page, search and scroll position when returning from a detail page.
- The detail view uses the supplied `Detail@1x.png` layout and displays original, ordered Supabase steps with a completion count. Ingredients and steps stack on mobile. Optional ingredients and staple highlighting are retained. Difficulty appears when present, and serving controls require numeric amounts for every ingredient. A bowl is displayed when no photo is available. The schema has no separate tips field.
- Browser verification covered live recipe cards, direct access and reload, header and browser Back, state and exact scroll restoration, original step text, completion, serving adjustments, missing recipes, legacy links and a 320px mobile viewport. `npm run build` passed.
- The `အိမ်ချက်ဟင်း` label sits above the dish title as in `Detail@1x.png`. Browser checks at 320px and 1440px confirmed the label clears the title. The build passed.
- Completing the final unchecked step opens a native success dialog with a clay pot, three lid rattles, rising steam, and one confetti burst. The dialog reuses the recipe return navigation and supports Tab wrapping, Escape, backdrop dismissal, and focus restoration to the triggering step. Reduced-motion rules disable the celebration animations.
- Browser checks with the live mohinga recipe verified partial completion, the final-tick trigger, reopening after re-ticking, focus wrapping and restoration, Escape, the backdrop and close button, Home, and no automatic reopening on reload or browser Back. The browser stylesheet confirmed the reduced-motion overrides. `npm run build` passed.

**Recorded earlier in the plan / reported by user:**

- Another chat set up Docker/Supabase, applied migration `20261228000100`, recorded 10 pgTAP tests and SQL integration checks passing, and recorded successful localhost Studio and REST responses. At that earlier point the catalog was empty; a seed file was created subsequently. The user confirmed DB creation in another chat.
- The initial work in this chat had Docker startup and npm registry connectivity errors. A later live check returned `permission denied` for `dockerDesktopLinuxEngine`. Thus this chat could inspect files but could not re-verify live container health, test results, or actual recipe row count. Do not interpret this as proof the user's Docker stack is down; check permissions/status in the current environment.
- No production Supabase project or cloud deployment has been confirmed in this conversation.

## Recipe dataset plan and editorial review

Target 100 distinct Myanmar recipes total. Proposed distribution, not a rigid user-approved quota: 25 meat curries, 15 fish/seafood, 15 vegetables, 10 salads, 10 soups, 10 egg dishes, 10 rice/noodles, 5 fish-paste/dips. Adapt to the existing 8 entries and avoid duplicate dishes/near-identical variants.

References previously investigated:

- [Burma Project Ideas](https://burma-project-ideas.vercel.app/burmese-recipes): 60 JSON records, 59 distinct trimmed names. Fields: `Guid`, `Name`, `Ingredients`, `CookingInstructions`, `UserType`; ingredients are unstructured strings, not a ready matching schema. Usage/republication rights not confirmed. No live dependency.
- [Burmese Cookbook](https://burmesecookbook.com/recipes/): website listed 144 recipes when researched. [Wutyee Food House](https://www.wutyeefoodhouse.com/), [Sui at Home](https://www.suiathome.com/), [MyFood Myanmar](https://myfoodmyanmar.com/recipes), [Hsa*ba](https://hsaba.com/recipes), and [Fabulous Fusion Food](https://www.fabulousfusionfood.com/myanmar.php) (38 listed) are possible reference sites; not automatically licensed datasets.
- [Burmese Foods](https://burmese-foods.vercel.app/) overlaps some Burma Project Ideas recipes; do not count it as an independent data source. Foodashi documents Burmese cuisine but requires a key and data count was not confirmed; TheMealDB's Burmese filter returned `meals: null` when tested. Neither is required.

Suggested implementation: prepare original or rights-cleared Burmese recipes and canonical ingredients, aliases, quantities, roles and ordered steps, validate completeness and unique slugs, and support an idempotent import that preserves editorial edits. Do not bulk-copy website text or images; check provenance and reuse rights. Newly generated or unreviewed entries should be `draft` until recipe quality, completeness, food safety, and rights are reviewed. Clearly distinguish a 100-record draft dataset from 100 published/verified records. Keep database migrations separate from content import.

## Design direction

Read `DESIGN.md` for the detailed contract. The current **ထမင်းဝိုင်း** design follows the user's `Main.png` reference: a hand-drawn Myanmar kitchen, paper cream, paprika red and cobalt blue, ingredient tiles, recipe cards, and tactile hover and press effects with reduced-motion support.

The header uses the original rice-stalk mark beside the wordmark. Its sway responds to hover and keyboard focus and respects reduced motion. Browser checks verified the interaction and the 320-pixel header layout. The frontend build passed.

Recipe detail pages use `public/images/rice-wallpaper.svg`, a staggered cobalt rice-stalk pattern on cream based on the user's Extras reference. Browser checks verified full-width coverage, step interactions, 320px and 1440px layouts, and the home/detail scope. The frontend build passed.

The detail wallpaper now drifts diagonally, with reduced-motion support. Dish titles scale to the intro column and wrap at word boundaries where possible. The photo or bowl, step cards, and serving controls respond to hover. Browser checks verified the reported omelette title fits on one desktop line, mobile titles stay within the viewport, the wallpaper animates, and steps can still be completed. The build passed.

The home and detail controls now reveal the original rice stalk at the lower-right corner on hover or keyboard focus, inspired by the reference site's paw reveal. Browser checks covered the hero control, recipe cards, step cards, serving controls, keyboard focus, and a static reveal with reduced motion. The build passed.

### Ingredient illustrations

- The ingredient picker now has 94 distinct inline SVGs for the 94 catalog ingredients. It matches canonical Burmese names after Unicode normalization. New artwork in `src/pantry-drawings.js` uses the existing palette and ink outlines, with category fallback available for future unmapped ingredients.
- Verified coverage against both seed files and the 14 frontend sample ingredients. The running local preview rendered 94 distinct icons with zero missing, and the existing water spinach selection remained active. `npm run build` passed.

## Run and verify

From the existing project root:

```powershell
npm ci
npm run db:setup
npm run db:status
npm run db:seed
npm run db:test
npm run dev
npm run build
```

Docker Desktop Linux engine must be running and reachable for database commands. First installs/image pulls need internet. Typical local URLs: frontend `http://127.0.0.1:5173`, Studio `http://127.0.0.1:54323`. Follow `README.md` for other setup and tests; do not reset or deploy a database automatically.

## Approved plan: recipe images for the 100-dish catalog

The user approved the AI-generated image workflow and asked to continue with the remaining dishes, integrate the illustrations, and update local Supabase. Use the existing hand-drawn Myanmar illustration aesthetic. Generation uses built-in ImageGen.

1. Read the current verified recipe catalog and use its existing slugs, dish names and ingredients. Inspect the card and detail image slots before choosing a crop. Preserve all recipe content and slugs.
2. Generate five individual pilot images for representative dishes (for example, soup/noodles, curry, salad, fried dish and snack, as available in the catalog). Compare them with the existing kitchen illustration and show them to the user. Approved direction: consistent hand-inked Myanmar food illustrations matching the existing visual language. Confirm sample framing and cultural/ingredient accuracy before generating the other 95.
3. Build a reusable prompt template from each recipe's actual name, ingredients and preparation. Depict the finished dish faithfully, with a consistent composition, scale, background and palette; no text, watermark, branding, unrelated ingredients or misleading garnishes. Keep the dish identifiable and centered in a crop-safe composition. AI-generated images are illustrative, not documentary photos of cook-tested recipes.
4. After pilot approval, process the remaining recipes in batches using an available image generation tool or a separately authorized image API. Review each output for dish accuracy, visual consistency, duplicate assets and artifacts. Retry failed or rejected items only. Keep a manifest with slug, prompt, generation method, asset path, AI-generated provenance and review status. Never launch a paid API batch or use credentials without explicit approval of the provider and estimated cost.
5. Optimize approved assets to WebP and store them by slug at `public/images/recipes/<slug>.webp` for local development. Use an idempotent, slug-keyed update to the existing recipe `image_url` field; preserve existing images and editorial data. Check both recipe cards and details; keep the existing bowl fallback for unavailable images. Do not require a third-party image API at runtime.
6. Verify that all 100 unique recipe slugs have matching, approved, nonduplicate images; confirm local URLs resolve, layouts remain responsive, and `npm run build` passes. Check the actual local database if Docker permits. For later hosted Supabase deployment, upload approved images to Storage and update image URLs using a migration/import workflow; do not reset, publish or deploy automatically.

### Phase 1 samples

- Confirmed the two seed files contain 100 recipes marked verified. Selected Mohinga (`mohinga`), Chicken and Potato Curry (`chicken-potato-curry`), Pickled Tea Leaf Salad (`lahpet-thoke`), Garlic Water Spinach (`garlic-water-spinach-stir-fry`), and Coconut Rice (`coconut-rice`) to cover a noodle soup, curry, salad, stir-fry, and rice dish.
- Generated one original PNG per recipe with built-in ImageGen. Each prompt uses the catalog ingredients and preparation. The kitchen artwork set the palette and ink style. The mohinga image set the framing, bowl, paper surface, and lighting for the other four.
- Inspected all five illustrations for recognizable finished dishes, consistent framing and style, and visible extras or lettering. The water spinach depicts the version without optional chili. The examples are AI illustrations.
- Saved slug-named PNGs and a prompt and provenance manifest under `recipe-image-review/`. The follow-up request to generate the remaining illustrations and integrate the catalog authorized use of these five as the pilot.

### Catalog integration

- `scripts/prepare-recipe-images.py` makes visual review sheets and encodes accepted sources as slug-named WebP files under `public/images/recipes/`. The manifest records the prompt, provenance, review status and WebP hash for each accepted image.
- Recipe cards and detail pages use the same rendering code and the existing Supabase `image_url` field, with the bowl available if a URL is missing or fails. Illustrated cards reserve a 16:10 crop and detail pages retain the existing layout.
- `scripts/link-local-recipe-images.ps1` links reviewed assets to verified local recipes by exact slug. The transaction preserves existing nonmatching URLs and every recipe field other than `image_url`, including `updated_at`.
- The live database had 100 verified recipes and zero image URLs at the start. The first 15 WebPs were checked over HTTP, and the local browser loaded the mohinga detail image and the water spinach card image. The egg curry detail retained step completion, and a dish without an illustration showed the bowl.
- Image generation remains paused. All 71 visually reviewed WebPs are linked in local Supabase. The latest transaction added 12 links and verified every other recipe field remained identical. All 12 WebP responses matched their manifest hashes, and all 12 images loaded visibly on their corresponding local recipe detail pages.
- The user supplied the final 23 source PNGs in `myanmar-recipes-db-starter1.zip`. Filenames and order matched `recipe-image-review/generation-handoff.md`. Visually checked and encoded these and the six previously pending illustrations. The manifest records the archive provenance and asset hashes.
- Local Supabase now links all 100 verified recipes to distinct WebPs. The final transaction added 29 links and verified all other recipe fields remained identical. The local website served all 100 WebPs with hashes matching the manifest, and `npm run build` passed.

## Open decisions and next work

The browser tab favicon uses the existing rice-stalk SVG. The shared HTML entry applies it to the homepage and recipe routes. The Vite build includes the favicon link and SVG asset.

Added estimated kcal per serving to the recipe detail page for all 104 local recipes and drinks. Migration `20261228000400_recipe_energy.sql` records 97 food references and recipe-specific edible gram conversions, with proxy and yield assumptions where needed. It computes the estimate through Supabase and suppresses it when the original measured ingredients or base servings change. Optional ingredients are excluded and measured oil and sugar are included. No existing recipe data was rewritten. The local public catalog loader returned 104 estimates, four hand-calculated sample values matched, all 10 database checks and the Vite build passed, and browser checks confirmed Burmese kcal labels at 390px and 1280px. Values are editorial estimates, not laboratory measurements. Production deployment requires both the fruit drink and energy migrations before the updated frontend is released.

Added four original fruit drinks (watermelon, pineapple, ripe mango, and limeade) through migration `20261228000300_fruit_drinks.sql`. Each makes two servings and includes measured ingredients, three steps, and an estimated preparation time. Instructions were editorially checked and have not been kitchen-tested. The existing ingredient matcher includes the drinks, and the detail page labels their time as preparation time. The local migration succeeded, all 10 database tests passed, the frontend catalog loader fetched all 104 recipes and validated the four drinks against the local public API, and the Vite build passed. The drink migration and UI change await production deployment approval.

The 100 verified seed recipes now include a beginner preparation and heat guide, estimated preparation and cooking times, and a dish-specific doneness check. Existing ingredient amounts and cooking instructions are preserved. A guarded migration adds the two guidance steps to existing verified recipes, keeps their original instruction rows, and rejects unexpected prior edits. The offline onion-lentils sample also has measured, timed steps. Source validation compared all 100 recipes to the prior catalog. The migration ran on local Supabase and its public frontend loader returned 100 recipes and 409 steps. The Vite build and all 10 database checks passed. The timing estimates are editorial guidance and have not been cook-tested.

Fixed mobile ingredient-sheet clipping by constraining both dialog grid widths and keeping horizontal overflow inside the category rail. Local browser checks at 320px and 390px verified the header, search, three-column grid, and results button remain inside the sheet after moving focus through the category pills. The Vite build passed.

The mobile picker button reads “အိမ်မှာရှိတာတွေရွှေးမယ်”. The hero action opens the same sheet below 960px and keeps its pantry anchor on desktop. Browser checks at 390px and 1100px verified both behaviors and focus return to the hero action after closing the sheet. The Vite build passed.

The home page has a full-width decorative band after the hero. CSS loops two equal Burmese phrase groups over 30 seconds and moves an original inline SVG clay pot back and forth over 24 seconds. Reduced motion displays one static phrase group and centers the pot. The local browser confirmed placement, widths, colors, timing, and reduced-motion rules. The Vite build passed.

The homepage hero uses the user-supplied five-second steam video as a muted inline loop. At 960px and above, the video fills a full-width 16:9 scene with the copy over its left wallpaper. Below 960px the copy stacks above the 16:9 scene. The chalkboard and paper sign use percentage anchors. A 1920×1080 still from the same clip matches the video framing while loading, on failure, and when reduced motion is enabled. Playback starts in view and pauses when offscreen or in a hidden tab.

The local Supabase address refused connections during testing. The frontend falls back to the sample catalog in that condition, whose recipes have IDs rather than the slugs required for daily rotation. The chalkboard now chooses one random recipe from the available catalog when there is no daily pick and links by slug or ID. Browser checks at 1440, 960, 959, and 375px verified the fold layout, 16:9 media, and a working offline chalkboard link. The Vite build passed.

Below 960px the ingredient picker opens in a native bottom-sheet dialog. It reuses the desktop search and ingredient grid, adds category pills and removable selected chips, and updates the recipe list as selections change. The results button closes the sheet and moves focus to the recipe list. Browser checks at 375px confirmed category and search filtering, both cookable-count labels, reset, chip removal, focus wrapping, backdrop, Escape, and browser Back. At 960px the sticky desktop sidebar remains active. The Vite build passed.

The picker ranks its first 12 ingredients by the number of recipes that use them and lists collapsed categories underneath. Oil and salt are omitted from the picker and treated as available. Desktop chips expand past two rows with a count button. Both layouts share search shortcuts and the suggestion based on recipes with exactly one missing required ingredient. Selection is stored per catalog in localStorage and validated against the available non-staple ingredients. The local browser with the sample catalog verified the two-row limit, expansion, suggestion and add behavior, persistence after reload, staple exclusion, and keyboard search on desktop and mobile. The Vite build passed.

1. Cook-test representative recipes and revise timing or quantities based on results. The current 100 entries are editorially reviewed.
2. Preserve existing slugs and editorial edits when updating catalog content.
3. Continue checking the frontend matching flow with realistic kitchen selections as the catalog changes.
4. Clarify whether quantity-aware matching, explicit staple toggles, substitutions, or extra languages are desired before expanding their scope.
5. The local recipe image catalog is complete. Any future hosted image transfer belongs with the deployment work below.
6. Later: deploy frontend (Vercel proposed) and migrate to hosted Supabase; handle public keys, storage assets, verified content, and policies separately. No deployment until explicitly requested.

Production preparation started after the user raised deployment. The Vercel rewrite supports direct recipe routes and upload exclusions cover local environment files and review sources. The local build passed and contains 100 WebPs. GitHub `thetpaing-jk/eain_chat_myanmar` main was verified at `5ba9f54`.

Hosted Supabase project `hitiswoephxwfcejzzbj` is linked. Reviewed the dry run, applied the initial schema migration and both verified catalog seeds, and uploaded the 100 WebPs to the public `recipe-images` bucket. Linked each recipe by exact slug. Verified the production public API returned 100 recipes and all 100 WebPs matched the manifest hashes.

Vercel project `thetpaing-jks-projects/eain_chat_myanmar` is linked. Set the production Supabase URL and publishable key and redeployed to `https://eainchatmyanmar.vercel.app/`. Verified the live bundle points to hosted Supabase, its public client key serves all 100 recipes and image links, and the direct mohinga route and hosted image return HTTP 200.

When finishing a meaningful task, update this file with exact changes, validation evidence, blockers, and the next task. Preserve another chat's edits and do not rely solely on remembered conversation history.
