import '@fontsource/noto-sans-myanmar/400.css';
import '@fontsource/noto-sans-myanmar/600.css';
import '@fontsource/noto-sans-myanmar/700.css';
import '@fontsource/fraunces/latin-600.css';
import './style.css';
import { loadCatalog, sampleCatalog, stapleNames } from './catalog.js';
import { ingredientArtwork } from './illustrations.js';
import { dailyRecipe } from './daily-recipe.js';
import { renderRecipeDetail } from './recipe-detail.js';
import { hideBrokenRecipeImage, recipeImage } from './recipe-image.js';
import { escape, formatNumber } from './text.js';

document.addEventListener('error', hideBrokenRecipeImage, true);

const homePage = document.querySelector('#home-page');
const recipePageView = document.querySelector('#recipe-page');
const homeNav = document.querySelector('#home-nav');
const recipeBack = document.querySelector('#recipe-back');
const brand = document.querySelector('.brand');
const skipLink = document.querySelector('.skip-link');
const header = document.querySelector('.site-header');
const pantry = document.querySelector('#pantry');
const ingredientList = document.querySelector('#ingredient-list');
const search = document.querySelector('#ingredient-search');
const recipeList = document.querySelector('#recipe-list');
const clear = document.querySelector('#clear-selection');
const empty = document.querySelector('#no-recipe-matches');
const emptyReset = document.querySelector('#reset-no-matches');
const selectionBar = document.querySelector('.selection-bar');
const count = document.querySelector('#selection-count');
const readyCount = document.querySelector('#ready-count');
const mobilePantry = matchMedia('(width < 960px)');
const pantryOpen = document.querySelector('.mobile-pantry-open');
const heroPantryLink = document.querySelector('.hero-action');
const mobileCount = document.querySelector('#mobile-ingredient-count');
const ingredientChips = document.querySelector('#selected-ingredients');
const desktopChips = document.querySelector('#desktop-ingredient-chips');
const ingredientSheet = document.querySelector('#ingredient-sheet');
const sheetGrid = ingredientSheet.querySelector('.ingredient-sheet-grid');
const sheetCategories = document.querySelector('#ingredient-categories');
const sheetResults = document.querySelector('#sheet-results');
const suggestion = document.querySelector('#ingredient-suggestion');
const suggestionText = suggestion.querySelector('p');
const suggestionAdd = suggestion.querySelector('button');
const searchField = search.closest('label');
const pagination = document.querySelector('#recipe-pagination');
const recipeTitle = document.querySelector('#recipe-title');
const recipeSubtitle = document.querySelector('#recipe-subtitle');
const filterGroup = document.querySelector('.filters');
const status = document.querySelector('#catalog-status');
const dailyLink = document.querySelector('#daily-recipe-link');
const dailyName = document.querySelector('#daily-recipe-name');
const dailyStatus = document.querySelector('#daily-recipe-status');
const announcement = document.querySelector('#recipe-announcement');
const filters = [...document.querySelectorAll('[data-filter]')];
const selected = new Set();
const recipePageSize = 6;
const pantryOrder = ['ကြက်ဥ', 'ကြက်သား', 'ကြက်သွန်နီ', 'ကြက်သွန်ဖြူ', 'ခရမ်းချဉ်သီး', 'ချဉ်ပေါင်ရွက်', 'ပဲနီလေး', 'အာလူး', 'ငရုတ်သီး', 'ငရုတ်သီးစိမ်း', 'ဆီ'];
const pantryRank = new Map(pantryOrder.map((name, index) => [name, index]));
let catalog = sampleCatalog;
let activeFilter = 'all';
let recipePage = 1;
let renderedPath;
let catalogUnavailable = false;
let ingredientCategory = 'all';
let sheetClosing = false;
let showSheetResults = false;
let backdropPressed = false;
let sheetTrigger = pantryOpen;
let chipsExpanded = false;
const openCategories = new Set();

const categoryLabels = {
  all: 'အားလုံး', vegetable: 'ဟင်းသီးဟင်းရွက်', protein: 'အသားနှင့် ဥ',
  seafood: 'ငါးနှင့် ပင်လယ်စာ', legume: 'ပဲ', grain: 'ဆန်နှင့် ခေါက်ဆွဲ',
  fruit: 'အသီးအနှံ', seasoning: 'အမွှေးအကြိုင်', pantry: 'အခြေခံပစ္စည်း', other: 'အခြား',
};

