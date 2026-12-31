-- Recipe energy estimates. Approximate, based on measured recipe quantities
-- and food composition data. Optional ingredients are excluded. All measured
-- cooking oil is counted, even where some may remain in the pan.
-- Source entries: [kcal per 100 edible grams, reference food, URL, proxy note?].
-- Recipe entries: [[name, quantity, unit, quantity text, role], edible grams, note?].
-- Kept independent of seed timing. Never rewrites the existing recipe catalog.
create function public.recipe_energy_catalog()
returns jsonb
language sql immutable parallel safe
set search_path = ''
as $function$
  select jsonb_build_object(
    'sources', $sources$
{
  "ကန်စွန်းရွက်": [19.0,"Water convolvulus,raw","https://fdc.nal.usda.gov/food-details/169301/nutrients"],
  "ကုလားပဲပြုတ်": [164.0,"Chickpeas (garbanzo beans, bengal gram), mature seeds, cooked, boiled, without salt","https://fdc.nal.usda.gov/food-details/173757/nutrients"],
  "ကျောက်ဖရုံသီး": [13.0,"Waxgourd, (chinese preserving melon), raw","https://fdc.nal.usda.gov/food-details/170069/nutrients"],
  "ကျွဲကောသီး": [38.0,"Pummelo, raw","https://fdc.nal.usda.gov/food-details/167754/nutrients"],
  "ကြက်သား": [119.0,"Chicken, broilers or fryers, meat only, raw","https://fdc.nal.usda.gov/food-details/171052/nutrients"],
  "ကြက်သားစဉ်း": [143.0,"Chicken, ground, raw","https://fdc.nal.usda.gov/food-details/171116/nutrients"],
  "ကြက်သွန်နီ": [40.0,"Onions, raw","https://fdc.nal.usda.gov/food-details/170000/nutrients"],
  "ကြက်သွန်နီဥသေး": [72.0,"Shallots, raw","https://fdc.nal.usda.gov/food-details/170499/nutrients"],
  "ကြက်သွန်ဖြူ": [149.0,"Garlic, raw","https://fdc.nal.usda.gov/food-details/169230/nutrients"],
  "ကြက်သွန်ဖြူဆီချက်": [884.0,"Oil, peanut, salad or cooking","https://fdc.nal.usda.gov/food-details/171410/nutrients","Oil proxy; garlic solids not included separately."],
  "ကြက်သွန်မြိတ်": [32.0,"Onions, spring or scallions (includes tops and bulb), raw","https://fdc.nal.usda.gov/food-details/170005/nutrients"],
  "ကြက်အသည်း": [119.0,"Chicken, liver, all classes, raw","https://fdc.nal.usda.gov/food-details/171060/nutrients"],
  "ကြက်ဥ": [143.0,"Egg, whole, raw, fresh","https://fdc.nal.usda.gov/food-details/171287/nutrients"],
  "ကြက်ဥခေါက်ဆွဲ": [384.0,"Noodles, egg, dry, enriched","https://fdc.nal.usda.gov/food-details/169731/nutrients"],
  "ကြာဆံ": [351.0,"Noodles, chinese, cellophane or long rice (mung beans), dehydrated","https://fdc.nal.usda.gov/food-details/174258/nutrients"],
  "ခရမ်းချဉ်သီး": [18.0,"Tomatoes, red, ripe, raw, year round average","https://fdc.nal.usda.gov/food-details/170457/nutrients"],
  "ခရမ်းသီး": [25.0,"Eggplant, raw","https://fdc.nal.usda.gov/food-details/169228/nutrients"],
  "ချဉ်ပေါင်ရွက်": [57,"AAD111 Roselle leaf, raw","https://inmu.mahidol.ac.th/aseanfoods/doc/OnlineASEAN_FCD_V1_2014.pdf#page=42"],
  "ဂဏန်း": [87.0,"Crustaceans, crab, blue, raw","https://fdc.nal.usda.gov/food-details/174204/nutrients"],
  "ဂေါ်ဖီထုပ်": [25.0,"Cabbage, raw","https://fdc.nal.usda.gov/food-details/169975/nutrients"],
  "ဂေါ်ရခါးသီး": [19.0,"Chayote, fruit, raw","https://fdc.nal.usda.gov/food-details/170402/nutrients"],
  "ဂျင်း": [80.0,"Ginger root, raw","https://fdc.nal.usda.gov/food-details/169231/nutrients"],
  "ဂျင်းချဉ်": [20.0,"Ginger root, pickled, canned, with artificial sweetener","https://fdc.nal.usda.gov/food-details/169765/nutrients","Pickled ginger proxy; sweetened products may differ."],
  "ငရုတ်ကောင်းမှုန့်": [251.0,"Spices, pepper, black","https://fdc.nal.usda.gov/food-details/170931/nutrients"],
  "ငရုတ်သီးစိမ်း": [40.0,"Peppers, hot chili, green, raw","https://fdc.nal.usda.gov/food-details/170497/nutrients"],
  "ငရုတ်သီးမှုန့်": [318.0,"Spices, pepper, red or cayenne","https://fdc.nal.usda.gov/food-details/170932/nutrients"],
  "ငါးခူ": [119.0,"Fish, catfish, channel, farmed, raw","https://fdc.nal.usda.gov/food-details/175165/nutrients"],
  "ငါးခြောက်": [249,"AAG92 Snakehead, striped, dried (proxy)","https://inmu.mahidol.ac.th/aseanfoods/doc/OnlineASEAN_FCD_V1_2014.pdf#page=54"],
  "ငါးပိ": [110,"Fish paste, ginamos (proxy)","https://i.fnri.dost.gov.ph/fct/library/report/4332"],
  "ငါးသလောက်": [243.8,"Hilsa, raw edible parts; 1020 kJ per 100 g converted to kcal","https://bdspecies.org/search/profile/profilesn.php?species=Tenualosa+ilisha"],
  "ငံပြာရည်": [35.0,"Sauce, fish, ready-to-serve","https://fdc.nal.usda.gov/food-details/174531/nutrients"],
  "ငွေနှင်းမှို": [33.0,"Mushrooms, oyster, raw","https://fdc.nal.usda.gov/food-details/168580/nutrients"],
  "ငှက်ပျောဖက်": [0,"Inedible wrapper, discarded",null],
  "စပါးလင်": [99.0,"Lemon grass (citronella), raw","https://fdc.nal.usda.gov/food-details/168573/nutrients"],
  "ဆန်": [365.0,"Rice, white, long-grain, regular, raw, enriched","https://fdc.nal.usda.gov/food-details/168877/nutrients"],
  "ဆန်ခေါက်ဆွဲ": [364.0,"Rice noodles, dry","https://fdc.nal.usda.gov/food-details/169742/nutrients"],
  "ဆန်မှုန့်": [366.0,"Rice flour, white, unenriched","https://fdc.nal.usda.gov/food-details/169714/nutrients"],
  "ဆား": [0.0,"Salt, table","https://fdc.nal.usda.gov/food-details/173468/nutrients"],
  "ဆိတ်သား": [109.0,"Game meat, goat, raw","https://fdc.nal.usda.gov/food-details/175303/nutrients"],
  "ဆီ": [884.0,"Oil, peanut, salad or cooking","https://fdc.nal.usda.gov/food-details/171410/nutrients"],
  "တီလားပီးယားငါး": [96.0,"Fish, tilapia, raw","https://fdc.nal.usda.gov/food-details/175176/nutrients"],
  "ထန်းလျက်": [383,"Palmyra palm jaggery, representative product label","https://www.rootzorganics.in/products/palm-jaggery-550g","Actual palm sugar moisture varies."],
  "ထမင်း": [130.0,"Rice, white, long-grain, regular, enriched, cooked","https://fdc.nal.usda.gov/food-details/168878/nutrients"],
  "နန်းကြီးခေါက်ဆွဲ": [108.0,"Rice noodles, cooked","https://fdc.nal.usda.gov/food-details/168914/nutrients"],
  "နနွင်းမှုန့်": [312.0,"Spices, turmeric, ground","https://fdc.nal.usda.gov/food-details/172231/nutrients"],
  "နာနတ်သီး": [50.0,"Pineapple, raw, all varieties","https://fdc.nal.usda.gov/food-details/169124/nutrients"],
  "နှမ်း": [573.0,"Seeds, sesame seeds, whole, dried","https://fdc.nal.usda.gov/food-details/170150/nutrients"],
  "ပန်းဂေါ်ဖီ": [25.0,"Cauliflower, raw","https://fdc.nal.usda.gov/food-details/169986/nutrients"],
  "ပိန်းဥ": [112.0,"Taro, raw","https://fdc.nal.usda.gov/food-details/169308/nutrients"],
  "ပုစွန်": [85.0,"Crustaceans, shrimp, raw","https://fdc.nal.usda.gov/food-details/175179/nutrients"],
  "ပုစွန်ခြောက်": [316,"AAG132 Shrimp, dried","https://inmu.mahidol.ac.th/aseanfoods/doc/OnlineASEAN_FCD_V1_2014.pdf#page=54"],
  "ပဲငံပြာရည်": [53.0,"Soy sauce made from soy and wheat (shoyu)","https://fdc.nal.usda.gov/food-details/174277/nutrients"],
  "ပဲစိမ်း": [81.0,"Peas, green, raw","https://fdc.nal.usda.gov/food-details/170419/nutrients"],
  "ပဲတီစိမ်း": [347.0,"Mung beans, mature seeds, raw","https://fdc.nal.usda.gov/food-details/174256/nutrients"],
  "ပဲတောင့်ရှည်": [47.0,"Yardlong bean, raw","https://fdc.nal.usda.gov/food-details/169222/nutrients"],
  "ပဲနီလေး": [352.0,"Lentils, raw","https://fdc.nal.usda.gov/food-details/172420/nutrients"],
  "ပဲပင်ပေါက်": [30.0,"Mung beans, mature seeds, sprouted, raw","https://fdc.nal.usda.gov/food-details/169957/nutrients"],
  "ပဲပုပ်တို့ဖူး": [144.0,"Tofu, raw, firm, prepared with calcium sulfate","https://fdc.nal.usda.gov/food-details/172475/nutrients"],
  "ပဲပြုတ်": [118.0,"Peas, split, mature seeds, cooked, boiled, without salt","https://fdc.nal.usda.gov/food-details/172429/nutrients"],
  "ပဲမှုန့်အကျက်": [387.0,"Chickpea flour (besan)","https://fdc.nal.usda.gov/food-details/174288/nutrients"],
  "ပဲအကြော်စုံ": [469.0,"Soybeans, mature seeds, roasted, no salt added","https://fdc.nal.usda.gov/food-details/174300/nutrients","Roasted soybeans proxy for fried bean mix; oil uptake varies."],
  "ပြည်ကြီးငါး": [92.0,"Mollusks, squid, mixed species, raw","https://fdc.nal.usda.gov/food-details/174223/nutrients"],
  "ပြောင်းဖူးစေ့": [86.0,"Corn, sweet, yellow, raw","https://fdc.nal.usda.gov/food-details/169998/nutrients"],
  "ဖရဲသီး": [30.0,"Watermelon, raw","https://fdc.nal.usda.gov/food-details/167765/nutrients"],
  "ဘူးသီး": [20,"AAD62 Bottle gourd, raw","https://inmu.mahidol.ac.th/aseanfoods/doc/OnlineASEAN_FCD_V1_2014.pdf#page=40"],
  "ဘဲသား": [135.0,"Duck, domesticated, meat only, raw","https://fdc.nal.usda.gov/food-details/172410/nutrients"],
  "ဘဲဥ": [185.0,"Egg, duck, whole, fresh, raw","https://fdc.nal.usda.gov/food-details/172189/nutrients"],
  "မဆလာမှုန့်": [325.0,"Spices, curry powder","https://fdc.nal.usda.gov/food-details/170924/nutrients","Curry powder proxy for spice blend."],
  "မန်ကျည်းသီးနှစ်": [239.0,"Tamarinds, raw","https://fdc.nal.usda.gov/food-details/167763/nutrients"],
  "မုန်ညင်းရွက်": [27.0,"Mustard greens, raw","https://fdc.nal.usda.gov/food-details/169256/nutrients"],
  "မုန်လာဥနီ": [41.0,"Carrots, raw","https://fdc.nal.usda.gov/food-details/170393/nutrients"],
  "မုန်လာဥဖြူ": [18.0,"Radishes, oriental, raw","https://fdc.nal.usda.gov/food-details/168451/nutrients"],
  "မျှင်ငါးပိ": [68,"Shrimp paste, bagoong hipon (proxy)","https://i.fnri.dost.gov.ph/fct/library/report/4343"],
  "မျှစ်ချဉ်": [19.0,"Bamboo shoots, canned, drained solids","https://fdc.nal.usda.gov/food-details/169212/nutrients","Drained canned bamboo shoots proxy."],
  "မျှစ်ပြုတ်": [12.0,"Bamboo shoots, cooked, boiled, drained, without salt","https://fdc.nal.usda.gov/food-details/169211/nutrients"],
  "မြင်းခွာရွက်": [34,"AAD67 Indian pennywort leaf, raw","https://inmu.mahidol.ac.th/aseanfoods/doc/OnlineASEAN_FCD_V1_2014.pdf#page=40"],
  "မြေပဲလှော်": [587.0,"Peanuts, all types, dry-roasted, without salt","https://fdc.nal.usda.gov/food-details/173806/nutrients"],
  "ရုံးပတီသီး": [33.0,"Okra, raw","https://fdc.nal.usda.gov/food-details/169260/nutrients"],
  "ရေ": [0.0,"Beverages, water, tap, drinking","https://fdc.nal.usda.gov/food-details/173647/nutrients"],
  "ရွှေဖရုံသီး": [26.0,"Pumpkin, raw","https://fdc.nal.usda.gov/food-details/168448/nutrients"],
  "ရှမ်းတို့ဖူး": [77.4,"Chickpea flour and water model","https://fdc.nal.usda.gov/food-details/174288/nutrients","Energy modeled as 20 g chickpea flour per 100 g of set tofu, remaining mass water; solids vary."],
  "လက်ဖက်ချဉ်": [69.0,"Grape leaves, canned","https://fdc.nal.usda.gov/food-details/169393/nutrients","Canned grape leaves proxy for plain preserved leaves; the recipe lists dressing oil separately."],
  "ဝက်နံရိုး": [277.0,"Pork, fresh, spareribs, separable lean and fat, raw","https://fdc.nal.usda.gov/food-details/167853/nutrients"],
  "ဝက်သား": [198.0,"Pork, fresh, loin, whole, separable lean and fat, raw","https://fdc.nal.usda.gov/food-details/167818/nutrients"],
  "ဝက်သားစဉ်း": [263.0,"Pork, fresh, ground, raw","https://fdc.nal.usda.gov/food-details/167902/nutrients"],
  "ဝက်သားသုံးထပ်သား": [518.0,"Pork, fresh, belly, raw","https://fdc.nal.usda.gov/food-details/167812/nutrients"],
  "ဝက်အသည်း": [134.0,"Pork, fresh, variety meats and by-products, liver, raw","https://fdc.nal.usda.gov/food-details/167862/nutrients"],
  "သကြား": [387.0,"Sugars, granulated","https://fdc.nal.usda.gov/food-details/169655/nutrients"],
  "သခွားသီး": [15.0,"Cucumber, with peel, raw","https://fdc.nal.usda.gov/food-details/168409/nutrients"],
  "သရက်သီးစိမ်း": [60.0,"Mangos, raw","https://fdc.nal.usda.gov/food-details/169910/nutrients","Mango proxy; ripeness varies."],
  "သရက်သီးမှည့်": [60.0,"Mangos, raw","https://fdc.nal.usda.gov/food-details/169910/nutrients"],
  "သံပရာသီး": [25.0,"Lime juice, raw","https://fdc.nal.usda.gov/food-details/168156/nutrients"],
  "အမဲခြေသလုံးသား": [128.0,"Beef, shank crosscuts, separable lean only, trimmed to 1/4\" fat, choice, raw","https://fdc.nal.usda.gov/food-details/169441/nutrients"],
  "အမဲသား": [121.0,"Beef, round, top round steak, boneless, separable lean only, trimmed to 0\" fat, all grades, raw","https://fdc.nal.usda.gov/food-details/171757/nutrients"],
  "အရိုးမပါ ငါးအသား": [96.0,"Fish, tilapia, raw","https://fdc.nal.usda.gov/food-details/175176/nutrients","Tilapia proxy for unspecified boneless fish."],
  "အာလူး": [77.0,"Potatoes, flesh and skin, raw","https://fdc.nal.usda.gov/food-details/170026/nutrients"],
  "အုန်းနို့": [230.0,"Nuts, coconut milk, raw (liquid expressed from grated meat and water)","https://fdc.nal.usda.gov/food-details/170172/nutrients"]
}
$sources$::jsonb,
    'recipes', $recipes$
{
  "banana-leaf-chicken": [[["ကြက်သား",300,"ဂရမ်",null,"main"],300],[["ငှက်ပျောဖက်",2,"ဖက်",null,"main"],0,"Wrapper discarded."],[["စပါးလင်",1,"ချောင်း",null,"required"],10],[["ဂျင်း",20,"ဂရမ်",null,"required"],20],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",500,"မီလီလီတာ",null,"required"],500]],
  "beansprout-scallion-stir-fry": [[["ပဲပင်ပေါက်",260,"ဂရမ်",null,"main"],260],[["ကြက်သွန်မြိတ်",35,"ဂရမ်",null,"main"],35],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6]],
  "beef-ginger-stir-fry": [[["အမဲသား",250,"ဂရမ်",null,"main"],250],[["ဂျင်း",35,"ဂရမ်",null,"main"],35],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ရေ",30,"မီလီလီတာ",null,"required"],30]],
  "beef-okra-curry": [[["အမဲသား",280,"ဂရမ်",null,"main"],280],[["ရုံးပတီသီး",180,"ဂရမ်",null,"main"],180],[["ခရမ်းချဉ်သီး",1,"လုံး",null,"required"],123],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",350,"မီလီလီတာ",null,"required"],350]],
  "beef-shank-tamarind": [[["အမဲခြေသလုံးသား",350,"ဂရမ်",null,"main"],350],[["မန်ကျည်းသီးနှစ်",25,"ဂရမ်",null,"main"],25],[["ဂျင်း",20,"ဂရမ်",null,"required"],20],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.75,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.5],[["ရေ",550,"မီလီလီတာ",null,"required"],550]],
  "beef-sibyan": [[["အမဲသား",350,"ဂရမ်",null,"main"],350],[["ကြက်သွန်နီ",2,"လုံး",null,"required"],220],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ငရုတ်သီးမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.9],[["ဆီ",2,"စားပွဲတင်ဇွန်း",null,"required"],27.2],[["ဆား",0.75,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.5],[["ရေ",450,"မီလီလီတာ",null,"required"],450]],
  "boiled-chickpea-salad": [[["ကုလားပဲပြုတ်",230,"ဂရမ်",null,"main"],230],[["ကြက်သွန်နီဥသေး",2,"လုံး",null,"required"],50],[["သံပရာသီး",1,"လုံး",null,"required"],30],[["နှမ်း",1,"စားပွဲတင်ဇွန်း",null,"required"],9],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "boiled-egg-tomato-curry": [[["ကြက်ဥ",null,null,"၄ လုံး","main"],200.0],[["ခရမ်းချဉ်သီး",null,null,"အလတ် ၂ လုံး","required"],246.0],[["ကြက်သွန်နီ",null,null,"၁ လုံး","required"],110.0],[["ဆီ",null,null,"စားပွဲတင်ဇွန်း ၁ ဇွန်း","required"],13.6],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ½ ဇွန်း","required"],3.0],[["ရေ",null,null,"ဟင်းအနှစ်အတွက် ခွက် ½ ခွက်နှင့် ကြက်ဥပြုတ်ရန် လိုသလောက်","required"],120.0,"Only the measured sauce water is recorded; egg boiling water is discarded."]],
  "boiled-eggs-with-roasted-chickpea": [[["ကြက်ဥ",3,"လုံး",null,"main"],150],[["ပဲမှုန့်အကျက်",1,"စားပွဲတင်ဇွန်း",null,"required"],7.5],[["ကြက်သွန်နီဥသေး",2,"လုံး",null,"required"],50],[["သံပရာသီး",0.5,"လုံး",null,"required"],15.0],[["ကြက်သွန်ဖြူဆီချက်",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ရေ",600,"မီလီလီတာ",null,"required"],600]],
  "bottle-gourd-clear-soup": [[["ဘူးသီး",300,"ဂရမ်",null,"main"],300],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ဂျင်း",10,"ဂရမ်",null,"required"],10],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",650,"မီလီလီတာ",null,"required"],650]],
  "bottle-gourd-dried-shrimp": [[["ဘူးသီး",300,"ဂရမ်",null,"main"],300],[["ပုစွန်ခြောက်",25,"ဂရမ်",null,"main"],25],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ရေ",120,"မီလီလီတာ",null,"required"],120]],
  "cabbage-turmeric-stir-fry": [[["ဂေါ်ဖီထုပ်",300,"ဂရမ်",null,"main"],300],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0]],
  "catfish-sibyan": [[["ငါးခူ",350,"ဂရမ်",null,"main"],245.0,"Bone-in cuts assumed 70% edible flesh."],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ငရုတ်သီးမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.9],[["ဆီ",2,"စားပွဲတင်ဇွန်း",null,"required"],27.2],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",180,"မီလီလီတာ",null,"required"],180]],
  "cauliflower-ginger-soup": [[["ပန်းဂေါ်ဖီ",280,"ဂရမ်",null,"main"],280],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်နီ",0.5,"လုံး",null,"required"],55.0],[["ငရုတ်ကောင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.575],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",650,"မီလီလီတာ",null,"required"],650]],
  "cauliflower-pea-curry": [[["ပန်းဂေါ်ဖီ",280,"ဂရမ်",null,"main"],280],[["ပဲစိမ်း",100,"ဂရမ်",null,"main"],100],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ခရမ်းချဉ်သီး",1,"လုံး",null,"required"],123],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",170,"မီလီလီတာ",null,"required"],170]],
  "chayote-peanut-stir-fry": [[["ဂေါ်ရခါးသီး",320,"ဂရမ်",null,"main"],320],[["မြေပဲလှော်",30,"ဂရမ်",null,"main"],30],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",50,"မီလီလီတာ",null,"required"],50]],
  "chicken-liver-onion": [[["ကြက်အသည်း",250,"ဂရမ်",null,"main"],250],[["ကြက်သွန်နီ",2,"လုံး",null,"main"],220],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",80,"မီလီလီတာ",null,"required"],80]],
  "chicken-mushroom-steamed-rice": [[["ဆန်",200,"ဂရမ်",null,"main"],200],[["ကြက်သား",240,"ဂရမ်",null,"main"],240],[["ငွေနှင်းမှို",150,"ဂရမ်",null,"main"],150],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ရေ",340,"မီလီလီတာ",null,"required"],340]],
  "chicken-potato-curry": [[["ကြက်သား",300,"ဂရမ်",null,"main"],300],[["အာလူး",250,"ဂရမ်",null,"main"],250],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",2,"စားပွဲတင်ဇွန်း",null,"required"],27.2],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",250,"မီလီလီတာ",null,"required"],250]],
  "chicken-pumpkin-curry": [[["ကြက်သား",280,"ဂရမ်",null,"main"],280],[["ရွှေဖရုံသီး",300,"ဂရမ်",null,"main"],300],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",200,"မီလီလီတာ",null,"required"],200]],
  "chicken-roselle-curry": [[["ကြက်သား",280,"ဂရမ်",null,"main"],280],[["ချဉ်ပေါင်ရွက်",180,"ဂရမ်",null,"main"],180],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",220,"မီလီလီတာ",null,"required"],220]],
  "citrus-pomelo-salad": [[["ကျွဲကောသီး",260,"ဂရမ်",null,"main"],260],[["မြေပဲလှော်",25,"ဂရမ်",null,"required"],25],[["ပုစွန်ခြောက်",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်နီဥသေး",1,"လုံး",null,"required"],25],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "coconut-rice": [[["ဆန်",200,"ဂရမ်",null,"main"],200],[["အုန်းနို့",180,"မီလီလီတာ",null,"main"],180],[["ကြက်သွန်နီ",0.5,"လုံး",null,"required"],55.0],[["ဆီ",1,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.533],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",170,"မီလီလီတာ",null,"required"],170]],
  "corn-egg-soup": [[["ပြောင်းဖူးစေ့",160,"ဂရမ်",null,"main"],160],[["ကြက်ဥ",2,"လုံး",null,"main"],100],[["ကြက်သွန်မြိတ်",20,"ဂရမ်",null,"required"],20],[["ငရုတ်ကောင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.575],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",650,"မီလီလီတာ",null,"required"],650]],
  "crab-turmeric-curry": [[["ဂဏန်း",500,"ဂရမ်",null,"main"],125.0,"Shell-on crab assumed 25% edible meat."],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ခရမ်းချဉ်သီး",2,"လုံး",null,"required"],246],[["နနွင်းမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",180,"မီလီလီတာ",null,"required"],180]],
  "crispy-egg-tamarind": [[["ကြက်ဥ",4,"လုံး",null,"main"],200],[["မန်ကျည်းသီးနှစ်",18,"ဂရမ်",null,"main"],18],[["ထန်းလျက်",12,"ဂရမ်",null,"required"],12],[["ကြက်သွန်နီဥသေး",2,"လုံး",null,"required"],50],[["ဆီ",2,"စားပွဲတင်ဇွန်း",null,"required"],27.2],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ရေ",750,"မီလီလီတာ",null,"required"],750]],
  "cucumber-chickpea-salad": [[["သခွားသီး",null,null,"အလတ် ၁ လုံး","main"],200.0],[["ပဲမှုန့်အကျက်",null,null,"စားပွဲတင်ဇွန်း ၁ ဇွန်း","required"],7.5],[["သံပရာသီး",null,null,"တစ်ခြမ်း","required"],15.0],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း","required"],1.5]],
  "daikon-pepper-soup": [[["မုန်လာဥဖြူ",320,"ဂရမ်",null,"main"],320],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ငရုတ်ကောင်းမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.15],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",700,"မီလီလီတာ",null,"required"],700]],
  "dried-fish-tomato-relish": [[["ငါးခြောက်",70,"ဂရမ်",null,"main"],70],[["ခရမ်းချဉ်သီး",240,"ဂရမ်",null,"main"],240],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ရေ",90,"မီလီလီတာ",null,"required"],90]],
  "dried-shrimp-balayaung": [[["ပုစွန်ခြောက်",60,"ဂရမ်",null,"main"],60],[["ကြက်သွန်နီဥသေး",5,"လုံး",null,"required"],125],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ငရုတ်သီးမှုန့်",0.75,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.35],[["ဆီ",2,"စားပွဲတင်ဇွန်း",null,"required"],27.2],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "duck-egg-coconut-curry": [[["ဘဲဥ",3,"လုံး",null,"main"],210],[["အုန်းနို့",180,"မီလီလီတာ",null,"main"],180],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",700,"မီလီလီတာ",null,"required"],700]],
  "duck-pineapple-curry": [[["ဘဲသား",350,"ဂရမ်",null,"main"],350],[["နာနတ်သီး",180,"ဂရမ်",null,"main"],180],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ငရုတ်သီးမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.9],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",280,"မီလီလီတာ",null,"required"],280]],
  "duck-spiced-curry": [[["ဘဲသား",400,"ဂရမ်",null,"main"],400],[["ကြက်သွန်နီ",2,"လုံး",null,"required"],220],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ဂျင်း",20,"ဂရမ်",null,"required"],20],[["မဆလာမှုန့်",1,"လက်ဖက်ရည်ဇွန်း",null,"required"],2],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.75,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.5],[["ရေ",350,"မီလီလီတာ",null,"required"],350]],
  "egg-and-green-bean-stir-fry": [[["ကြက်ဥ",3,"လုံး",null,"main"],150],[["ပဲတောင့်ရှည်",140,"ဂရမ်",null,"main"],140],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ရေ",30,"မီလီလီတာ",null,"required"],30]],
  "egg-scallion-pancake": [[["ကြက်ဥ",2,"လုံး",null,"main"],100],[["ကြက်သွန်မြိတ်",35,"ဂရမ်",null,"main"],35],[["ဆန်မှုန့်",55,"ဂရမ်",null,"required"],55],[["ရေ",100,"မီလီလီတာ",null,"required"],100],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "eggplant-tomato-braise": [[["ခရမ်းသီး",300,"ဂရမ်",null,"main"],300],[["ခရမ်းချဉ်သီး",200,"ဂရမ်",null,"main"],200],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",100,"မီလီလီတာ",null,"required"],100]],
  "fish-ball-curry": [[["အရိုးမပါ ငါးအသား",300,"ဂရမ်",null,"main"],300],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ခရမ်းချဉ်သီး",2,"လုံး",null,"required"],246],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",220,"မီလီလီတာ",null,"required"],220]],
  "garlic-fried-rice": [[["ထမင်း",null,null,"ခွက် ၂ ခွက်","main"],316.0],[["ကြက်သွန်ဖြူ",null,null,"၄ မြွှာ","main"],12.0],[["ဆီ",null,null,"စားပွဲတင်ဇွန်း ၁ ဇွန်း","required"],13.6],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း","required"],1.5]],
  "garlic-water-spinach-stir-fry": [[["ကန်စွန်းရွက်",null,null,"၁ စည်း (၂၀၀ ဂရမ်ခန့်)","main"],200.0],[["ကြက်သွန်ဖြူ",null,null,"၃ မြွှာ","required"],9.0],[["ဆီ",null,null,"စားပွဲတင်ဇွန်း ၁ ဇွန်း","required"],13.6],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း","required"],1.5]],
  "ginger-chicken-curry": [[["ကြက်သား",300,"ဂရမ်",null,"main"],300],[["ဂျင်း",35,"ဂရမ်",null,"main"],35],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",180,"မီလီလီတာ",null,"required"],180]],
  "ginger-thoke": [[["ဂျင်းချဉ်",70,"ဂရမ်",null,"main"],70],[["ပဲအကြော်စုံ",35,"ဂရမ်",null,"required"],35],[["ဂေါ်ဖီထုပ်",90,"ဂရမ်",null,"required"],90],[["သံပရာသီး",0.5,"လုံး",null,"required"],15.0],[["ဆီ",1,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.533],[["နှမ်း",1,"လက်ဖက်ရည်ဇွန်း",null,"required"],3]],
  "goat-masala-curry": [[["ဆိတ်သား",350,"ဂရမ်",null,"main"],350],[["မဆလာမှုန့်",1.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ကြက်သွန်နီ",2,"လုံး",null,"required"],220],[["ဂျင်း",20,"ဂရမ်",null,"required"],20],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ခရမ်းချဉ်သီး",1,"လုံး",null,"required"],123],[["ဆီ",2,"စားပွဲတင်ဇွန်း",null,"required"],27.2],[["ဆား",0.75,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.5],[["ရေ",450,"မီလီလီတာ",null,"required"],450]],
  "gourd-tamarind-soup": [[["ဘူးသီး",280,"ဂရမ်",null,"main"],280],[["မန်ကျည်းသီးနှစ်",18,"ဂရမ်",null,"main"],18],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ကြက်သွန်နီ",0.5,"လုံး",null,"required"],55.0],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",700,"မီလီလီတာ",null,"required"],700]],
  "green-mango-salad": [[["သရက်သီးစိမ်း",260,"ဂရမ်",null,"main"],260],[["ပုစွန်ခြောက်",20,"ဂရမ်",null,"required"],20],[["ကြက်သွန်နီဥသေး",2,"လုံး",null,"required"],50],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["မြေပဲလှော်",25,"ဂရမ်",null,"required"],25],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "grilled-eggplant-fish-paste-dip": [[["ခရမ်းသီး",280,"ဂရမ်",null,"main"],280],[["ငါးပိ",25,"ဂရမ်",null,"main"],25],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးစိမ်း",2,"တောင့်",null,"required"],10],[["သံပရာသီး",0.5,"လုံး",null,"required"],15.0],[["ရေ",50,"မီလီလီတာ",null,"required"],50]],
  "grilled-eggplant-salad": [[["ခရမ်းသီး",320,"ဂရမ်",null,"main"],320],[["ကြက်သွန်နီဥသေး",2,"လုံး",null,"required"],50],[["နှမ်း",1,"စားပွဲတင်ဇွန်း",null,"required"],9],[["သံပရာသီး",1,"လုံး",null,"required"],30],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "hilsa-braise": [[["ငါးသလောက်",350,"ဂရမ်",null,"main"],245.0,"Bone-in cuts assumed 70% edible flesh."],[["မန်ကျည်းသီးနှစ်",20,"ဂရမ်",null,"main"],20],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",300,"မီလီလီတာ",null,"required"],300]],
  "lahpet-thoke": [[["လက်ဖက်ချဉ်",60,"ဂရမ်",null,"main"],60],[["ပဲအကြော်စုံ",40,"ဂရမ်",null,"required"],40],[["ဂေါ်ဖီထုပ်",100,"ဂရမ်",null,"required"],100],[["ခရမ်းချဉ်သီး",1,"လုံး",null,"required"],123],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["သံပရာသီး",0.5,"လုံး",null,"required"],15.0],[["ဆီ",1,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.533]],
  "lemongrass-chicken": [[["ကြက်သား",300,"ဂရမ်",null,"main"],300],[["စပါးလင်",2,"ချောင်း",null,"main"],0,"Infusion or whole stalk discarded; small extraction ignored."],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",180,"မီလီလီတာ",null,"required"],180]],
  "lemongrass-fish-steam": [[["အရိုးမပါ ငါးအသား",320,"ဂရမ်",null,"main"],320],[["စပါးလင်",2,"ချောင်း",null,"main"],0,"Infusion or whole stalk discarded; small extraction ignored."],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["သံပရာသီး",0.5,"လုံး",null,"required"],15.0],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",500,"မီလီလီတာ",null,"required"],500]],
  "lime-ade": [[["သံပရာသီး",null,null,"ညှစ်ရည် ၄၅ မီလီလီတာ (စားပွဲတင်ဇွန်း ၃ ဇွန်း)","main"],46.35],[["သကြား",null,null,"စားပွဲတင်ဇွန်း ၂ ဇွန်း","required"],25.2],[["ရေ",null,null,"သောက်ရေအေး ၃၅၀ မီလီလီတာ","required"],350.0]],
  "long-bean-sesame": [[["ပဲတောင့်ရှည်",260,"ဂရမ်",null,"main"],260],[["နှမ်း",1,"စားပွဲတင်ဇွန်း",null,"main"],9],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",40,"မီလီလီတာ",null,"required"],40]],
  "meeshay": [[["ဆန်ခေါက်ဆွဲ",180,"ဂရမ်",null,"main"],180,"Weight assumed dry, before cooking."],[["ဝက်သားစဉ်း",230,"ဂရမ်",null,"main"],230],[["ပဲပင်ပေါက်",80,"ဂရမ်",null,"required"],80],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆန်မှုန့်",18,"ဂရမ်",null,"required"],18],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ရေ",240,"မီလီလီတာ",null,"required"],240]],
  "minced-pork-eggplant": [[["ဝက်သားစဉ်း",220,"ဂရမ်",null,"main"],220],[["ခရမ်းသီး",250,"ဂရမ်",null,"main"],250],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",160,"မီလီလီတာ",null,"required"],160]],
  "minced-pork-mustard-greens": [[["ဝက်သားစဉ်း",200,"ဂရမ်",null,"main"],200],[["မုန်ညင်းရွက်",180,"ဂရမ်",null,"main"],180],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ရေ",45,"မီလီလီတာ",null,"required"],45]],
  "mohinga": [[["ဆန်ခေါက်ဆွဲ",180,"ဂရမ်",null,"main"],180,"Weight assumed dry, before cooking."],[["ငါးခူ",280,"ဂရမ်",null,"main"],168.0,"Whole/bone-in fish assumed 60% edible flesh after deboning."],[["စပါးလင်",2,"ချောင်း",null,"required"],0,"Infusion or whole stalk discarded; small extraction ignored."],[["ဂျင်း",20,"ဂရမ်",null,"required"],20],[["ကြက်သွန်နီ",2,"လုံး",null,"required"],220],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ပဲမှုန့်အကျက်",2,"စားပွဲတင်ဇွန်း",null,"required"],15.0],[["ဆန်မှုန့်",1,"စားပွဲတင်ဇွန်း",null,"required"],10],[["ငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],18],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ရေ",1000,"မီလီလီတာ",null,"required"],1000]],
  "mung-bean-soup": [[["ပဲတီစိမ်း",120,"ဂရမ်",null,"main"],120],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဆီ",1,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.533],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",750,"မီလီလီတာ",null,"required"],750]],
  "mushroom-chili-stir-fry": [[["ငွေနှင်းမှို",280,"ဂရမ်",null,"main"],280],[["ငရုတ်သီးစိမ်း",2,"တောင့်",null,"required"],10],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6]],
  "mushroom-tofu-soup": [[["ငွေနှင်းမှို",200,"ဂရမ်",null,"main"],200],[["ပဲပုပ်တို့ဖူး",180,"ဂရမ်",null,"main"],180],[["ဂျင်း",10,"ဂရမ်",null,"required"],10],[["ကြက်သွန်မြိတ်",25,"ဂရမ်",null,"required"],25],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ရေ",650,"မီလီလီတာ",null,"required"],650]],
  "nan-gyi-thoke": [[["နန်းကြီးခေါက်ဆွဲ",200,"ဂရမ်",null,"main"],200,"Fresh thick noodles modeled using cooked rice-noodle energy density."],[["ကြက်သား",250,"ဂရမ်",null,"main"],250],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ပဲမှုန့်အကျက်",2,"စားပွဲတင်ဇွန်း",null,"required"],15.0],[["သံပရာသီး",1,"လုံး",null,"required"],30],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",220,"မီလီလီတာ",null,"required"],220]],
  "ngapi-ye": [[["ငါးပိ",35,"ဂရမ်",null,"main"],35],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးစိမ်း",2,"တောင့်",null,"required"],10],[["သခွားသီး",1,"လုံး",null,"required"],200],[["ပဲတောင့်ရှည်",120,"ဂရမ်",null,"required"],120],[["ရေ",230,"မီလီလီတာ",null,"required"],230]],
  "ohn-no-khao-swe": [[["ကြက်ဥခေါက်ဆွဲ",180,"ဂရမ်",null,"main"],180,"Weight assumed dry, before cooking."],[["ကြက်သား",280,"ဂရမ်",null,"main"],280],[["အုန်းနို့",250,"မီလီလီတာ",null,"main"],250],[["ကြက်သွန်နီ",2,"လုံး",null,"required"],220],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲမှုန့်အကျက်",1,"စားပွဲတင်ဇွန်း",null,"required"],7.5],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.75,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.5],[["ရေ",800,"မီလီလီတာ",null,"required"],800]],
  "okra-garlic-pan-fry": [[["ရုံးပတီသီး",260,"ဂရမ်",null,"main"],260],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0]],
  "onion-egg-omelette": [[["ကြက်ဥ",3,"လုံး",null,"main"],150],[["ကြက်သွန်နီ",1,"လုံး",null,"main"],110],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "pea-rice": [[["ဆန်",200,"ဂရမ်",null,"main"],200],[["ပဲပြုတ်",130,"ဂရမ်",null,"main"],130],[["ကြက်သွန်နီ",0.5,"လုံး",null,"required"],55.0],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",330,"မီလီလီတာ",null,"required"],330]],
  "peanut-tamarind-dip": [[["မြေပဲလှော်",60,"ဂရမ်",null,"main"],60],[["မန်ကျည်းသီးနှစ်",20,"ဂရမ်",null,"main"],20],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ထန်းလျက်",10,"ဂရမ်",null,"required"],10],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ရေ",130,"မီလီလီတာ",null,"required"],130]],
  "pennywort-salad": [[["မြင်းခွာရွက်",140,"ဂရမ်",null,"main"],140],[["ကြက်သွန်နီဥသေး",2,"လုံး",null,"required"],50],[["သံပရာသီး",1,"လုံး",null,"required"],30],[["မြေပဲလှော်",25,"ဂရမ်",null,"required"],25],[["ပဲမှုန့်အကျက်",1,"စားပွဲတင်ဇွန်း",null,"required"],7.5],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "pineapple-juice": [[["နာနတ်သီး",null,null,"အခွံမပါ ၃၅၀ ဂရမ်","main"],350.0,"Unstrained recipe default; optional straining can reduce energy."],[["ရေ",null,null,"သောက်ရေအေး ၁၅၀ မီလီလီတာ","required"],150.0]],
  "pork-bamboo-shoot-curry": [[["ဝက်သား",280,"ဂရမ်",null,"main"],280],[["မျှစ်ချဉ်",180,"ဂရမ်",null,"main"],180],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.9],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",240,"မီလီလီတာ",null,"required"],240]],
  "pork-liver-ginger": [[["ဝက်အသည်း",250,"ဂရမ်",null,"main"],250],[["ဂျင်း",25,"ဂရမ်",null,"main"],25],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ရေ",60,"မီလီလီတာ",null,"required"],60]],
  "pork-palm-sugar-braise": [[["ဝက်သားသုံးထပ်သား",350,"ဂရမ်",null,"main"],350],[["ထန်းလျက်",20,"ဂရမ်",null,"required"],20],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"လက်ဖက်ရည်ဇွန်း",null,"required"],4.533],[["ရေ",300,"မီလီလီတာ",null,"required"],300]],
  "pork-rib-daikon-stew": [[["ဝက်နံရိုး",400,"ဂရမ်",null,"main"],260.0,"Bone-in weight assumed 65% edible meat and fat."],[["မုန်လာဥဖြူ",300,"ဂရမ်",null,"main"],300],[["ဂျင်း",20,"ဂရမ်",null,"required"],20],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ရေ",500,"မီလီလီတာ",null,"required"],500]],
  "pork-soy-tofu-curry": [[["ဝက်သား",250,"ဂရမ်",null,"main"],250],[["ပဲပုပ်တို့ဖူး",200,"ဂရမ်",null,"main"],200],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ရေ",220,"မီလီလီတာ",null,"required"],220]],
  "pork-tamarind-curry": [[["ဝက်သား",320,"ဂရမ်",null,"main"],320],[["မန်ကျည်းသီးနှစ်",20,"ဂရမ်",null,"main"],20],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.9],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",320,"မီလီလီတာ",null,"required"],320]],
  "potato-curry": [[["အာလူး",null,null,"အလတ် ၃ လုံး","main"],519.0],[["ကြက်သွန်နီ",null,null,"၁ လုံး","required"],110.0],[["ကြက်သွန်ဖြူ",null,null,"၂ မြွှာ","required"],6.0],[["ဆီ",null,null,"စားပွဲတင်ဇွန်း ၂ ဇွန်း","required"],27.2],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ½ ဇွန်း","required"],3.0],[["ရေ",null,null,"ခွက် ၁ ခွက်","required"],240.0]],
  "potato-rice-salad": [[["ထမင်း",2,"ခွက်",null,"main"],316],[["အာလူး",180,"ဂရမ်",null,"required"],180],[["ဂေါ်ဖီထုပ်",90,"ဂရမ်",null,"required"],90],[["မန်ကျည်းသီးနှစ်",18,"ဂရမ်",null,"required"],18],[["ပဲမှုန့်အကျက်",1.5,"စားပွဲတင်ဇွန်း",null,"required"],11.25],[["ကြက်သွန်ဖြူဆီချက်",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",550,"မီလီလီတာ",null,"required"],550]],
  "prawn-roselle-curry": [[["ပုစွန်",260,"ဂရမ်",null,"main"],260],[["ချဉ်ပေါင်ရွက်",180,"ဂရမ်",null,"main"],180],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",120,"မီလီလီတာ",null,"required"],120]],
  "prawn-sibyan": [[["ပုစွန်",300,"ဂရမ်",null,"main"],300],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ခရမ်းချဉ်သီး",1,"လုံး",null,"required"],123],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",90,"မီလီလီတာ",null,"required"],90]],
  "prawn-tamarind": [[["ပုစွန်",280,"ဂရမ်",null,"main"],280],[["မန်ကျည်းသီးနှစ်",20,"ဂရမ်",null,"main"],20],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ထန်းလျက်",6,"ဂရမ်",null,"required"],6],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ရေ",150,"မီလီလီတာ",null,"required"],150]],
  "pumpkin-garlic-soup": [[["ရွှေဖရုံသီး",null,null,"၃၀၀ ဂရမ်","main"],300.0],[["ကြက်သွန်ဖြူ",null,null,"၂ မြွှာ","required"],6.0],[["ရေ",null,null,"ခွက် ၃ ခွက်","required"],720.0],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ½ ဇွန်း","required"],3.0]],
  "pumpkin-turmeric-braise": [[["ရွှေဖရုံသီး",350,"ဂရမ်",null,"main"],350],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",170,"မီလီလီတာ",null,"required"],170]],
  "rakhine-mont-di": [[["ဆန်ခေါက်ဆွဲ",170,"ဂရမ်",null,"main"],170,"Weight assumed dry, before cooking."],[["အရိုးမပါ ငါးအသား",280,"ဂရမ်",null,"main"],280],[["စပါးလင်",2,"ချောင်း",null,"required"],0,"Infusion or whole stalk discarded; small extraction ignored."],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ငရုတ်ကောင်းမှုန့်",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.15],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",850,"မီလီလီတာ",null,"required"],850]],
  "red-lentil-garlic-dal": [[["ပဲနီလေး",150,"ဂရမ်",null,"main"],150],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",650,"မီလီလီတာ",null,"required"],650]],
  "rice-noodle-chicken-broth": [[["ကြက်သား",250,"ဂရမ်",null,"main"],250],[["ဆန်ခေါက်ဆွဲ",160,"ဂရမ်",null,"main"],160,"Weight assumed dry, before cooking."],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ကြက်သွန်မြိတ်",25,"ဂရမ်",null,"required"],25],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",950,"မီလီလီတာ",null,"required"],950]],
  "ripe-mango-juice": [[["သရက်သီးမှည့်",null,null,"အခွံနဲ့ အစေ့မပါ ၂၅၀ ဂရမ်","main"],250.0],[["ရေ",null,null,"သောက်ရေအေး ၂၀၀ မီလီလီတာ","required"],200.0]],
  "roselle-bamboo-stir-fry": [[["ချဉ်ပေါင်ရွက်",200,"ဂရမ်",null,"main"],200],[["မျှစ်ပြုတ်",150,"ဂရမ်",null,"main"],150],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",70,"မီလီလီတာ",null,"required"],70]],
  "roselle-fish-soup": [[["ချဉ်ပေါင်ရွက်",150,"ဂရမ်",null,"main"],150],[["အရိုးမပါ ငါးအသား",250,"ဂရမ်",null,"main"],250],[["စပါးလင်",1,"ချောင်း",null,"required"],0,"Infusion or whole stalk discarded; small extraction ignored."],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",700,"မီလီလီတာ",null,"required"],700]],
  "shan-potato-rice": [[["ထမင်း",2,"ခွက်",null,"main"],316],[["အာလူး",220,"ဂရမ်",null,"main"],220],[["ခရမ်းချဉ်သီး",2,"လုံး",null,"required"],246],[["ကြက်သွန်ဖြူဆီချက်",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",500,"မီလီလီတာ",null,"required"],500]],
  "shan-tofu-salad": [[["ရှမ်းတို့ဖူး",280,"ဂရမ်",null,"main"],280],[["မန်ကျည်းသီးနှစ်",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်နီဥသေး",2,"လုံး",null,"required"],50],[["ကြက်သွန်ဖြူဆီချက်",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["နှမ်း",1,"စားပွဲတင်ဇွန်း",null,"required"],9],[["ငရုတ်သီးစိမ်း",1,"တောင့်",null,"required"],5],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5],[["ရေ",50,"မီလီလီတာ",null,"required"],50]],
  "shan-tomato-dip": [[["ခရမ်းချဉ်သီး",300,"ဂရမ်",null,"main"],300],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ငရုတ်သီးစိမ်း",3,"တောင့်",null,"required"],15],[["သံပရာသီး",0.5,"လုံး",null,"required"],15.0],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0]],
  "shan-tomato-noodles": [[["ဆန်ခေါက်ဆွဲ",180,"ဂရမ်",null,"main"],180,"Weight assumed dry, before cooking."],[["ကြက်သားစဉ်း",240,"ဂရမ်",null,"main"],240],[["ခရမ်းချဉ်သီး",300,"ဂရမ်",null,"main"],300],[["ကြက်သွန်ဖြူ",4,"မြွှာ",null,"required"],12],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ကြက်သွန်ဖြူဆီချက်",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ကြက်သွန်မြိတ်",20,"ဂရမ်",null,"required"],20],[["ရေ",150,"မီလီလီတာ",null,"required"],150]],
  "soy-tofu-onion-stir-fry": [[["ပဲပုပ်တို့ဖူး",280,"ဂရမ်",null,"main"],280],[["ကြက်သွန်နီ",1,"လုံး",null,"main"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ရေ",40,"မီလီလီတာ",null,"required"],40]],
  "squid-ginger-stir-fry": [[["ပြည်ကြီးငါး",280,"ဂရမ်",null,"main"],280],[["ဂျင်း",25,"ဂရမ်",null,"main"],25],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ပဲငံပြာရည်",1,"စားပွဲတင်ဇွန်း",null,"required"],16],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6]],
  "steamed-egg-custard": [[["ကြက်ဥ",3,"လုံး",null,"main"],150],[["ရေ",800,"မီလီလီတာ",null,"required"],800],[["ကြက်သွန်မြိတ်",20,"ဂရမ်",null,"required"],20],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "stuffed-squid-tomato": [[["ပြည်ကြီးငါး",250,"ဂရမ်",null,"main"],250],[["ပုစွန်",160,"ဂရမ်",null,"main"],160],[["ခရမ်းချဉ်သီး",230,"ဂရမ်",null,"required"],230],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",130,"မီလီလီတာ",null,"required"],130]],
  "tamarind-prawn-ngapi-relish": [[["မျှင်ငါးပိ",30,"ဂရမ်",null,"main"],30],[["မန်ကျည်းသီးနှစ်",18,"ဂရမ်",null,"main"],18],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["ထန်းလျက်",8,"ဂရမ်",null,"required"],8],[["ငရုတ်သီးစိမ်း",2,"တောင့်",null,"required"],10],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ရေ",120,"မီလီလီတာ",null,"required"],120]],
  "taro-turmeric-curry": [[["ပိန်းဥ",320,"ဂရမ်",null,"main"],320],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",300,"မီလီလီတာ",null,"required"],300]],
  "tilapia-tomato-curry": [[["တီလားပီးယားငါး",320,"ဂရမ်",null,"main"],320],[["ခရမ်းချဉ်သီး",250,"ဂရမ်",null,"main"],250],[["ကြက်သွန်နီ",1,"လုံး",null,"required"],110],[["ကြက်သွန်ဖြူ",3,"မြွှာ",null,"required"],9],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1.5,"စားပွဲတင်ဇွန်း",null,"required"],20.4],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",100,"မီလီလီတာ",null,"required"],100]],
  "tomato-and-onion-salad": [[["ခရမ်းချဉ်သီး",null,null,"အလတ် ၂ လုံး","main"],246.0],[["ကြက်သွန်နီ",null,null,"အလတ် တစ်ခြမ်း","required"],55.0],[["သံပရာသီး",null,null,"တစ်ခြမ်း","required"],15.0],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း","required"],1.5]],
  "tomato-scrambled-eggs": [[["ကြက်ဥ",null,null,"၂ လုံး","main"],100.0],[["ခရမ်းချဉ်သီး",null,null,"အလတ် ၂ လုံး","main"],246.0],[["ဆီ",null,null,"စားပွဲတင်ဇွန်း ၁ ဇွန်း","required"],13.6],[["ဆား",null,null,"လက်ဖက်ရည်ဇွန်း ¼ ဇွန်း","required"],1.5]],
  "turmeric-onion-rice": [[["ထမင်း",2,"ခွက်",null,"main"],316],[["ကြက်သွန်နီဥသေး",3,"လုံး",null,"required"],75],[["နနွင်းမှုန့်",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],0.75],[["ဆီ",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.25,"လက်ဖက်ရည်ဇွန်း",null,"required"],1.5]],
  "vermicelli-salad": [[["ကြာဆံ",90,"ဂရမ်",null,"main"],90,"Weight assumed dry, before cooking."],[["ဂေါ်ဖီထုပ်",100,"ဂရမ်",null,"required"],100],[["မုန်လာဥနီ",70,"ဂရမ်",null,"required"],70],[["သံပရာသီး",1,"လုံး",null,"required"],30],[["ပဲမှုန့်အကျက်",1,"စားပွဲတင်ဇွန်း",null,"required"],7.5],[["ကြက်သွန်ဖြူဆီချက်",1,"စားပွဲတင်ဇွန်း",null,"required"],13.6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",600,"မီလီလီတာ",null,"required"],600]],
  "watermelon-juice": [[["ဖရဲသီး",null,null,"အခွံမပါ ၄၀၀ ဂရမ်","main"],400.0]],
  "winter-melon-chicken-soup": [[["ကျောက်ဖရုံသီး",300,"ဂရမ်",null,"main"],300],[["ကြက်သား",260,"ဂရမ်",null,"main"],260],[["ဂျင်း",15,"ဂရမ်",null,"required"],15],[["ကြက်သွန်ဖြူ",2,"မြွှာ",null,"required"],6],[["ဆား",0.5,"လက်ဖက်ရည်ဇွန်း",null,"required"],3.0],[["ရေ",750,"မီလီလီတာ",null,"required"],750]]
}
$recipes$::jsonb
  );
$function$;

-- PostgREST computed field. Do not reuse a stale estimate after an ingredient
-- or base serving count changes. Ignore optional ingredients by design.
create function public.kcal_per_serving(recipe public.recipes)
returns integer
language sql stable
set search_path = ''
as $function$
  with data as (
    select public.recipe_energy_catalog() as catalog
  ), entries as (
    select catalog->'sources' as sources, catalog->'recipes'->recipe.slug as items
    from data
  ), estimate as (
    select jsonb_agg(item->0 order by ordinal) as portions,
      sum((item->>1)::numeric * (sources->(item->0->>0)->>0)::numeric / 100) as kcal,
      count(*) = count(sources->(item->0->>0)) as complete
    from entries
    cross join lateral jsonb_array_elements(items) with ordinality as portions(item, ordinal)
  ), actual as (
    select jsonb_agg(
      jsonb_build_array(ingredient.name_mm, amount.quantity, amount.unit, amount.quantity_text, amount.role)
      order by amount.sort_order
    ) as portions
    from public.recipe_ingredients as amount
    join public.ingredients as ingredient on ingredient.id = amount.ingredient_id
    where amount.recipe_id = recipe.id and amount.role <> 'optional'
  )
  select round(estimate.kcal / nullif(recipe.servings, 0))::integer
  from estimate, actual
  where recipe.review_status = 'verified' and recipe.servings = 2
    and estimate.complete and estimate.portions = actual.portions;
$function$;
