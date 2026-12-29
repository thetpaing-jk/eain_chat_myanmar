# ထမင်းဝိုင်း

The user-provided `Main.png` sets the current direction. The first viewport pairs oversized Burmese type and two tactile buttons with a hand-drawn Myanmar kitchen. From 960px up, a 320px sticky pantry scrolls internally with three ingredient tiles per row. Recipe cards use two columns alongside it, with solid-color bowl illustrations and readable match labels. The layout stacks below 960px.

- Navy ink `#1c2340`, cobalt `#203e9e`, paprika `#a43320`, paper `#f6edd7`, cream `#fcf6e8`, and selected peach `#f8d8b7`.
- Noto Sans Myanmar carries the interface. Fraunces is reserved for the short English brand signature.
- The original rice-stalk mark sits beside the header wordmark and sways on hover or keyboard focus, with reduced-motion support.
- Buttons and ingredient tiles lift on hover and press toward their shadows. Selection checks spring in, bowl steam moves on hover, and the kitchen artwork has a restrained pointer drift. Reduced motion disables these effects.
- Primary controls, ingredient tiles, recipe cards, and detail controls reveal a small rice-stalk mark at the lower-right corner on hover or keyboard focus. Reduced motion shows the mark without movement.
- The hero is original ImageGen artwork with `Main.png` as the visual reference. The prompt isolated the right-hand kitchen scene and asked for a flat, hand-inked screen print with an arched window, toddy palm, pagoda, garlic strings, lacquer bowls, pots, tomatoes, and an unlettered cobalt chalkboard. The responsive assets are `public/images/myanmar-kitchen.webp` and `public/images/myanmar-kitchen-small.webp`. The interface renders the Burmese menu as text.

## Direction contract

Show a Burmese home kitchen in the first viewport. The single hero action scrolls to the pantry below the sticky header. The initial view presents ten ingredient tiles and up to six easy recipes, hiding matching controls until a selection is made. Ingredient search covers the catalog. After selection, matching results use numbered pages with previous and next buttons. Recipe cards and the daily link open standalone recipe pages.

Recipe pages follow `Detail@1x.png` with a back link, title and recipe metadata beside a photo or bowl illustration, and a bordered ingredients panel beside numbered step cards. On mobile, ingredients precede steps in one column. Steps remain in their original order and can be marked complete. Navigation back restores the home state.

Recipe details use a full-width cream wallpaper with staggered cobalt rice stalks that drift diagonally. The pattern reuses the header mark and takes its spacing, light linework, and slow motion from the [Extras reference](https://catcafe.juliaartstudio.com/extras). Long titles size to the intro column and wrap between words where possible. The photo, step cards, and serving controls have subtle hover responses. Reduced motion keeps the wallpaper and hover motion still.
