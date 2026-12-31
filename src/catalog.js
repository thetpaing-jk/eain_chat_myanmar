export const stapleNames = new Set(['ဆီ', 'ဆား']);

export const sampleCatalog = {
  ingredients: [
    ['egg', 'ကြက်ဥ', 'egg', 'protein'], ['chicken', 'ကြက်သား', 'chicken', 'protein'],
    ['onion', 'ကြက်သွန်နီ', 'onion', 'vegetable'], ['garlic', 'ကြက်သွန်ဖြူ', 'garlic', 'vegetable'],
    ['tomato', 'ခရမ်းချဉ်သီး', 'tomato', 'vegetable'], ['roselle', 'ချဉ်ပေါင်ရွက်', 'roselle', 'vegetable'],
    ['lentil', 'ပဲနီလေး', 'red lentils', 'legume'], ['potato', 'အာလူး', 'potato', 'vegetable'],
    ['chili', 'ငရုတ်သီး', 'chili', 'seasoning'], ['oil', 'ဆီ', 'oil', 'pantry'],
    ['rice', 'ထမင်း', 'cooked rice', 'grain'], ['lime', 'သံပရာသီး', 'lime', 'fruit'], ['salt', 'ဆား', 'salt', 'pantry'],
    ['water', 'ရေ', 'water', 'pantry'],
  ].map(([id, name, english, category]) => ({ id, name, category, aliases: [english] })),
  recipes: [
    {
      id: 'tomato-eggs', name: 'ခရမ်းချဉ်သီး ကြက်ဥမွှေ', minutes: 15,
      description: 'ခရမ်းချဉ်သီးအနှစ်နဲ့ ကြက်ဥမွှေကြော်။',
      ingredients: [
        { id: 'egg', amount: '၂ လုံး' }, { id: 'tomato', amount: '၂ လုံး' },
        { id: 'oil', amount: 'စားပွဲတင်ဇွန်း ၁ ဇွန်း' }, { id: 'salt', amount: 'အနည်းငယ်' },
      ],
      steps: [
        'ခရမ်းချဉ်သီးကို အတုံးသေးသေး လှီးပြီး ကြက်ဥကို ဆားနဲ့ ခလောက်ထားပါ။',
        'ဒယ်အိုးထဲ ဆီပူလာရင် ခရမ်းချဉ်သီးထည့်ပြီး နူးအောင် မွှေပါ။',
        'ကြက်ဥထည့်ပြီး ကျက်သည်အထိ ဖြည်းဖြည်း မွှေပေးပါ။',
      ],
    },
    {
      id: 'garlic-rice', name: 'ကြက်သွန်ဖြူ ထမင်းကြော်', minutes: 15,
      description: 'ကြက်သွန်ဖြူနံ့မွှေးတဲ့ ထမင်းကြော်။',
      ingredients: [
        { id: 'rice', amount: 'ပန်းကန် ၂ လုံး' }, { id: 'garlic', amount: '၃ မြွှာ' },
        { id: 'oil', amount: 'စားပွဲတင်ဇွန်း ၁ ဇွန်း' }, { id: 'salt', amount: 'အနည်းငယ်' },
        { id: 'chili', amount: 'နှစ်သက်သလောက်', optional: true },
      ],
      steps: ['ကြက်သွန်ဖြူကို နုပ်နုပ်စဉ်းပြီး ဆီနဲ့ မွှေးလာအောင် ဆီသတ်ပါ။', 'ထမင်းထည့်ပြီး ဆားနဲ့ နယ်သလို မွှေကြော်ပါ။', 'ထမင်းတစ်ပြင်လုံး ပူလာအောင် မွှေပြီး နှစ်သက်ရင် ငရုတ်သီးထည့်ပါ။'],
    },
    {
      id: 'potato-curry', name: 'အာလူး ဆီပြန်ဟင်း', minutes: 30,
      description: 'အာလူးနူးနူးနဲ့ ကြက်သွန်ဆီသတ်ဟင်း။',
      ingredients: [
        { id: 'potato', amount: '၃ လုံး' }, { id: 'onion', amount: '၁ လုံး' },
        { id: 'garlic', amount: '၂ မြွှာ' }, { id: 'oil', amount: 'စားပွဲတင်ဇွန်း ၂ ဇွန်း' },
        { id: 'salt', amount: 'အနည်းငယ်' },
      ],
      steps: ['အာလူးကို အခွံခွာပြီး ကိုက်လို့ရမယ့် အရွယ် လှီးပါ။', 'ကြက်သွန်နီနဲ့ ကြက်သွန်ဖြူကို မွှေးလာအောင် ဆီသတ်ပြီး အာလူးထည့်ပါ။', 'ရေနည်းနည်းနဲ့ ဆားထည့်ပြီး အာလူးနူး၊ အနှစ်ကျလာအောင် တည်ပါ။'],
    },
    {
      id: 'tomato-salad', name: 'ခရမ်းချဉ်သီးသုပ်', minutes: 10,
      description: 'သံပရာရည်နဲ့ ချဉ်ချဉ်စပ်စပ် ခရမ်းချဉ်သီးသုပ်။',
      ingredients: [
        { id: 'tomato', amount: '၂ လုံး' }, { id: 'onion', amount: '၁ လုံး' },
        { id: 'lime', amount: 'တစ်ခြမ်း' }, { id: 'salt', amount: 'အနည်းငယ်' },
        { id: 'chili', amount: 'နှစ်သက်သလောက်', optional: true },
      ],
      steps: ['ခရမ်းချဉ်သီးနဲ့ ကြက်သွန်နီကို ပါးပါးလှီးပါ။', 'သံပရာရည်ညှစ်၊ ဆားထည့်ပြီး ဖွဖွနယ်ပါ။ စပ်စပ်ကြိုက်ရင် ငရုတ်သီးထည့်ပါ။'],
    },
    {
      id: 'onion-lentils', name: 'ပဲနီလေး ကြက်သွန်နီဟင်း', minutes: 25,
      description: 'ကြက်သွန်နီဆီသတ်နံ့ပါတဲ့ ပဲဟင်းပျစ်ပျစ်။',
      ingredients: [
        { id: 'lentil', amount: 'ခွက် တစ်ဝက်' }, { id: 'onion', amount: '၁ လုံး' },
        { id: 'oil', amount: 'စားပွဲတင်ဇွန်း ၁ ဇွန်း' }, { id: 'water', amount: 'ခွက် ၂ ခွက်' },
        { id: 'salt', amount: 'အနည်းငယ်' },
      ],
      steps: [
        'ပဲနီလေး ခွက်တစ်ဝက်ကို ရေဆေးပြီး ရေစစ်ထားပါ။ ရေ ၂ ခွက်နဲ့ ဆီ စားပွဲတင်ဇွန်း ၁ ဇွန်း တိုင်းထားပါ။ ကြက်သွန်နီ ၁ လုံးကို ပါးပါးလှီးပါ။',
        'အိုးထဲ ပဲနဲ့ ရေ ၂ ခွက်ထည့်ပြီး မီးအလယ်အလတ်နဲ့ ဆူအောင်တည်ပါ။ ဆူလာရင် မီးလျှော့ပြီး အသာပွက်ရုံ ၁၅–၂၀ မိနစ်ခန့် တည်ပါ။ အိုးအောက်မကပ်အောင် အခါအားလျော်စွာ မွှေပါ။',
        'သီးသန့်ဒယ်အိုးထဲ ဆီထည့်ပြီး မီးအလယ်အလတ်နဲ့ ကြက်သွန်နီကို ၄–၆ မိနစ်ခန့် မွှေကြော်ပါ။ ပျော့ပြီး အနားရွှေညိုလာရင် ပဲအိုးထဲ လောင်းပါ။',
        'ပဲကို ဇွန်းနဲ့ ဖိကြည့်ပါ။ လွယ်လွယ်ကြေပြီး အလယ်မှာ အမာမကျန်တော့ရင် ဆားနည်းနည်းစီထည့် မြည်းပါ။ အနှစ်ပျစ်လွန်းရင် ရေပူ တစ်ဇွန်းစီထည့်မွှေပြီး ပွက်လာမှ မီးပိတ်ပါ။',
      ],
    },
    {
      id: 'chicken-onion', name: 'ကြက်သား ကြက်သွန်နီချက်', minutes: 35,
      description: 'ကြက်သွန်နီနဲ့ ခရမ်းချဉ်သီး အနှစ်ထဲ ကြက်သားနှပ်ထားတဲ့ဟင်း။',
      ingredients: [
        { id: 'chicken', amount: '၂၅၀ ဂရမ်' }, { id: 'onion', amount: '၁ လုံး' },
        { id: 'tomato', amount: '၁ လုံး' }, { id: 'oil', amount: 'စားပွဲတင်ဇွန်း ၁ ဇွန်း' },
        { id: 'water', amount: 'ခွက် တစ်ဝက်' }, { id: 'salt', amount: 'အနည်းငယ်' },
      ],
      steps: ['ကြက်သွန်နီကို ဆီသတ်ပြီး ခရမ်းချဉ်သီးလှီးထည့်ပါ။ အနှစ်ပျော့လာအောင် မွှေပါ။', 'ကြက်သား၊ ရေနဲ့ ဆားထည့်ပြီး တည်ပါ။ အသားအထူဆုံးနေရာ ၇၄°C ရောက်အောင် ချက်ပါ။'],
    },
    {
      id: 'roselle-garlic', name: 'ချဉ်ပေါင် ကြက်သွန်ဖြူကြော်', minutes: 15,
      description: 'ချဉ်ပေါင်ရွက်ကို ကြက်သွန်ဖြူနံ့မွှေးအောင် မွှေကြော်ထားတာပါ။',
      ingredients: [
        { id: 'roselle', amount: '၁ စည်း' }, { id: 'garlic', amount: '၃ မြွှာ' },
        { id: 'oil', amount: 'စားပွဲတင်ဇွန်း ၁ ဇွန်း' }, { id: 'salt', amount: 'အနည်းငယ်' },
        { id: 'chili', amount: '၁ တောင့်', optional: true },
      ],
      steps: ['ချဉ်ပေါင်ရွက်ကို ရေဆေး၊ ရိုးမာတွေ ဖယ်ပြီး ရေစစ်ပါ။', 'ကြက်သွန်ဖြူနဲ့ ငရုတ်သီး သုံးမယ်ဆိုရင် ဆီသတ်ပါ။ ချဉ်ပေါင်ရွက်နဲ့ ဆားထည့်ပြီး အရွက်နူး၊ ရည်ခန်းလာတဲ့အထိ မွှေပါ။'],
    },
  ],
};

