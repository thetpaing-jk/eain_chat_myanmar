-- Read/write checks using throwaway fixtures; rollback leaves the catalog unchanged.
begin;
insert into public.categories (id, name_mm, slug) values ('10000000-0000-4000-8000-000000000001', 'စမ်းသပ်', 'schema-test');
insert into public.ingredients (id, name_mm, category) values ('20000000-0000-4000-8000-000000000001', 'စမ်းသပ်ပစ္စည်း', 'test');
insert into public.ingredient_aliases (ingredient_id, alias) values ('20000000-0000-4000-8000-000000000001', '  TEST   Ingredient  ');
insert into public.recipes (id, slug, category_id, name_mm, review_status) values
('30000000-0000-4000-8000-000000000001', 'schema-test-verified', '10000000-0000-4000-8000-000000000001', 'စမ်းသပ်အတည်ပြု', 'verified'),
('30000000-0000-4000-8000-000000000002', 'schema-test-draft', '10000000-0000-4000-8000-000000000001', 'စမ်းသပ်မူကြမ်း', 'draft');
insert into public.recipe_ingredients (recipe_id, ingredient_id, role, quantity, unit, sort_order) values
('30000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000001', 'main', 1.5, 'g', 1),
('30000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000001', 'required', 2, 'g', 1);
insert into public.recipe_steps (recipe_id, step_number, instruction_mm) values
('30000000-0000-4000-8000-000000000001', 1, 'စမ်းသပ်အဆင့်'),
('30000000-0000-4000-8000-000000000002', 1, 'စမ်းသပ်အဆင့်');

do $$ begin
  if not exists (select 1 from public.ingredient_aliases where normalized_alias = 'test ingredient') then
    raise exception 'Alias normalization failed';
  end if;
  begin
    insert into public.recipe_steps (recipe_id, step_number, instruction_mm) values ('30000000-0000-4000-8000-000000000001', 1, 'duplicate');
    raise exception 'Duplicate step accepted';
  exception when unique_violation then null;
  end;
  begin
    insert into public.recipe_ingredients (recipe_id, ingredient_id, quantity, unit, sort_order)
      values ('30000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000001', -1, 'g', 2);
    raise exception 'Negative quantity accepted';
  exception when check_violation then null;
  end;
  begin
    delete from public.ingredients where id = '20000000-0000-4000-8000-000000000001';
    raise exception 'Referenced ingredient deleted';
  exception when foreign_key_violation then null;
  end;
end $$;

set local role anon;
do $$ begin
  if (select count(*) from public.recipes where slug like 'schema-test-%') <> 1 then raise exception 'Recipe RLS failed'; end if;
  if (select count(*) from public.recipe_ingredients where recipe_id in ('30000000-0000-4000-8000-000000000001','30000000-0000-4000-8000-000000000002')) <> 1 then raise exception 'Ingredient RLS failed'; end if;
  if (select count(*) from public.recipe_steps where recipe_id in ('30000000-0000-4000-8000-000000000001','30000000-0000-4000-8000-000000000002')) <> 1 then raise exception 'Step RLS failed'; end if;
  if has_table_privilege('public.recipes', 'INSERT') or has_table_privilege('public.recipes', 'UPDATE') or has_table_privilege('public.recipes', 'DELETE') then raise exception 'Anonymous write access granted'; end if;
end $$;
reset role;

set local role authenticated;
do $$ begin
  if (select count(*) from public.recipes where slug like 'schema-test-%') <> 1 then raise exception 'Authenticated RLS failed'; end if;
  if has_table_privilege('public.recipes', 'INSERT') then raise exception 'Authenticated write access granted'; end if;
end $$;
reset role;

set local role service_role;
do $$ begin
  if (select count(*) from public.recipes where slug like 'schema-test-%') <> 2 then raise exception 'Service role draft access failed'; end if;
end $$;
reset role;
rollback;
select 'Schema integration checks passed' as result;
