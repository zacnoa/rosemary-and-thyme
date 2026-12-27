-- Maintenance only. Remove all user-contributed names, including languages without seeds.
BEGIN;
-- Wait for any scheduled refresh, then prevent concurrent recipe and catalog writes.
SELECT pg_advisory_xact_lock(72451, 1);
LOCK TABLE public.recipes, public.ingredients IN SHARE ROW EXCLUSIVE MODE;
DELETE FROM public.ingredients WHERE NOT is_seed;
SELECT public.refresh_recipe_ingredients();
COMMIT;