const normalize = (value) => value.normalize('NFC').trim().replace(/\s+/g, ' ').toLocaleLowerCase();
const checkIcon = '<svg viewBox="0 0 20 20" aria-hidden="true"><path class="plus" d="M10 4v12M4 10h12"/><path class="check" d="m4 10 4 4 8-8"/></svg>';
const clockIcon = '<svg class="clock" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>';

function recipeHref(identifier) {
  return `/recipes/${encodeURIComponent(identifier)}`;
}

function pickerIngredients() {
  return catalog.ingredients.filter(({ name }) => !stapleNames.has(name));
}

function ingredientTile(item) {
  return `<button class="ingredient rice-stamp" type="button" data-id="${escape(item.id)}" aria-pressed="${selected.has(item.id)}"><span class="tile-toggle">${checkIcon}</span>${ingredientArtwork(item)}<span class="tile-label">${escape(item.name)}</span></button>`;
}

function ingredientGrid(items) {
  return `<div class="ingredient-list">${items.map(ingredientTile).join('')}</div>`;
}

function renderIngredients() {
  const query = normalize(search.value);
  const matches = pickerIngredients().filter((item) => (
    ingredientCategory === 'all' || ingredientCategory === categoryFor(item)
  ) && [item.name, ...item.aliases]
    .some((label) => normalize(label).includes(query)))
    .sort((a, b) => (pantryRank.get(a.name) ?? pantryOrder.length) - (pantryRank.get(b.name) ?? pantryOrder.length));

  if (!matches.length) {
    ingredientList.innerHTML = '<p class="empty">ပစ္စည်းအမည် မတွေ့ပါ။ တခြားအမည်နဲ့ ရှာကြည့်ပါ။</p>';
    return;
  }
  if (query || ingredientCategory !== 'all') {
    ingredientList.innerHTML = ingredientGrid(matches);
    return;
  }

  const usage = new Map();
  for (const recipe of catalog.recipes) {
    for (const id of new Set(recipe.ingredients.map((item) => item.id))) usage.set(id, (usage.get(id) ?? 0) + 1);
  }
  const popular = [...matches].sort((a, b) => (usage.get(b.id) ?? 0) - (usage.get(a.id) ?? 0)).slice(0, 12);
  const sections = Object.entries(categoryLabels).filter(([key]) => key !== 'all').map(([key, label]) => {
    const items = matches.filter((item) => categoryFor(item) === key);
    return items.length ? `<details class="ingredient-section" data-section="${key}"${openCategories.has(key) ? ' open' : ''}><summary>${label}</summary>${ingredientGrid(items)}</details>` : '';
  });
  ingredientList.innerHTML = `<p class="popular-ingredients-heading">အသုံးများတာ</p>${ingredientGrid(popular)}${sections.join('')}`;
}

function categoryFor(item) {
  return Object.hasOwn(categoryLabels, item.category) ? item.category : 'other';
}

function renderIngredientCategories() {
  const available = new Set(pickerIngredients().map(categoryFor));
  if (!available.has(ingredientCategory)) ingredientCategory = 'all';
  sheetCategories.innerHTML = Object.entries(categoryLabels).filter(([key]) => key === 'all' || available.has(key))
    .map(([key, label]) => `<button type="button" data-category="${key}" aria-pressed="${key === ingredientCategory}">${label}</button>`).join('');
}

function renderSelection(ready) {
  mobileCount.textContent = `${formatNumber(selected.size)} မျိုး`;
  sheetResults.textContent = ready ? `ချက်လို့ရတဲ့ဟင်း ${formatNumber(ready)} မျိုး ကြည့်မယ်` : 'ဟင်းများ ကြည့်မယ်';
  const row = mobilePantry.matches ? ingredientChips : desktopChips;
  row.hidden = !selected.size;
  row.innerHTML = pickerIngredients().filter(({ id }) => selected.has(id)).map(({ id, name }) => (
    `<button type="button" data-remove="${escape(id)}" aria-label="${escape(name)} ဖယ်မယ်">${escape(name)} <span aria-hidden="true">×</span></button>`
  )).join('');
  if (row === desktopChips) fitDesktopChips();
}

