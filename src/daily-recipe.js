const daysInMilliseconds = 24 * 60 * 60 * 1000;
const yangonDate = new Intl.DateTimeFormat('en', {
  timeZone: 'Asia/Yangon', year: 'numeric', month: 'numeric', day: 'numeric',
});

export function dailyRecipe(recipes, date = new Date()) {
  const rotation = recipes.filter(({ slug }) => slug).sort((a, b) => (
    a.slug < b.slug ? -1 : a.slug > b.slug ? 1 : 0
  ));
  if (!rotation.length) return null;

  const { year, month, day } = Object.fromEntries(yangonDate.formatToParts(date)
    .map(({ type, value }) => [type, Number(value)]));
  const dayIndex = Date.UTC(year, month - 1, day) / daysInMilliseconds;
  const index = ((dayIndex % rotation.length) + rotation.length) % rotation.length;
  return rotation[index];
}
