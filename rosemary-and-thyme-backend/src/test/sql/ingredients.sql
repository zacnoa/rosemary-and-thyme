-- Run after schema.sql, db/ingredients/catalog.sql and docker/seed.sql on an isolated PostgreSQL instance.
BEGIN;
DO $$
DECLARE
    recipe uuid := gen_random_uuid();
    initial_version bigint;
    vector tsvector;
BEGIN
    INSERT INTO public.recipes (id, language, title, user_id, user_name, is_private)
    SELECT recipe, 'hr', 'Ingredient test', id, 'test', true FROM app_auth.users LIMIT 1;
    UPDATE public.recipes
    SET content = jsonb_set(content, '{ingredients}', '{"a":{"name":"  Testrajčice "},"b":{"name":"testRajčice"}}')
    WHERE id = recipe RETURNING version, ts_ingredients INTO STRICT initial_version, vector;
    ASSERT vector = array_to_tsvector(ARRAY['testrajčice']);
    ASSERT NOT EXISTS (SELECT FROM public.ingredients WHERE name = 'testrajčice');

    INSERT INTO public.ingredients (language, name) VALUES ('en', 'testrajčice'), ('hr', 'testrajčica');
    PERFORM public.refresh_recipe_ingredients();
    SELECT ts_ingredients INTO vector FROM public.recipes WHERE id = recipe AND version = initial_version;
    ASSERT vector = array_to_tsvector(ARRAY['testrajčica','testrajčice']);
    ASSERT public.refresh_recipe_ingredients() = 0;
    UPDATE public.recipes SET is_private = false WHERE id = recipe;
    ASSERT NOT EXISTS (SELECT FROM public.ingredients WHERE language = 'hr' AND name = 'testrajčice');
    UPDATE public.recipes SET content = jsonb_set(content, '{ingredients}', '{"a":{"name":"xyz"}}') WHERE id = recipe;
    ASSERT NOT EXISTS (SELECT FROM public.ingredients WHERE language = 'hr' AND name = 'xyz');
    ASSERT (SELECT ts_ingredients FROM public.recipes WHERE id = recipe) = array_to_tsvector(ARRAY['xyz']);
    ASSERT public.valid_catalog_name('hr', 'češnjak');
    ASSERT public.valid_catalog_name('fr', 'huile d''olive');
    ASSERT public.valid_catalog_name('en', 'all-purpose flour');
    ASSERT public.valid_catalog_name('zh', '牛奶');
    ASSERT public.valid_catalog_name('hi', 'दूध');
    ASSERT public.valid_catalog_name('hr', 'a b c d');
    ASSERT public.valid_catalog_name('hr', repeat('a', 40));
    ASSERT NOT public.valid_catalog_name('hr', repeat('a', 41));
    ASSERT NOT public.valid_catalog_name('hr', 'a');
    ASSERT NOT public.valid_catalog_name('hr', 'a b c d e');
    ASSERT NOT public.valid_catalog_name('hr', 'čaša mlijeka');
    ASSERT NOT public.valid_catalog_name('en', 'cup of milk');
    ASSERT NOT public.valid_catalog_name('hr', '2 žlice šećera');
    ASSERT NOT public.valid_catalog_name('hr', 'https://example.com');
    ASSERT NOT public.valid_catalog_name('hr', 'a--b');

    -- Use a language outside the starter catalog to exercise both admission policies.
    UPDATE public.recipes SET language = 'aa' WHERE id = recipe;
    ASSERT EXISTS (SELECT FROM public.ingredients WHERE language = 'aa' AND name = 'xyz' AND NOT is_seed);
    INSERT INTO public.ingredients (language, name, is_seed) VALUES ('aa', 'rajčica', true);
    ASSERT NOT public.near_ingredient_seed('aa', 'xyz');
    ASSERT public.near_ingredient_seed('aa', 'crvena rajčica');
    UPDATE public.recipes
    SET content = jsonb_set(content, '{ingredients}', '{
        "a":{"name":"crvena rajčica"}, "b":{"name":"rajčice"},
        "c":{"name":"asdfghjkl"}, "d":{"name":"2 rajčica"}
    }') WHERE id = recipe;
    ASSERT EXISTS (SELECT FROM public.ingredients WHERE language = 'aa' AND name = 'crvena rajčica' AND NOT is_seed);
    ASSERT NOT EXISTS (SELECT FROM public.ingredients WHERE language = 'aa' AND name IN ('rajčice', 'asdfghjkl', '2 rajčica'));
    ASSERT (SELECT ts_ingredients FROM public.recipes WHERE id = recipe)
        @@ '''rajčica'' & ''rajčice'' & ''asdfghjkl'' & ''2 rajčica'''::tsquery;
    ASSERT NOT public.near_ingredient_seed('aa', 'crvena paprika');
    UPDATE public.recipes
    SET content = jsonb_set(content, '{ingredients}', '{"a":{"name":"crvena paprika"}}')
    WHERE id = recipe;
    ASSERT NOT EXISTS (SELECT FROM public.ingredients WHERE language = 'aa' AND name = 'crvena paprika');
    DELETE FROM public.recipes WHERE id = recipe;
    ASSERT EXISTS (SELECT FROM public.ingredients WHERE language = 'aa' AND name = 'crvena rajčica');
END;
$$;
ROLLBACK;