function fitDesktopChips() {
  if (mobilePantry.matches || desktopChips.hidden || !desktopChips.offsetWidth) return;
  const chips = [...desktopChips.querySelectorAll('[data-remove]')];
  desktopChips.querySelector('[data-expand-chips]')?.remove();
  for (const chip of chips) chip.hidden = false;
  if (!chips.length) return;
  const rowLimit = chips[0].offsetTop + chips[0].offsetHeight + parseFloat(getComputedStyle(desktopChips).rowGap);
  if (!chipsExpanded && chips.at(-1).offsetTop <= rowLimit) return;
  const toggle = document.createElement('button');
  toggle.type = 'button';
  toggle.dataset.expandChips = '';
  toggle.setAttribute('aria-expanded', chipsExpanded);
  desktopChips.append(toggle);
  if (chipsExpanded) {
    toggle.textContent = 'လျှော့ပြမယ်';
    return;
  }
  let hidden = 0;
  do {
    chips[chips.length - ++hidden].hidden = true;
    toggle.textContent = `+${formatNumber(hidden)}`;
  } while (hidden < chips.length && toggle.offsetTop > rowLimit);
  toggle.setAttribute('aria-label', `နောက်ထပ် ${formatNumber(hidden)} မျိုး ပြမယ်`);
}

function renderIngredientSuggestion(ranked, names) {
  const gains = new Map();
  if (selected.size) {
    for (const { missing } of ranked) {
      if (missing.length === 1) gains.set(missing[0], (gains.get(missing[0]) ?? 0) + 1);
    }
  }
  const best = pickerIngredients().reduce((top, { id }) => (
    (gains.get(id) ?? 0) > (gains.get(top) ?? 0) ? id : top
  ), undefined);
  suggestion.hidden = !best;
  if (!best) return;
  suggestionText.textContent = `${names.get(best)} ထည့်ရင် ဟင်း ${formatNumber(gains.get(best))} မျိုး ထပ်ရမယ်`;
  suggestionAdd.dataset.id = best;
}

function matchBadge(missing, names) {
  if (!missing.length) return '<span class="match-state is-ready">ချက်လို့ရပြီ</span>';
  const labels = missing.map((id) => names.get(id)).filter(Boolean);
  const text = missing.length <= 2 && labels.length === missing.length
    ? `${labels.join('၊ ')} လိုသေး`
    : `ပစ္စည်း ${formatNumber(missing.length)} မျိုး လိုသေး`;
  return `<span class="match-state">${escape(text)}</span>`;
}

function renderRecipePagination(total, start, end, pageCount) {
  pagination.hidden = pageCount <= 1;
  if (pagination.hidden) {
    pagination.replaceChildren();
    return;
  }

  const windowStart = Math.max(2, Math.min(recipePage - 1, pageCount - 3));
  const pages = pageCount <= 5
    ? Array.from({ length: pageCount }, (_, index) => index + 1)
    : [1, windowStart, windowStart + 1, windowStart + 2, pageCount];
  const numbers = pages.map((page, index) => {
    const gap = index > 0 && page - pages[index - 1] > 1 ? '<span class="pagination-gap" aria-hidden="true">…</span>' : '';
    const current = page === recipePage ? ' aria-current="page"' : '';
    return `${gap}<button type="button" data-page="${page}" aria-label="စာမျက်နှာ ${formatNumber(page)}"${current}>${formatNumber(page)}</button>`;
  }).join('');
  const direction = (page, label, path, disabled) => `<button class="pagination-direction" type="button" data-page="${page}" aria-label="${label}" ${disabled ? 'disabled' : ''}><svg viewBox="0 0 24 24" aria-hidden="true"><path d="${path}"/></svg><span>${label}</span></button>`;
  pagination.innerHTML = `<div class="pagination-controls">
      ${direction(recipePage - 1, 'အရင်စာမျက်နှာ', 'm15 6-6 6 6 6', recipePage === 1)}
      ${numbers}
      ${direction(recipePage + 1, 'နောက်စာမျက်နှာ', 'm9 6 6 6-6 6', recipePage === pageCount)}
    </div>
    <p class="pagination-range">ဟင်း ${formatNumber(start + 1)}–${formatNumber(end)} / ${formatNumber(total)}</p>`;
}

