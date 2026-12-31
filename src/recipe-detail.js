import { stapleNames } from './catalog.js';
import { recipeImage } from './recipe-image.js';
import { bindRecipeSuccess, recipeSuccessMarkup } from './recipe-success.js';
import { escape, formatNumber } from './text.js';

const difficultyLabels = { easy: 'လွယ်', medium: 'အလယ်အလတ်', hard: 'ခက်' };
const decimal = new Intl.NumberFormat('en', { useGrouping: false, maximumFractionDigits: 3 });

export function renderRecipeDetail(container, recipe, names, selected, returnToRecipes) {
  const difficulty = difficultyLabels[recipe.difficulty];
  const title = recipe.name.split(/(\s+)/).map((part) => (
    /\S/.test(part) ? `<span class="detail-title-word">${escape(part)}</span>` : escape(part)
  )).join('');
  const canScale = Number.isInteger(recipe.servings) && recipe.servings > 0 && recipe.ingredients.length > 0
    && recipe.ingredients.every(({ quantity, unit }) => Number.isFinite(Number(quantity)) && Number(quantity) > 0 && unit);
  let servings = recipe.servings;

  function amountFor(item) {
    if (canScale) return `${formatNumber(decimal.format(Number(item.quantity) * servings / recipe.servings))} ${item.unit}`;
    return formatNumber(item.amount ?? '');
  }

  container.innerHTML = `
    <section class="detail-hero" aria-labelledby="detail-title">
      <div class="detail-intro">
        <span class="hero-label detail-label">
          <svg viewBox="0 0 16 16" aria-hidden="true"><path fill-rule="evenodd" d="M8 4.2c1.1-2.8 4.8-1.8 4.3 1.2 3 .4 3 4.1.1 4.6.3 3-3.3 4.2-4.4 1.5-1.5 2.6-4.9 1.3-4.5-1.7-2.9-.6-2.8-4.3.2-4.6C3.4 2.3 7 1.4 8 4.2Zm0 2.4a1.4 1.4 0 1 0 0 2.8 1.4 1.4 0 0 0 0-2.8Z"/></svg>
          အိမ်ချက်ဟင်း
        </span>
        <h1 id="detail-title" tabindex="-1">${title}</h1>
        ${recipe.description ? `<p>${escape(recipe.description)}</p>` : ''}
        <div class="detail-meta">
          ${recipe.minutes == null ? '' : `<span class="detail-time">${recipe.prepOnly ? 'ပြင်ဆင်ချိန်' : 'ချက်ချိန်'} ${formatNumber(recipe.minutes)} မိနစ်</span>`}
          ${difficulty ? `<span class="detail-difficulty">အဆင့် − ${difficulty}</span>` : ''}
          ${Number.isInteger(recipe.kcalPerServing) && recipe.kcalPerServing >= 0
            ? `<span class="detail-time">တစ်ပွဲစာ ခန့်မှန်း ${formatNumber(recipe.kcalPerServing)} kcal</span>` : ''}
        </div>
      </div>
      <div class="detail-photo">
        ${recipeImage(recipe)}
      </div>
    </section>
    <div class="detail-columns">
      <section class="detail-ingredients" aria-labelledby="detail-ingredients-title">
        <h2 id="detail-ingredients-title">ပါဝင်ပစ္စည်း</h2>
        ${canScale ? `<div class="detail-servings">
          <span>လူဦးရေ</span>
          <div class="servings-controls">
            <button class="rice-stamp" type="button" data-serving-change="-1" aria-label="လူဦးရေ လျှော့မယ်">−</button>
            <output aria-live="polite">${formatNumber(servings)}</output>
            <button class="rice-stamp" type="button" data-serving-change="1" aria-label="လူဦးရေ တိုးမယ်">+</button>
          </div>
        </div>` : ''}
        <ul class="amounts">${recipe.ingredients.map((item) => {
          const name = names.get(item.id) ?? 'ဟင်းချက်ပစ္စည်း';
          const has = selected.has(item.id) || stapleNames.has(name);
          return `<li${has ? ' class="has"' : ''}><span>${escape(name)}${item.optional ? ' <small>(ထည့်ချင်မှ)</small>' : ''}</span><strong class="detail-amount">${escape(amountFor(item))}</strong></li>`;
        }).join('')}</ul>
      </section>
      <section class="detail-instructions" aria-labelledby="detail-steps-title">
        <div class="detail-steps-heading">
          <h2 id="detail-steps-title">ချက်နည်း</h2>
          ${recipe.steps.length ? `<output id="step-progress" aria-live="polite">၀ / ${formatNumber(recipe.steps.length)} ပြီးပြီ</output>` : ''}
        </div>
        ${recipe.steps.length ? `<ol class="detail-steps" role="list">${recipe.steps.map((step, index) => `
          <li><button class="step-card rice-stamp" type="button" aria-pressed="false">
            <span class="step-number">${formatNumber(index + 1)}</span>
            <span class="step-instruction">${escape(step)}</span>
            <svg class="step-check" viewBox="0 0 24 24" aria-hidden="true"><path d="m5 12 4 4 10-10"/></svg>
          </button></li>`).join('')}</ol>` : '<p>ချက်နည်းအဆင့်တွေ မဖြည့်ရသေးပါ။</p>'}
      </section>
    </div>
    ${recipe.steps.length ? recipeSuccessMarkup : ''}`;

  const steps = container.querySelector('.detail-steps');
  const progress = container.querySelector('#step-progress');
  if (steps) {
    const showSuccess = bindRecipeSuccess(container.querySelector('.recipe-success'), returnToRecipes);
    steps.addEventListener('click', (event) => {
      const step = event.target.closest('.step-card');
      if (!step) return;
      const checked = step.getAttribute('aria-pressed') !== 'true';
      step.setAttribute('aria-pressed', checked);
      const completed = steps.querySelectorAll('[aria-pressed="true"]').length;
      progress.value = `${formatNumber(completed)} / ${formatNumber(recipe.steps.length)} ပြီးပြီ`;
      if (checked && completed === recipe.steps.length) showSuccess(step);
    });
  }

  const controls = container.querySelector('.servings-controls');
  if (controls) {
    const decrease = controls.querySelector('[data-serving-change="-1"]');
    const amounts = container.querySelectorAll('.detail-amount');
    const output = controls.querySelector('output');
    decrease.disabled = servings === 1;
    controls.addEventListener('click', (event) => {
      const button = event.target.closest('[data-serving-change]');
      if (!button || button.disabled) return;
      servings = Math.max(1, servings + Number(button.dataset.servingChange));
      decrease.disabled = servings === 1;
      output.value = formatNumber(servings);
      amounts.forEach((amount, index) => { amount.textContent = amountFor(recipe.ingredients[index]); });
    });
  }
}