export async function loadCatalog(baseUrl, publishableKey) {
  const endpoint = `${baseUrl.replace(/\/+$/, '')}/rest/v1`;
  async function get(table, select, order) {
    const query = new URLSearchParams({ select });
    if (order) query.set('order', order);
    const response = await fetch(`${endpoint}/${table}?${query}`, {
      headers: { apikey: publishableKey },
      signal: AbortSignal.timeout(6000),
    });
    if (!response.ok) throw new Error(`Catalog request failed (${response.status})`);
    return response.json();
  }

  const [ingredients, recipes] = await Promise.all([
    get('ingredients', 'id,name_mm,name_en,category,ingredient_aliases(alias)', 'name_mm'),
    get('recipes', 'id,slug,name_mm,description_mm,prep_minutes,cook_minutes,kcal_per_serving,image_url,difficulty,servings,recipe_ingredients(ingredient_id,quantity,unit,quantity_text,role,sort_order),recipe_steps(step_number,instruction_mm)', 'name_mm'),
  ]);
  const usedIngredients = new Set(recipes.flatMap((recipe) => recipe.recipe_ingredients.map((item) => item.ingredient_id)));

  return {
    ingredients: ingredients.filter((row) => usedIngredients.has(row.id)).map((row) => ({
      id: row.id, name: row.name_mm, category: row.category,
      aliases: [row.name_en, ...(row.ingredient_aliases ?? []).map(({ alias }) => alias)].filter(Boolean),
    })),
    recipes: recipes.map((row) => ({
      id: row.id, slug: row.slug, name: row.name_mm, description: row.description_mm,
      minutes: row.cook_minutes === 0 ? row.prep_minutes ?? 0 : row.cook_minutes,
      prepOnly: row.cook_minutes === 0 && row.prep_minutes > 0,
      kcalPerServing: row.kcal_per_serving,
      imageUrl: row.image_url, difficulty: row.difficulty, servings: row.servings,
      ingredients: [...row.recipe_ingredients].sort((a, b) => a.sort_order - b.sort_order).map((item) => ({
        id: item.ingredient_id,
        quantity: item.quantity, unit: item.unit,
        amount: item.quantity_text || [item.quantity, item.unit].filter((part) => part != null).join(' '),
        optional: item.role === 'optional',
      })),
      steps: [...row.recipe_steps].sort((a, b) => a.step_number - b.step_number).map((step) => step.instruction_mm),
    })),
  };
}