function renderRecipes() {
  const matching = selected.size > 0;
  const names = new Map(catalog.ingredients.map((item) => [item.id, item.name]));
  const isStaple = (id) => stapleNames.has(names.get(id));
  const ranked = catalog.recipes.map((recipe, index) => {
    const used = new Set(recipe.ingredients.map((item) => item.id));
    const relevant = [...used].some((id) => !isStaple(id) && selected.has(id));
    const missing = [...new Set(recipe.ingredients
      .filter(({ id, optional }) => !optional && !isStaple(id) && !selected.has(id))
      .map(({ id }) => id))];
    return { recipe, used, relevant, missing, tone: index % 6 };
  });

  const eligible = matching ? ranked.filter(({ relevant }) => relevant) : ranked;
  const ready = matching ? eligible.filter(({ missing }) => !missing.length).length : 0;
  const matches = matching
    ? eligible.filter(({ missing }) => activeFilter === 'all' || (activeFilter === 'ready' ? !missing.length : missing.length > 0))
      .sort((a, b) => a.missing.length - b.missing.length)
    : eligible.sort((a, b) => a.used.size - b.used.size || (a.recipe.minutes ?? Infinity) - (b.recipe.minutes ?? Infinity))
      .slice(0, recipePageSize);
  const pageCount = Math.max(1, Math.ceil(matches.length / recipePageSize));
  recipePage = Math.min(recipePage, pageCount);
  const start = (recipePage - 1) * recipePageSize;
  const end = Math.min(start + recipePageSize, matches.length);
  recipeTitle.textContent = matching ? 'သင့်ပစ္စည်းနဲ့ ချက်လို့ရတာ' : 'အလွယ်ချက်လို့ရတဲ့ ဟင်းများ';
  recipeSubtitle.hidden = matching;
  filterGroup.hidden = !matching;
  selectionBar.hidden = !matching;
  readyCount.hidden = !matching;
  count.textContent = matching ? `${formatNumber(selected.size)} မျိုး ရွေးထားတယ်` : '';
  readyCount.textContent = matching ? `ချက်လို့ရတဲ့ဟင်း ${formatNumber(ready)} မျိုး` : '';
  renderSelection(ready);
  renderIngredientSuggestion(ranked, names);
  empty.hidden = !matching || matches.length > 0;
  renderRecipePagination(matches.length, start, end, pageCount);
  announcement.textContent = matching
    ? matches.length
      ? `${formatNumber(matches.length)} မျိုး တွေ့တယ်။ ${formatNumber(ready)} မျိုး ချက်လို့ရတယ်။ စာမျက်နှာ ${formatNumber(recipePage)} / ${formatNumber(pageCount)}။`
      : empty.querySelector('p').textContent
    : '';

  recipeList.innerHTML = matches.slice(start, end).map(({ recipe, used, missing, tone }, index) => {
    const time = recipe.minutes == null ? 'ချက်ချိန် မဖော်ပြထားပါ' : `${formatNumber(recipe.minutes)} မိနစ်`;
    const ingredientCount = matching ? '' : `<span class="recipe-ingredient-count">ပစ္စည်း ${formatNumber(used.size)} မျိုး</span>`;
    const preview = [...used].map((id) => names.get(id)).filter(Boolean).slice(0, 4).join(' · ');
    const id = escape(recipe.id);
    return `<article class="recipe" data-id="${id}" data-tone="${tone}" style="--order:${index}">
      <a class="recipe-card-link rice-stamp" href="${recipeHref(recipe.slug ?? recipe.id)}" data-recipe-link aria-labelledby="card-cta-${id} card-title-${id}">
        <span class="recipe-plate">${recipeImage(recipe, { decorative: true })}</span>
        <span class="recipe-card-copy">
          ${matching ? matchBadge(missing, names) : ''}
          <span class="recipe-title" id="card-title-${id}" role="heading" aria-level="3">${escape(recipe.name)}</span>
          <span class="recipe-preview">${escape(preview)}</span>
          <span class="recipe-meta"><span class="recipe-time">${clockIcon} ${time}</span>${ingredientCount}</span>
          <span id="card-cta-${id}" class="action secondary-action recipe-card-action">ချက်နည်း ကြည့်မယ် <span aria-hidden="true">→</span></span>
        </span>
      </a>
    </article>`;
  }).join('');
}

