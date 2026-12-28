const confetti = Array.from({ length: 16 }, (_, index) => (
  `<i style="--angle:${index * 22.5}deg;--flight:${3.5 + index % 3}rem"></i>`
)).join('');

export const recipeSuccessMarkup = `
  <dialog class="recipe-success" aria-labelledby="recipe-success-title" aria-describedby="recipe-success-message">
    <div class="recipe-success-card">
      <div class="recipe-success-art" aria-hidden="true">
        <div class="recipe-confetti">${confetti}</div>
        <svg class="recipe-success-pot" viewBox="0 0 128 112" focusable="false">
          <g class="recipe-pot-steam">
            <path d="M47 32c-8-7 8-12 0-20"/>
            <path d="M64 28c-8-7 8-12 0-20"/>
            <path d="M81 32c-8-7 8-12 0-20"/>
          </g>
          <path d="M32 61c-11-8-22-4-20 4 1 6 9 9 17 8m67-12c11-8 22-4 20 4-1 6-9 9-17 8" fill="var(--paprika)"/>
          <path d="M27 57h74l-4 20c-3 15-16 23-33 23S34 92 31 77Z" fill="var(--paprika)"/>
          <path d="M36 76c16 7 40 7 56 0m-50 8 7 6 7-4 8 7 8-7 7 4 7-6" stroke="var(--peach)"/>
          <g class="recipe-pot-lid">
            <path d="M57 45v-5c0-5 14-5 14 0v5Z" fill="var(--paprika)"/>
            <path d="M24 56c8-9 23-12 40-12s32 3 40 12c2 3-1 6-4 6H28c-3 0-6-3-4-6Z" fill="var(--peach)"/>
          </g>
        </svg>
      </div>
      <h2 id="recipe-success-title">ချက်ပြုတ်ပြီးပါပြီ!</h2>
      <p id="recipe-success-message">ထမင်းပူပူနဲ့ မြိန်မြိန်စားပါ။</p>
      <div class="recipe-success-actions">
        <button type="button" class="action" data-success-home>ဟင်းများသို့ ပြန်မယ်</button>
        <button type="button" class="action secondary-action" data-success-close autofocus>ပိတ်မယ်</button>
      </div>
    </div>
  </dialog>`;

export function bindRecipeSuccess(dialog, returnToRecipes) {
  const home = dialog.querySelector('[data-success-home]');
  const close = dialog.querySelector('[data-success-close]');
  let trigger;
  let pressedBackdrop = false;

  home.addEventListener('click', () => {
    dialog.close();
    returnToRecipes();
  });
  close.addEventListener('click', () => dialog.close());
  dialog.addEventListener('pointerdown', (event) => {
    pressedBackdrop = event.target === dialog;
  });
  dialog.addEventListener('click', (event) => {
    if (pressedBackdrop && event.target === dialog) dialog.close();
    pressedBackdrop = false;
  });
  dialog.addEventListener('close', () => {
    if (!dialog.open && trigger?.isConnected && !trigger.closest('[hidden]')) {
      trigger.focus({ preventScroll: true });
    }
  });
  dialog.addEventListener('keydown', (event) => {
    if (event.key !== 'Tab') return;
    const edge = event.shiftKey ? home : close;
    if (document.activeElement !== edge) return;
    event.preventDefault();
    (event.shiftKey ? close : home).focus();
  });

  return (step) => {
    if (dialog.open) return;
    trigger = step;
    pressedBackdrop = false;
    dialog.showModal();
  };
}
