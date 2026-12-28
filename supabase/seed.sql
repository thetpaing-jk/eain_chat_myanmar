-- Original Burmese-language starter recipes for the local catalog.
-- Re-running the seed leaves existing recipe slugs and editorial edits intact.
do $seed$
declare
  dish jsonb;
  new_recipe_id uuid;
begin
  insert into public.categories (slug, name_mm, name_en) values
    ('curry', 'ဟင်း', 'Curry'),
    ('fried-rice', 'ထမင်းကြော်', 'Fried rice'),
    ('salad', 'အသုပ်', 'Salad'),
    ('soup', 'ဟင်းချို', 'Soup'),
    ('stir-fry', 'အကြော်', 'Stir fry')
  on conflict (slug) do nothing;

  insert into public.ingredients (name_mm, name_en, category, is_pantry_staple) values
    ('ကြက်ဥ', 'Egg', 'protein', false),
    ('ခရမ်းချဉ်သီး', 'Tomato', 'vegetable', false),
    ('ကြက်သွန်နီ', 'Onion', 'vegetable', false),
    ('ကြက်သွန်ဖြူ', 'Garlic', 'vegetable', false),
    ('အာလူး', 'Potato', 'vegetable', false),
    ('ရွှေဖရုံသီး', 'Pumpkin', 'vegetable', false),
    ('သခွားသီး', 'Cucumber', 'vegetable', false),
    ('ကန်စွန်းရွက်', 'Water spinach', 'vegetable', false),
    ('ထမင်း', 'Cooked rice', 'grain', false),
    ('ငရုတ်သီးစိမ်း', 'Fresh chili', 'seasoning', false),
    ('သံပရာသီး', 'Lime', 'fruit', false),
    ('ပဲမှုန့်အကျက်', 'Roasted chickpea flour', 'seasoning', false),
    ('နနွင်းမှုန့်', 'Ground turmeric', 'seasoning', false),
    ('ငရုတ်သီးမှုန့်', 'Ground chili', 'seasoning', false),
    ('ဆီ', 'Cooking oil', 'pantry', true),
    ('ဆား', 'Salt', 'pantry', true),
    ('ရေ', 'Water', 'pantry', true)
  on conflict (name_mm) do nothing;

  insert into public.ingredient_aliases (ingredient_id, alias)
  select ingredient.id, alternative.alias
  from (values
    ('ကြက်ဥ', 'ကြက်ဥအစိမ်း'),
    ('ခရမ်းချဉ်သီး', 'ခရမ်းချဉ်'),
    ('ကြက်သွန်နီ', 'ကြက်သွန်ဥနီ'),
    ('ကြက်သွန်ဖြူ', 'ကြက်သွန်ဥဖြူ'),
    ('ရွှေဖရုံသီး', 'ဖရုံသီး'),
    ('ရွှေဖရုံသီး', 'ရွှေဖရုံ'),
    ('သခွားသီး', 'သခွား'),
    ('ကန်စွန်းရွက်', 'ကန်စွန်း'),
    ('ကန်စွန်းရွက်', 'Morning glory'),
    ('ထမင်း', 'ထမင်းဖြူ'),
    ('ထမင်း', 'ထမင်းကျက်'),
    ('ငရုတ်သီးစိမ်း', 'ငရုတ်သီး'),
    ('သံပရာသီး', 'သံပုရာသီး'),
    ('သံပရာသီး', 'သံပုရာ'),
    ('ပဲမှုန့်အကျက်', 'ပဲမှုန့်'),
    ('နနွင်းမှုန့်', 'ဆနွင်းမှုန့်'),
    ('နနွင်းမှုန့်', 'နနွင်း'),
    ('ဆီ', 'ဟင်းချက်ဆီ'),
    ('ဆီ', 'စားဆီ')
  ) as alternative(ingredient_name, alias)
  join public.ingredients as ingredient on ingredient.name_mm = alternative.ingredient_name
  on conflict (ingredient_id, normalized_alias) do nothing;

  for dish in select value from jsonb_array_elements($recipes$
    [
      {
        "slug": "tomato-scrambled-eggs",
        "review_status": "verified",
        "name_mm": "ခရမ်းချဉ်သီး ကြက်ဥမွှေကြော်",
        "name_en": "Tomato Scrambled Eggs",
        "description": "ခရမ်းချဉ်သီးအနှစ်နဲ့ ကြက်ဥကို ရောမွှေကြော်ထားတဲ့ ထမင်းတွဲဖက်ဟင်း။",
        "category": "stir-fry", "prep": 5, "cook": 10,
        "ingredients": [
          ["ကြက်ဥ", "၂ လုံး", "main"], ["ခရမ်းချဉ်သီး", "အလတ် ၂ လုံး", "main"],
          ["ဆီ", "စားပွဲတင်ဇွန်း ၁ ဇွန်း", "required"], ["ဆား", "လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း", "required"]
        ],
        "steps": [
          "ခရမ်းချဉ်သီးကို ရေစီးအောက်မှာ ဆေးပါ။ ခရမ်းချဉ်သီးကို အတုံးသေးသေး လှီးပါ။ ကြက်ဥကို ဆားတစ်ဝက်နဲ့ ခလောက်ထားပါ။",
          "ဒယ်အိုးထဲ ဆီထည့်ပြီး မီးအလယ်အလတ်နဲ့ အပူပေးပါ။ ခရမ်းချဉ်သီးနဲ့ ကျန်တဲ့ဆားကို ထည့်ပြီး အနှစ်ပျော့လာအောင် မွှေပါ။",
          "ကြက်ဥထည့်ပြီး အနားကနေ အလယ်ဆီ ဖြည်းဖြည်းခေါက်မွှေပါ။ ကြက်ဥကျက်ပြီး အရည်မကျန်တော့ရင် မီးပိတ်ပါ။ ကြက်ဥအတွင်းအပူချိန် ၇၁°C ရောက်အောင် ကြော်ပါ။"
        ]
      },
      {
        "slug": "garlic-fried-rice",
        "review_status": "verified",
        "name_mm": "ကြက်သွန်ဖြူ ထမင်းကြော်",
        "name_en": "Garlic Fried Rice",
        "description": "ကြက်သွန်ဖြူဆီသတ်နံ့ မွှေးတဲ့ ရိုးရိုးထမင်းကြော်။",
        "category": "fried-rice", "prep": 5, "cook": 10,
        "ingredients": [
          ["ထမင်း", "ခွက် ၂ ခွက်", "main"], ["ကြက်သွန်ဖြူ", "၄ မြွှာ", "main"],
          ["ဆီ", "စားပွဲတင်ဇွန်း ၁ ဇွန်း", "required"], ["ဆား", "လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း", "required"],
          ["ငရုတ်သီးစိမ်း", "၁ တောင့်", "optional"]
        ],
        "steps": [
          "ထမင်းအကျန် သုံးမယ်ဆိုရင် ချက်ပြီး တစ်နာရီအတွင်း အအေးခံပြီး ရေခဲသေတ္တာထဲထားတဲ့ ထမင်းကို ၂၄ နာရီအတွင်း သုံးပါ။ တစ်ကြိမ်သာ ပြန်နွှေးပါ။ ကြက်သွန်ဖြူ နုပ်နုပ်စဉ်းပါ။ ထမင်းကို ခက်ရင်းနဲ့ ဖြည်းဖြည်းဖွပြီး အလုံးအခဲတွေ ခွဲထားပါ။",
          "ဒယ်အိုးထဲ ဆီထည့်ပြီး ကြက်သွန်ဖြူကို မီးအလယ်အလတ်နဲ့ ရွှေရောင်သန်းလာရုံ ဆီသတ်ပါ။",
          "ထမင်းနဲ့ ဆားထည့်ပြီး တစ်ပြင်လုံး အငွေ့ထွက်ပူလာသည်အထိ မွှေကြော်ပါ။ စပ်စပ်ကြိုက်ရင် ငရုတ်သီးလှီးထည့်ပြီး ခဏမွှေပါ။"
        ]
      },
      {
        "slug": "potato-curry",
        "review_status": "verified",
        "name_mm": "အာလူး ဆီပြန်ဟင်း",
        "name_en": "Potato Curry",
        "description": "ကြက်သွန်ဆီသတ်အနှစ်ထဲ အာလူးတုံးနူးနူးလေးတွေ တည်ထားတဲ့ဟင်း။",
        "category": "curry", "prep": 10, "cook": 25,
        "ingredients": [
          ["အာလူး", "အလတ် ၃ လုံး", "main"], ["ကြက်သွန်နီ", "၁ လုံး", "required"],
          ["ကြက်သွန်ဖြူ", "၂ မြွှာ", "required"], ["ဆီ", "စားပွဲတင်ဇွန်း ၂ ဇွန်း", "required"],
          ["ဆား", "လက်ဖက်ရည်ဇွန်း ½ ဇွန်း", "required"], ["ရေ", "ခွက် ၁ ခွက်", "required"],
          ["နနွင်းမှုန့်", "လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း", "optional"]
        ],
        "steps": [
          "အစိမ်းရောင်များနေတဲ့၊ ခါးနေတဲ့ သို့မဟုတ် အပင်ပေါက်ကြီးနေတဲ့ အာလူးကို မသုံးပါနဲ့။ အာလူးအခွံခွာပြီး တစ်ကိုက်စာတုံး လှီးပါ။ ကြက်သွန်နီနဲ့ ကြက်သွန်ဖြူကို နုပ်နုပ်စဉ်းပါ။",
          "ကြက်သွန်နီကို ဆီနဲ့ ပျော့လာအောင် ဆီသတ်ပါ။ ကြက်သွန်ဖြူနဲ့ နနွင်းမှုန့်သုံးမယ်ဆိုရင် အခုထည့်ပြီး ခဏမွှေပါ။",
          "အာလူး၊ ဆားနဲ့ ရေထည့်ပြီး အဖုံးအုပ်ကာ မီးအေးအေးနဲ့ တည်ပါ။ ခက်ရင်းနဲ့ ထိုးလို့ရအောင် နူးလာရင် အဖုံးဖွင့်ပြီး ဟင်းရည်အနှစ်ကျလာအောင် ဆက်တည်ပါ။"
        ]
      },
      {
        "slug": "tomato-and-onion-salad",
        "review_status": "verified",
        "name_mm": "ခရမ်းချဉ်သီး ကြက်သွန်နီသုပ်",
        "name_en": "Tomato and Onion Salad",
        "description": "သံပရာရည်နဲ့ ဖွဖွနယ်ထားတဲ့ ချဉ်ချဉ်လေး အိမ်ချက်အသုပ်။",
        "category": "salad", "prep": 10, "cook": 0,
        "ingredients": [
          ["ခရမ်းချဉ်သီး", "အလတ် ၂ လုံး", "main"], ["ကြက်သွန်နီ", "အလတ် တစ်ခြမ်း", "required"],
          ["သံပရာသီး", "တစ်ခြမ်း", "required"], ["ဆား", "လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း", "required"],
          ["ငရုတ်သီးစိမ်း", "၁ တောင့်", "optional"]
        ],
        "steps": [
          "သံပရာသီးနဲ့ ငရုတ်သီး သုံးမယ်ဆိုရင် ရေစီးအောက်မှာ ဆေးပါ။ ခရမ်းချဉ်သီးကို ရေဆေးပြီး ပါးပါးလှီးပါ။ ကြက်သွန်နီကို အခွံခွာပြီး ပါးပါးလှီးပါ။",
          "ပန်းကန်ထဲ ခရမ်းချဉ်သီးနဲ့ ကြက်သွန်နီထည့်ပါ။ သံပရာရည်ညှစ်၊ ဆားဖြူးပြီး ဖွဖွနယ်ပါ။ စပ်စပ်ကြိုက်ရင် ငရုတ်သီးပါးပါးလှီးထည့်ပါ။"
        ]
      },
      {
        "slug": "cucumber-chickpea-salad",
        "review_status": "verified",
        "name_mm": "သခွားသီး ပဲမှုန့်သုပ်",
        "name_en": "Cucumber Salad with Roasted Chickpea Flour",
        "description": "သခွားသီးကြွပ်ကြွပ်ကို သံပရာရည်နဲ့ ပဲမှုန့်အကျက် ရောနယ်ထားတဲ့ အသုပ်။",
        "category": "salad", "prep": 12, "cook": 0,
        "ingredients": [
          ["သခွားသီး", "အလတ် ၁ လုံး", "main"], ["ပဲမှုန့်အကျက်", "စားပွဲတင်ဇွန်း ၁ ဇွန်း", "required"],
          ["သံပရာသီး", "တစ်ခြမ်း", "required"], ["ဆား", "လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း", "required"],
          ["ကြက်သွန်နီ", "အလတ် ¼ လုံး", "optional"]
        ],
        "steps": [
          "သံပရာသီးကို မညှစ်ခင် ရေစီးအောက်မှာ ဆေးပါ။ သခွားသီးကို ရေဆေးပြီး အလျားလိုက်ခြမ်းပါ။ အစေ့အုံကြီးနေရင် ဇွန်းနဲ့ ခြစ်ထုတ်ပြီး ပါးပါးလှီးပါ။",
          "သံပရာရည်၊ ဆားနဲ့ ပဲမှုန့်အကျက်ကို ပန်းကန်ထဲ အရင်ရောမွှေပါ။ သခွားသီးနဲ့ ပါးပါးလှီးထားတဲ့ ကြက်သွန်နီ သုံးမယ်ဆိုရင် ထည့်နယ်ပြီး ချက်ချင်းစားပါ။"
        ]
      },
      {
        "slug": "pumpkin-garlic-soup",
        "review_status": "verified",
        "name_mm": "ရွှေဖရုံသီး ဟင်းချို",
        "name_en": "Pumpkin and Garlic Soup",
        "description": "ရွှေဖရုံသီးရဲ့ သဘာဝအချိုနဲ့ ကြက်သွန်ဖြူနံ့ပါတဲ့ ဟင်းချိုကြည်။",
        "category": "soup", "prep": 10, "cook": 20,
        "ingredients": [
          ["ရွှေဖရုံသီး", "၃၀၀ ဂရမ်", "main"], ["ကြက်သွန်ဖြူ", "၂ မြွှာ", "required"],
          ["ရေ", "ခွက် ၃ ခွက်", "required"], ["ဆား", "လက်ဖက်ရည်ဇွန်း ½ ဇွန်း", "required"],
          ["ကြက်သွန်နီ", "အလတ် တစ်ခြမ်း", "optional"]
        ],
        "steps": [
          "ရွှေဖရုံသီးကို ရေစီးအောက်မှာ ဆေးပြီးမှ အခွံခွာ၊ အစေ့ထုတ်ကာ တစ်ကိုက်စာတုံး လှီးပါ။ ကြက်သွန်ဖြူကို ထောင်းချေပါ။",
          "ရေ၊ ကြက်သွန်ဖြူနဲ့ ကြက်သွန်နီသုံးမယ်ဆိုရင် လှီးထည့်ပြီး ဆူအောင်တည်ပါ။ ရွှေဖရုံသီးနဲ့ ဆားထည့်ပြီး မီးလျှော့ပါ။",
          "ရွှေဖရုံသီးကို ဇွန်းနဲ့ ထိုးလို့ရအောင် နူးလာရင် အရသာမြည်းပြီး မီးပိတ်ပါ။"
        ]
      },
      {
        "slug": "boiled-egg-tomato-curry",
        "review_status": "verified",
        "name_mm": "ကြက်ဥပြုတ် ခရမ်းချဉ်သီးဟင်း",
        "name_en": "Boiled Egg and Tomato Curry",
        "description": "ကြက်ဥပြုတ်ကို ကြက်သွန်နီနဲ့ ခရမ်းချဉ်သီးဆီသတ်အနှစ်မှာ တည်ထားတဲ့ဟင်း။",
        "category": "curry", "prep": 10, "cook": 25,
        "ingredients": [
          ["ကြက်ဥ", "၄ လုံး", "main"], ["ခရမ်းချဉ်သီး", "အလတ် ၂ လုံး", "required"],
          ["ကြက်သွန်နီ", "၁ လုံး", "required"], ["ဆီ", "စားပွဲတင်ဇွန်း ၁ ဇွန်း", "required"],
          ["ဆား", "လက်ဖက်ရည်ဇွန်း ½ ဇွန်း", "required"], ["ရေ", "ဟင်းအနှစ်အတွက် ခွက် ½ ခွက်နှင့် ကြက်ဥပြုတ်ရန် လိုသလောက်", "required"],
          ["ငရုတ်သီးမှုန့်", "လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း", "optional"]
        ],
        "steps": [
          "ခရမ်းချဉ်သီးကို မလှီးခင် ရေစီးအောက်မှာ ဆေးပါ။ ကြက်ဥတွေကို ရေမြုပ်အောင်ထည့်ပြီး အနှစ်ခဲသည်အထိ ပြုတ်ပါ။ အအေးခံ၊ အခွံခွာပြီး တစ်ဝက်စီ ခြမ်းထားပါ။",
          "ကြက်သွန်နီကို နုပ်နုပ်စဉ်းပြီး ဆီသတ်ပါ။ ခရမ်းချဉ်သီးတုံး၊ ဆားနဲ့ ငရုတ်သီးမှုန့်သုံးမယ်ဆိုရင် ထည့်ပြီး အနှစ်ကျလာအောင် မွှေပါ။",
          "ဟင်းအနှစ်ထဲ ရေခွက်တစ်ဝက်ထည့်ပြီး အနည်းငယ်ပျစ်လာအောင် တည်ပါ။ ကြက်ဥခြမ်းတွေထည့်၊ အနှစ်ရည်ကို ဇွန်းနဲ့ ခပ်လောင်းပြီး နွေးလာတဲ့အခါ မီးပိတ်ပါ။"
        ]
      },
      {
        "slug": "garlic-water-spinach-stir-fry",
        "review_status": "verified",
        "name_mm": "ကန်စွန်းရွက် ကြက်သွန်ဖြူကြော်",
        "name_en": "Garlic Water Spinach",
        "description": "ကန်စွန်းရွက်ကို ကြက်သွန်ဖြူနဲ့ မီးပြင်းပြင်း အမြန်မွှေကြော်ထားတဲ့ အရွက်ကြော်။",
        "category": "stir-fry", "prep": 10, "cook": 5,
        "ingredients": [
          ["ကန်စွန်းရွက်", "၁ စည်း (၂၀၀ ဂရမ်ခန့်)", "main"], ["ကြက်သွန်ဖြူ", "၃ မြွှာ", "required"],
          ["ဆီ", "စားပွဲတင်ဇွန်း ၁ ဇွန်း", "required"], ["ဆား", "လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း", "required"],
          ["ငရုတ်သီးစိမ်း", "၁ တောင့်", "optional"]
        ],
        "steps": [
          "စားသုံးရန် စိုက်ပျိုးရောင်းချတဲ့ ကန်စွန်းရွက်ကို သုံးပါ။ ကန်စွန်းရွက်ကို ရေသေချာဆေးပြီး ရေစစ်ပါ။ ပင်စည်အရင့်တွေ ဖယ်ပြီး လက်နှစ်ဆစ်စာလောက် ဖြတ်ထားပါ။",
          "ဒယ်အိုးထဲ ဆီပူလာရင် ထောင်းချေထားတဲ့ ကြက်သွန်ဖြူထည့်ပါ။ ငရုတ်သီးသုံးမယ်ဆိုရင် ခြမ်းပြီး အတူထည့်ပါ။",
          "ပင်စည်ပိုင်းကို အရင်ထည့်မွှေပါ။ ပြီးရင် အရွက်နဲ့ ဆားထည့်ပြီး အရွက်ပျော့ကာ ပင်စည်ကျက်လာတဲ့အခါ မီးပိတ်ပါ။"
        ]
      }
    ]
  $recipes$::jsonb)
  loop
    insert into public.recipes (
      slug, name_mm, name_en, description_mm, category_id, prep_minutes, cook_minutes,
      servings, difficulty, review_status
    ) values (
      dish->>'slug', dish->>'name_mm', dish->>'name_en', dish->>'description',
      (select id from public.categories where slug = dish->>'category'),
      (dish->>'prep')::integer, (dish->>'cook')::integer, 2, 'easy', coalesce(dish->>'review_status', 'draft')
    )
    on conflict (slug) do nothing
    returning id into new_recipe_id;

    if new_recipe_id is null then
      continue;
    end if;

    insert into public.recipe_ingredients (recipe_id, ingredient_id, quantity_text, role, sort_order)
    select new_recipe_id,
      (select id from public.ingredients where name_mm = entry.value->>0),
      entry.value->>1, entry.value->>2, entry.position
    from jsonb_array_elements(dish->'ingredients') with ordinality as entry(value, position);

    insert into public.recipe_steps (recipe_id, step_number, instruction_mm)
    select new_recipe_id, entry.position, entry.instruction
    from jsonb_array_elements_text(dish->'steps') with ordinality as entry(instruction, position);
  end loop;
end;
$seed$;