ingredientList.addEventListener('click', (event) => {
  const button = event.target.closest('.ingredient');
  if (!button) return;
  toggleIngredient(button.dataset.id);
});

ingredientList.addEventListener('toggle', (event) => {
  const section = event.target;
  if (!section.matches('[data-section]')) return;
  if (section.open) openCategories.add(section.dataset.section);
  else openCategories.delete(section.dataset.section);
}, true);

function selectionStorageKey() {
  return catalog === sampleCatalog ? 'htamin-waing:sample-ingredients' : 'htamin-waing:ingredients';
}

function restoreSelection(ids) {
  const available = new Set(pickerIngredients().map(({ id }) => id));
  selected.clear();
  if (Array.isArray(ids)) for (const id of ids) if (available.has(id)) selected.add(id);
}

function saveSelection() {
  try {
    localStorage.setItem(selectionStorageKey(), JSON.stringify([...selected]));
  } catch {
    // The picker remains usable when browser storage is unavailable.
  }
}

function toggleIngredient(id) {
  if (selected.has(id)) selected.delete(id);
  else selected.add(id);
  saveSelection();
  for (const tile of ingredientList.querySelectorAll('.ingredient')) {
    if (tile.dataset.id === id) tile.setAttribute('aria-pressed', selected.has(id));
  }
  setFilter(selected.size ? activeFilter : 'all');
}

suggestionAdd.addEventListener('click', () => {
  if (suggestion.hidden) return;
  toggleIngredient(suggestionAdd.dataset.id);
  if (suggestion.hidden) recipeTitle.focus({ preventScroll: true });
});

search.addEventListener('input', () => {
  renderIngredients();
  if (mobilePantry.matches) sheetGrid.scrollTop = 0;
});
search.addEventListener('keydown', (event) => {
  if (event.isComposing) return;
  if (event.key === 'Enter') {
    event.preventDefault();
    ingredientList.querySelector('.ingredient')?.click();
  } else if (event.key === 'Escape' && search.value) {
    event.preventDefault();
    search.value = '';
    search.dispatchEvent(new Event('input'));
  }
});

function resetSelection() {
  selected.clear();
  chipsExpanded = false;
  saveSelection();
  for (const tile of ingredientList.querySelectorAll('.ingredient')) tile.setAttribute('aria-pressed', 'false');
  setFilter('all');
  (mobilePantry.matches && !ingredientSheet.open ? pantryOpen : search).focus({ preventScroll: true });
}

clear.addEventListener('click', resetSelection);
emptyReset.addEventListener('click', resetSelection);
document.querySelector('#sheet-clear').addEventListener('click', resetSelection);

function handleChipClick(event) {
  const row = event.currentTarget;
  if (event.target.closest('[data-expand-chips]')) {
    chipsExpanded = !chipsExpanded;
    fitDesktopChips();
    (row.querySelector('[data-expand-chips]') ?? row.querySelector('[data-remove]'))?.focus();
    return;
  }
  const chip = event.target.closest('[data-remove]');
  if (!chip) return;
  const index = [...row.children].indexOf(chip);
  toggleIngredient(chip.dataset.remove);
  const visible = [...row.children].filter((button) => !button.hidden);
  (visible[index] ?? visible.at(-1) ?? (mobilePantry.matches ? pantryOpen : search)).focus();
}
ingredientChips.addEventListener('click', handleChipClick);
desktopChips.addEventListener('click', handleChipClick);
let desktopChipWidth;
new ResizeObserver(([entry]) => {
  if (entry.contentRect.width === desktopChipWidth) return;
  desktopChipWidth = entry.contentRect.width;
  fitDesktopChips();
}).observe(desktopChips);

sheetCategories.addEventListener('click', (event) => {
  const button = event.target.closest('[data-category]');
  if (!button) return;
  ingredientCategory = button.dataset.category;
  for (const pill of sheetCategories.children) pill.setAttribute('aria-pressed', pill === button);
  renderIngredients();
  sheetGrid.scrollTop = 0;
});

