import { pantryDrawings } from './pantry-drawings.js';

const drawings = {
  egg: '<ellipse cx="30" cy="43" rx="19" ry="26" fill="#faf3e0"/><ellipse cx="56" cy="51" rx="17" ry="22" fill="#ee9d7e"/>',
  chicken: '<path d="M53 50c16-7 16-24 6-34C46 2 26 5 16 18 4 32 14 54 35 53l15 15c-3 6 3 13 9 9l5-4c7 2 11-6 6-10-2-2-5-2-7-1Z" fill="#ee9d7e"/><path d="M21 26c3-6 9-10 15-10"/>',
  onion: '<path d="M42 8c6 17 28 24 29 43 1 15-11 23-29 24-18 0-30-9-29-24 1-18 22-27 29-43Z" fill="#ae5577"/><path d="M42 13c-9 17-16 38-10 59m10-59c8 17 16 38 10 59m-17 1-4 8m11-6v7m8-9 4 8"/>',
  garlic: '<path d="M42 9c4 16 28 24 29 43 1 15-11 22-29 22s-30-7-29-22c1-19 25-27 29-43Z" fill="#faf3e0"/><path d="M42 22c-8 13-16 31-10 50m10-50c8 13 16 31 10 50m-10-47v48m-7 1-4 7m11-8v8m8-7 4 7"/>',
  tomato: '<path d="M42 21C26 13 12 27 12 47c0 20 14 30 30 30 17 0 31-13 30-32 0-20-15-33-30-24Z" fill="#ab3820"/><path d="m42 25-15-8 8 12-10 9 16-4 15 4-8-9 10-10-16 6Z" fill="#678044"/><path d="M42 25V12m-21 35c2-6 3-8 6-10" stroke="#faf3e0" stroke-width="2.5"/>',
  leaf: '<path d="M41 78V24m0 29-17-17m17 25 19-15"/><path d="M41 38c-13-10-10-25 0-34 11 9 12 25 0 34ZM39 52C20 51 9 40 10 26c19-1 30 8 29 26Zm3-7c1-17 12-30 31-30 2 19-12 28-31 30ZM39 65c-16 4-29-3-35-18 17-5 32 2 35 18Zm4 1c4-17 18-22 34-18-5 15-17 21-34 18Z" fill="#688543"/><path d="M40 9v21M13 31l20 15m34-24L49 40M9 51l23 12m36-11L50 63" stroke-width="2"/>',
  lentil: '<path d="M13 41c3-20 51-22 58 0Z" fill="#ed9c76"/><path d="M10 41h64c-2 20-12 34-32 34-18 0-29-13-32-34Z" fill="#25449f"/><path d="M27 34h4m8-5h4m9 5h4m-20 4h4m12-15h3m-21 2h3m21 14h3"/>',
  potato: '<path d="M17 24c11-12 29-14 43-6 15 9 20 24 9 39C60 69 43 72 29 66 11 60 4 40 17 24Z" fill="#e2a941"/><path d="M25 34h5m-2 17h5m17-20h5m-2 22h5"/>',
  chili: '<path d="M46 22C40 38 33 57 13 70c24-3 46-17 48-35 1-9-5-15-15-13Z" fill="#ab3820"/><path d="M58 37c1 16-2 30-11 40 20-8 31-22 28-36-2-9-9-11-17-4Z" fill="#688543"/><path d="M46 24c0-11 5-15 14-17m-2 30c2-6 6-10 11-9"/>',
  oil: '<path d="M36 10h16v12H36z" fill="#ab3820"/><path d="M38 22v11C26 37 22 44 22 53v21c0 4 2 6 6 6h32c4 0 6-2 6-6V53c0-9-4-16-16-20V22Z" fill="#e2a941"/><path d="M22 51h44v18H22z" fill="#faf3e0"/><path d="M44 54c-9 10 0 16 4 9 1-3-2-7-4-9Z" fill="#e2a941"/>',
  salt: '<path d="m27 32-5 38c0 5 40 5 40 0l-5-38Z" fill="#faf3e0"/><path d="M28 32c-9-17 37-17 28 0Z" fill="#b9c9e7"/><path d="M38 24h1m7 0h1m-15 23h20m-20 8h20"/>',
  lime: '<ellipse cx="41" cy="44" rx="31" ry="25" fill="#688543" transform="rotate(-20 41 44)"/><path d="M64 31c-9 0-16 5-20 11m-25 0h1m5 10h1" stroke="#faf3e0"/>',
  bowl: '<path d="M10 45h64M15 45c2 21 11 30 27 30s25-9 27-30" fill="#f9efd8"/><path class="steam" d="M31 34c-6-8 7-9 1-17m11 17c-6-8 7-9 1-17m11 17c-6-8 7-9 1-17"/>',
};

const ingredientNames = {
  ကြက်ဥ: 'egg', ကြက်သား: 'chicken', ကြက်သွန်နီ: 'onion', ကြက်သွန်ဖြူ: 'garlic',
  ခရမ်းချဉ်သီး: 'tomato', ချဉ်ပေါင်ရွက်: 'leaf', ပဲနီလေး: 'lentil', အာလူး: 'potato',
  ငရုတ်သီး: 'chili', ဆီ: 'oil', ဆား: 'salt', သံပရာသီး: 'lime',
};

function draw(drawing, className) {
  return `<svg class="${className}" viewBox="0 0 84 84" fill="none" aria-hidden="true">${drawing}</svg>`;
}

const categoryArtwork = { vegetable: 'leaf', legume: 'lentil', protein: 'chicken', grain: 'lentil' };

export function ingredientArtwork(ingredient) {
  const name = ingredient.name.normalize('NFC');
  const drawing = pantryDrawings.get(name) ?? drawings[ingredientNames[name] ?? categoryArtwork[ingredient.category] ?? 'bowl'];
  return draw(drawing, 'ingredient-art');
}

export const bowlArtwork = draw(drawings.bowl, 'bowl-art');
