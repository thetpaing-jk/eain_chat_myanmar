import { bowlArtwork } from './illustrations.js';
import { escape } from './text.js';

export function recipeImage(recipe, { decorative = false } = {}) {
  if (!recipe.imageUrl) return bowlArtwork;

  let url;
  try {
    url = new URL(recipe.imageUrl, `${location.origin}/`);
  } catch {
    return bowlArtwork;
  }
  if (!['http:', 'https:'].includes(url.protocol)) return bowlArtwork;

  const alt = decorative ? '' : escape(recipe.name);
  const loading = decorative ? ' loading="lazy"' : '';
  return `${bowlArtwork}<img class="recipe-image" src="${escape(url.href)}" alt="${alt}" decoding="async"${loading}>`;
}

export function hideBrokenRecipeImage(event) {
  if (event.target instanceof HTMLImageElement && event.target.classList.contains('recipe-image')) {
    event.target.hidden = true;
  }
}
