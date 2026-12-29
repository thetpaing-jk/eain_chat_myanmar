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
const moreIngredients = document.querySelector('#more-ingredients');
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
const ingredientPageSize = 10;
const recipePageSize = 6;
const pantryOrder = ['ကြက်ဥ', 'ကြက်သား', 'ကြက်သွန်နီ', 'ကြက်သွန်ဖြူ', 'ခရမ်းချဉ်သီး', 'ချဉ်ပေါင်ရွက်', 'ပဲနီလေး', 'အာလူး', 'ငရုတ်သီး', 'ငရုတ်သီးစိမ်း', 'ဆီ'];
const pantryRank = new Map(pantryOrder.map((name, index) => [name, index]));
let catalog = sampleCatalog;
let activeFilter = 'all';
let ingredientLimit = ingredientPageSize;
let recipePage = 1;
let renderedPath;
let catalogUnavailable = false;

const normalize = (value) => value.normalize('NFC').trim().replace(/\s+/g, ' ').toLocaleLowerCase();
const checkIcon = '<svg viewBox="0 0 20 20" aria-hidden="true"><path class="plus" d="M10 4v12M4 10h12"/><path class="check" d="m4 10 4 4 8-8"/></svg>';
const clockIcon = '<svg class="clock" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>';

function recipeHref(identifier) {
  return `/recipes/${encodeURIComponent(identifier)}`;
}

function renderIngredients() {
  const query = normalize(search.value);
  const matches = catalog.ingredients.filter((item) => [item.name, ...item.aliases]
    .some((label) => normalize(label).includes(query)))
    .sort((a, b) => (pantryRank.get(a.name) ?? pantryOrder.length) - (pantryRank.get(b.name) ?? pantryOrder.length));

  ingredientList.innerHTML = matches.length
    ? matches.slice(0, ingredientLimit).map((item) => `<button class="ingredient rice-stamp" type="button" data-id="${escape(item.id)}" aria-pressed="${selected.has(item.id)}"><span class="tile-toggle">${checkIcon}</span>${ingredientArtwork(item)}<span class="tile-label">${escape(item.name)}</span></button>`).join('')
    : '<p class="empty">ပစ္စည်းအမည် မတွေ့ပါ။ တခြားအမည်နဲ့ ရှာကြည့်ပါ။</p>';
  moreIngredients.hidden = ingredientLimit >= matches.length;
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
  const { id } = button.dataset;
  if (selected.has(id)) selected.delete(id);
  else selected.add(id);
  button.setAttribute('aria-pressed', selected.has(id));
  if (!selected.size) setFilter('all');
  else {
    recipePage = 1;
    renderRecipes();
  }
});

search.addEventListener('input', () => {
  ingredientLimit = ingredientPageSize;
  renderIngredients();
});
function resetSelection() {
  selected.clear();
  renderIngredients();
  setFilter('all');
  search.focus();
}

clear.addEventListener('click', resetSelection);
emptyReset.addEventListener('click', resetSelection);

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

moreIngredients.addEventListener('click', () => {
  const firstNew = ingredientLimit;
  ingredientLimit += ingredientPageSize;
  renderIngredients();
  ingredientList.querySelectorAll('.ingredient')[firstNew]?.focus();
});
pagination.addEventListener('click', (event) => {
  const button = event.target.closest('button[data-page]');
  if (!button || button.disabled || Number(button.dataset.page) === recipePage) return;
  recipePage = Number(button.dataset.page);
  renderRecipes();
  recipeTitle.focus({ preventScroll: true });
  recipeTitle.scrollIntoView({ block: 'start' });
});

const art = document.querySelector('.hero-art');
const allowDrift = matchMedia('(hover: hover) and (pointer: fine) and (prefers-reduced-motion: no-preference)');
art.addEventListener('pointermove', (event) => {
  if (!allowDrift.matches) return;
  const bounds = art.getBoundingClientRect();
  const x = (event.clientX - bounds.left) / bounds.width - 0.5;
  const y = (event.clientY - bounds.top) / bounds.height - 0.5;
  art.style.setProperty('--drift-x', `${x * -13}px`);
  art.style.setProperty('--drift-y', `${y * -9}px`);
});
art.addEventListener('pointerleave', () => {
  art.style.removeProperty('--drift-x');
  art.style.removeProperty('--drift-y');
});

function showDailyRecipe() {
  const recipe = dailyRecipe(catalog.recipes);
  dailyLink.hidden = !recipe;
  dailyStatus.hidden = Boolean(recipe);
  if (!recipe) {
    dailyStatus.textContent = 'ဒီနေ့ဟင်း မရနိုင်သေးပါ။';
    return;
  }
  const href = recipeHref(recipe.slug);
  if (dailyLink.getAttribute('href') !== href) {
    dailyLink.setAttribute('href', href);
    dailyName.textContent = recipe.name;
  }
}

function saveHomeState(link) {
  history.replaceState({ ...history.state, home: {
    selected: [...selected], activeFilter, ingredientLimit, recipePage, search: search.value,
    scroll: window.scrollY, pantryScroll: pantry.scrollTop, recipeId: link.closest('.recipe')?.dataset.id,
  } }, '');
}

function restoreHomeState(state) {
  if (state) {
    selected.clear();
    for (const id of state.selected) selected.add(id);
    activeFilter = state.activeFilter;
    ingredientLimit = state.ingredientLimit;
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

window.addEventListener('popstate', renderRoute);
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
  renderRoute({ refresh: true });
  if (catalog !== sampleCatalog) {
    window.setInterval(showDailyRecipe, 30_000);
    document.addEventListener('visibilitychange', () => {
      if (!document.hidden) showDailyRecipe();
    });
  }
}

start();