function closeIngredientSheet({ results = false } = {}) {
  if (!ingredientSheet.open || sheetClosing) return;
  showSheetResults = results;
  if (history.state?.ingredientSheet) {
    sheetClosing = true;
    history.back();
  } else {
    finishIngredientSheet();
  }
}

function finishIngredientSheet() {
  if (!ingredientSheet.open) return;
  ingredientSheet.close();
  sheetClosing = false;
  if (showSheetResults && !homePage.hidden) {
    recipeTitle.focus({ preventScroll: true });
    recipeTitle.scrollIntoView({ block: 'start' });
  } else if (mobilePantry.matches && !homePage.hidden) {
    sheetTrigger.focus({ preventScroll: true });
  }
  showSheetResults = false;
}

function syncPantryLayout() {
  const stapleNote = document.querySelector('#staple-note');
  if (mobilePantry.matches) {
    heroPantryLink.setAttribute('aria-haspopup', 'dialog');
    document.querySelector('#sheet-search').append(searchField, stapleNote);
    document.querySelector('#sheet-categories').append(sheetCategories);
    sheetGrid.append(ingredientList);
  } else {
    heroPantryLink.removeAttribute('aria-haspopup');
    closeIngredientSheet();
    pantry.querySelector('.pantry-tools').prepend(searchField);
    desktopChips.before(stapleNote);
    desktopChips.after(sheetCategories, ingredientList);
  }
  renderIngredientCategories();
  renderIngredients();
  renderRecipes();
}

function openIngredientSheet(trigger = pantryOpen) {
  if (ingredientSheet.open) return;
  sheetTrigger = trigger;
  if (!history.state?.ingredientSheet) history.pushState({ ...history.state, ingredientSheet: true }, '');
  backdropPressed = false;
  ingredientSheet.showModal();
}
pantryOpen.addEventListener('click', () => openIngredientSheet());
heroPantryLink.addEventListener('click', (event) => {
  if (!mobilePantry.matches || !isPlainClick(event)) return;
  event.preventDefault();
  openIngredientSheet(heroPantryLink);
});
document.addEventListener('keydown', (event) => {
  if (event.key !== '/' || event.ctrlKey || event.metaKey || event.altKey || event.isComposing || homePage.hidden) return;
  if (event.target.closest('input, textarea, select, [contenteditable]:not([contenteditable="false"])')) return;
  event.preventDefault();
  if (mobilePantry.matches) openIngredientSheet();
  search.focus();
});
ingredientSheet.querySelector('.sheet-close').addEventListener('click', () => closeIngredientSheet());
sheetResults.addEventListener('click', () => closeIngredientSheet({ results: true }));
ingredientSheet.addEventListener('cancel', (event) => {
  event.preventDefault();
  closeIngredientSheet();
});
ingredientSheet.addEventListener('pointerdown', (event) => { backdropPressed = event.target === ingredientSheet; });
ingredientSheet.addEventListener('click', (event) => {
  if (backdropPressed && event.target === ingredientSheet) closeIngredientSheet();
  backdropPressed = false;
});
ingredientSheet.addEventListener('keydown', (event) => {
  if (event.key !== 'Tab') return;
  const controls = [...ingredientSheet.querySelectorAll('button:not(:disabled), input:not(:disabled), summary')]
    .filter((control) => control.getClientRects().length);
  const first = controls[0];
  const last = controls.at(-1);
  if (document.activeElement !== (event.shiftKey ? first : last)) return;
  event.preventDefault();
  (event.shiftKey ? last : first).focus();
});
mobilePantry.addEventListener('change', syncPantryLayout);

function setFilter(value) {
  activeFilter = value;
  recipePage = 1;
  renderFilterState();
  renderRecipes();
}

function renderFilterState() {
  for (const button of filters) button.setAttribute('aria-pressed', button.dataset.filter === activeFilter);
}

for (const filter of filters) filter.addEventListener('click', () => setFilter(filter.dataset.filter));
readyCount.addEventListener('click', () => setFilter('ready'));

pagination.addEventListener('click', (event) => {
  const button = event.target.closest('button[data-page]');
  if (!button || button.disabled || Number(button.dataset.page) === recipePage) return;
  recipePage = Number(button.dataset.page);
  renderRecipes();
  recipeTitle.focus({ preventScroll: true });
  recipeTitle.scrollIntoView({ block: 'start' });
});

