-- Original, editorially reviewed fruit drinks. Existing catalog rows are preserved.
insert into public.categories (slug, name_mm, name_en)
values ('fruit-drinks', 'အသီးဖျော်ရည်', 'Fruit drinks')
on conflict (slug) do nothing;

insert into public.ingredients (name_mm, name_en, category, is_pantry_staple) values
  ('ဖရဲသီး', 'Watermelon', 'fruit', false),
  ('နာနတ်သီး', 'Pineapple', 'fruit', false),
  ('သရက်သီးမှည့်', 'Ripe mango', 'fruit', false),
  ('သံပရာသီး', 'Lime', 'fruit', false),
  ('သကြား', 'Sugar', 'pantry', false),
  ('ရေ', 'Water', 'pantry', true)
on conflict (name_mm) do nothing;

do $drinks$
declare
  drink jsonb;
  new_recipe_id uuid;
begin
  for drink in select value from jsonb_array_elements($catalog$[
    {
      "slug":"watermelon-juice", "name":"ဖရဲသီးဖျော်ရည်", "english":"Watermelon Juice", "minutes":8,
      "description":"ဖရဲသီးမှည့်ကို ဖျော်ထားတဲ့ မီးဖိုမလိုသော အအေးတစ်မျိုး။",
      "ingredients":[["ဖရဲသီး","အခွံမပါ ၄၀၀ ဂရမ်","main"],["သံပရာသီး","½ လုံး","optional"]],
      "steps":[
        "ဖရဲသီးအပြင်ခွံကို ရေစီးအောက်မှာ ဆေးပြီးမှ ခွဲပါ။ အခွံနဲ့ အစေ့မာတွေဖယ်ပြီး အသား ၄၀၀ ဂရမ်ကို တုံးသေးသေး လှီးပါ။",
        "ဖရဲသီးတုံးကို ဖျော်စက်ထဲ ထည့်ပြီး မီးဖိုမသုံးဘဲ စက္ကန့် ၃၀–၄၅ ခန့် မွှေပါ။ အသားတုံး မကျန်ဘဲ လောင်းလို့ရတဲ့အခါ အဆင်သင့်ပါပြီ။",
        "ချဉ်နံ့လေး လိုချင်ရင် သံပရာသီးတစ်ခြမ်း ညှစ်ထည့်ပြီး အစေ့ဖယ်ပါ။ နှစ်ခွက် ခွဲထည့်ပါ။"
      ]
    },
    {
      "slug":"pineapple-juice", "name":"နာနတ်သီးဖျော်ရည်", "english":"Pineapple Juice", "minutes":10,
      "description":"နာနတ်သီးမှည့်ရဲ့ ချိုချဉ်အရသာကို ရေအေးနဲ့ ဖျော်ထားတာပါ။",
      "ingredients":[["နာနတ်သီး","အခွံမပါ ၃၅၀ ဂရမ်","main"],["ရေ","သောက်ရေအေး ၁၅၀ မီလီလီတာ","required"]],
      "steps":[
        "နာနတ်သီးအပြင်ခွံကို ဆေးပြီး အခွံခွာပါ။ မျက်စိနဲ့ အူတိုင်မာကို ဖယ်ပြီး အသား ၃၅၀ ဂရမ်ကို တုံးသေးသေး လှီးပါ။",
        "နာနတ်သီးနဲ့ သောက်ရေအေး ၁၅၀ မီလီလီတာကို ဖျော်စက်ထဲ ထည့်ပြီး မီးဖိုမသုံးဘဲ ၄၅–၆၀ စက္ကန့်ခန့် မွှေပါ။ နာနတ်သီးတုံးကြီးတွေ မကျန်တော့ရင် ရပါပြီ။",
        "အမျှင်မပါဘဲ သောက်ချင်ရင် ဇကာနဲ့ စစ်ပြီး နှစ်ခွက် ခွဲထည့်ပါ။"
      ]
    },
    {
      "slug":"ripe-mango-juice", "name":"သရက်သီးမှည့်ဖျော်ရည်", "english":"Ripe Mango Juice", "minutes":8,
      "description":"သရက်သီးမှည့်အသားကို သောက်ရေအေးနဲ့ ချောချောလေး ဖျော်ထားတာပါ။",
      "ingredients":[["သရက်သီးမှည့်","အခွံနဲ့ အစေ့မပါ ၂၅၀ ဂရမ်","main"],["ရေ","သောက်ရေအေး ၂၀၀ မီလီလီတာ","required"]],
      "steps":[
        "သရက်သီးကို ရေဆေး၊ အခွံခွာ၊ အစေ့ဖယ်ပြီး အသား ၂၅၀ ဂရမ်ကို တုံးပါ။",
        "သရက်သီးတုံးနဲ့ သောက်ရေအေး ၂၀၀ မီလီလီတာကို ဖျော်စက်ထဲထည့်ပြီး မီးဖိုမသုံးဘဲ ၃၀–၄၅ စက္ကန့်ခန့် မွှေပါ။",
        "အသားတုံးမကျန်ဘဲ ချောမွေ့ပြီး လောင်းလို့ရတဲ့အခါ နှစ်ခွက် ခွဲထည့်ပါ။ ပျစ်လွန်းရင် သောက်ရေအေး စားပွဲတင်ဇွန်း ၁ ဇွန်းစီ ထည့်မွှေပါ။"
      ]
    },
    {
      "slug":"lime-ade", "name":"သံပရာဖျော်ရည်", "english":"Limeade", "minutes":5,
      "description":"ဖျော်စက်မလိုဘဲ သံပရာရည်၊ သကြားနဲ့ ရေအေးတို့ကို ရောဖျော်ထားတဲ့ အအေး။",
      "ingredients":[["သံပရာသီး","ညှစ်ရည် ၄၅ မီလီလီတာ (စားပွဲတင်ဇွန်း ၃ ဇွန်း)","main"],["သကြား","စားပွဲတင်ဇွန်း ၂ ဇွန်း","required"],["ရေ","သောက်ရေအေး ၃၅၀ မီလီလီတာ","required"]],
      "steps":[
        "သံပရာသီးကို ရေဆေးပြီး ခြမ်းပါ။ အရည်ညှစ်၊ အစေ့စစ်ပြီး သံပရာရည် ၄၅ မီလီလီတာ တိုင်းထားပါ။",
        "မီးဖိုမသုံးဘဲ ခွက်ကြီးထဲ သံပရာရည်၊ သကြား စားပွဲတင်ဇွန်း ၂ ဇွန်းနဲ့ သောက်ရေအေး ၁၀၀ မီလီလီတာ ထည့်ပါ။ သကြားပျော်တဲ့အထိ ၁–၂ မိနစ် မွှေပါ။",
        "ကျန်တဲ့ ရေအေး ၂၅၀ မီလီလီတာ ထည့်မွှေပါ။ ခွက်အောက်ခြေမှာ သကြားစေ့မကျန်တော့ရင် နှစ်ခွက် ခွဲထည့်ပါ။"
      ]
    }
  ]$catalog$::jsonb)
  loop
    insert into public.recipes (
      slug, name_mm, name_en, description_mm, category_id, prep_minutes, cook_minutes,
      servings, difficulty, review_status
    )
    values (
      drink->>'slug', drink->>'name', drink->>'english', drink->>'description',
      (select id from public.categories where slug = 'fruit-drinks'),
      (drink->>'minutes')::integer, 0, 2, 'easy', 'verified'
    )
    on conflict (slug) do nothing
    returning id into new_recipe_id;

    if new_recipe_id is null then
      continue;
    end if;

    insert into public.recipe_ingredients (recipe_id, ingredient_id, quantity_text, role, sort_order)
    select new_recipe_id, ingredient.id, entry.value->>1, entry.value->>2, entry.position
    from jsonb_array_elements(drink->'ingredients') with ordinality as entry(value, position)
    left join public.ingredients ingredient on ingredient.name_mm = entry.value->>0;

    insert into public.recipe_steps (recipe_id, step_number, instruction_mm)
    select new_recipe_id, entry.position, entry.instruction
    from jsonb_array_elements_text(drink->'steps') with ordinality as entry(instruction, position);
  end loop;
end;
$drinks$;