const art = document.querySelector('.hero-art');
const heroMotion = art.querySelector('.hero-motion');
const allowHeroMotion = matchMedia('(prefers-reduced-motion: no-preference)');
let heroInView = false;

function syncHeroMotion() {
  if (!allowHeroMotion.matches || !heroInView || document.hidden) {
    heroMotion.pause();
    if (!allowHeroMotion.matches) heroMotion.classList.remove('is-playing');
    return;
  }

  if (!heroMotion.getAttribute('src')) heroMotion.src = heroMotion.dataset.src;
  heroMotion.play().catch(() => heroMotion.classList.remove('is-playing'));
}

heroMotion.addEventListener('playing', () => {
  if (allowHeroMotion.matches && heroInView && !document.hidden) heroMotion.classList.add('is-playing');
});
heroMotion.addEventListener('error', () => heroMotion.classList.remove('is-playing'));
allowHeroMotion.addEventListener('change', syncHeroMotion);
document.addEventListener('visibilitychange', syncHeroMotion);
new IntersectionObserver(([entry]) => {
  heroInView = entry.isIntersecting;
  syncHeroMotion();
}).observe(art);

let fallbackRecipe;
function showDailyRecipe() {
  const today = dailyRecipe(catalog.recipes);
  const recipe = today ?? (fallbackRecipe ??= catalog.recipes[Math.floor(Math.random() * catalog.recipes.length)]);
  dailyLink.hidden = !recipe;
  dailyStatus.hidden = Boolean(recipe);
  if (!recipe) return;
  document.querySelector('#daily-recipe-title').textContent = today ? 'ဒီနေ့ ဟင်း' : 'စမ်းကြည့်မယ့် ဟင်း';
  const href = recipeHref(recipe.slug ?? recipe.id);
  if (dailyLink.getAttribute('href') !== href) {
    dailyLink.setAttribute('href', href);
    dailyName.textContent = recipe.name;
  }
}

function saveHomeState(link) {
  history.replaceState({ ...history.state, home: {
    selected: [...selected], activeFilter, recipePage, search: search.value,
    scroll: window.scrollY, pantryScroll: pantry.scrollTop, recipeId: link.closest('.recipe')?.dataset.id,
  } }, '');
}

function restoreHomeState(state) {
  if (state) {
    restoreSelection(state.selected);
    activeFilter = state.activeFilter;
    recipePage = state.recipePage;
    search.value = state.search;
  }
  renderFilterState();
  renderIngredients();
  renderRecipes();
  requestAnimationFrame(() => {
    if (homePage.hidden) return;
    if (!state) {
      const target = document.getElementById(location.hash.slice(1));
      if (target) target.scrollIntoView({ behavior: 'instant' });
      return;
    }
    pantry.scrollTop = state.pantryScroll;
    window.scrollTo({ top: state.scroll, behavior: 'instant' });
    const card = [...recipeList.querySelectorAll('.recipe')].find((item) => item.dataset.id === state.recipeId);
    const link = state.recipeId ? card?.querySelector('a') : dailyLink;
    link?.focus({ preventScroll: true });
  });
}

function updateNavigation(onHome) {
  homePage.hidden = !onHome;
  recipePageView.hidden = onHome;
  homeNav.hidden = !onHome;
  recipeBack.hidden = onHome;
  brand.href = onHome ? '#top' : '/#top';
  skipLink.href = onHome ? '#pantry' : '#detail-title';
  skipLink.textContent = onHome ? 'ပစ္စည်းရွေးရန် ကျော်သွားပါ' : 'ချက်နည်းသို့ ကျော်သွားပါ';
}

function legacyRecipe() {
  return location.pathname === '/' && /^#recipe\/([a-z0-9]+(?:-[a-z0-9]+)*)$/.exec(location.hash)?.[1];
}

function closeRecipeSuccess() {
  recipePageView.querySelector('.recipe-success[open]')?.close();
}

function renderRoute({ refresh = false } = {}) {
  const legacy = legacyRecipe();
  if (legacy) history.replaceState(history.state, '', recipeHref(legacy));
  const path = location.pathname;
  if (path === renderedPath && !refresh) return;
  closeRecipeSuccess();
  renderedPath = path;
  const onHome = path === '/';
  updateNavigation(onHome);
  if (onHome) {
    document.title = 'ထမင်းဝိုင်း · မြန်မာဟင်းချက်နည်း';
    restoreHomeState(history.state?.home);
    return;
  }

  const identifier = /^\/recipes\/([a-z0-9]+(?:-[a-z0-9]+)*)\/?$/i.exec(path)?.[1];
  const recipe = identifier && catalog.recipes.find(({ id, slug }) => slug === identifier || id === identifier);
  if (recipe) {
    document.title = `${recipe.name} · ထမင်းဝိုင်း`;
    const recipeSelection = new Set(history.state?.selected ?? selected);
    renderRecipeDetail(recipePageView, recipe, new Map(catalog.ingredients.map((item) => [item.id, item.name])), recipeSelection, returnToRecipes);
  } else {
    const message = catalogUnavailable && identifier ? 'ဟင်းချက်နည်းစာရင်း ချိတ်မရပါ။' : 'ချက်နည်း မတွေ့ပါ။';
    document.title = `${message} · ထမင်းဝိုင်း`;
    recipePageView.innerHTML = `<div class="recipe-route-message"><h1 id="detail-title" tabindex="-1">${message}</h1></div>`;
  }
  window.scrollTo({ top: 0, behavior: 'instant' });
  recipePageView.querySelector('#detail-title').focus({ preventScroll: true });
}

function isPlainClick(event) {
  return !event.defaultPrevented && !event.ctrlKey && !event.metaKey && !event.shiftKey && !event.altKey && event.button === 0;
}

history.scrollRestoration = 'manual';
new ResizeObserver(() => document.documentElement.style.setProperty('--site-header-height', `${header.offsetHeight}px`)).observe(header);

document.addEventListener('click', (event) => {
  const link = event.target.closest('[data-recipe-link]');
  if (!link || homePage.hidden || !isPlainClick(event)) return;
  event.preventDefault();
  saveHomeState(link);
  history.pushState({ fromHome: true, selected: [...selected] }, '', link.href);
  renderRoute();
});

function returnToRecipes() {
  if (history.state?.fromHome) history.back();
  else {
    history.pushState(null, '', recipeBack.href);
    renderRoute();
  }
}

recipeBack.addEventListener('click', (event) => {
  if (!isPlainClick(event)) return;
  event.preventDefault();
  returnToRecipes();
});

window.addEventListener('popstate', () => {
  if (location.pathname !== '/' || !history.state?.ingredientSheet || !mobilePantry.matches) finishIngredientSheet();
  renderRoute();
});
window.addEventListener('pagehide', closeRecipeSuccess);
window.addEventListener('hashchange', () => { if (legacyRecipe()) renderRoute(); });

async function start() {
  if (location.pathname !== '/' || legacyRecipe()) {
    updateNavigation(false);
    recipePageView.innerHTML = '<div class="recipe-route-message"><h1 id="detail-title">ချက်နည်း ဖွင့်နေတယ်…</h1></div>';
  }
  const url = import.meta.env.VITE_SUPABASE_URL;
  const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY;
  if (!url || !key) {
    status.textContent = 'စမ်းသပ်ဟင်းစာရင်း';
  } else {
    status.textContent = 'ဟင်းစာရင်း ဖွင့်နေတယ်…';
    try {
      const liveCatalog = await loadCatalog(url, key);
      if (liveCatalog.recipes.length) {
        catalog = liveCatalog;
        status.textContent = '';
      } else {
        status.textContent = 'ဟင်းချက်နည်း မတင်ရသေးလို့ စမ်းသပ်စာရင်း ပြထားတယ်။';
      }
    } catch {
      catalogUnavailable = true;
      status.textContent = 'ဟင်းစာရင်း ချိတ်မရလို့ စမ်းသပ်စာရင်း ပြထားတယ်။';
    }
  }
  showDailyRecipe();
  try {
    restoreSelection(JSON.parse(localStorage.getItem(selectionStorageKey())));
  } catch {
    restoreSelection(null);
  }
  syncPantryLayout();
  renderRoute({ refresh: true });
  if (catalog !== sampleCatalog) {
    window.setInterval(showDailyRecipe, 30_000);
    document.addEventListener('visibilitychange', () => {
      if (!document.hidden) showDailyRecipe();
    });
  }
}

start();
