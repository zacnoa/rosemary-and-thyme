-- Local development only. Both accounts use the password SeedRecipe!2026.
BEGIN;

INSERT INTO app_auth.users (id, password, username, username_normalized, email, email_verified)
VALUES
    ('10000000-0000-4000-8000-000000000001',
     '$argon2id$v=19$m=19456,t=2,p=1$dLHQkYCQhfuLe9/2X8yvtg$hFn9a1PqY8G5IgUoaDG9w57yqbNP7ktvkLH/MpJAotk',
     'Seed Ana', 'seed ana', 'seed-ana@example.com', true),
    ('10000000-0000-4000-8000-000000000002',
     '$argon2id$v=19$m=19456,t=2,p=1$xqnrF/uZS3aO/3GkqRTPCg$Qmbae0+H1sRB/RDMqKmMu995iHkuKG/6tSSlwRIG+ZE',
     'Seed Marko', 'seed marko', 'seed-marko@example.com', true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.recipes (
    id, user_id, user_name, title, description, difficulty, portions,
    cook_time, times_made, is_private, is_draft, content
)
VALUES
    ('20000000-0000-4000-8000-000000000001',
     '10000000-0000-4000-8000-000000000001', 'Seed Ana',
     'Tomato and basil pasta', 'A quick pasta with cherry tomatoes and fresh basil.',
     1, 2, '25m', 3, false, false,
     '{
        "imageIds": ["50000000-0000-4000-8000-000000000001", "50000000-0000-4000-8000-000000000002", "50000000-0000-4000-8000-000000000003", "50000000-0000-4000-8000-000000000004", "50000000-0000-4000-8000-000000000005"],
        "ingredients": {
            "30000000-0000-4000-8000-000000000001": {
                "id": "30000000-0000-4000-8000-000000000001", "name": "Pasta (g)", "amount": 200
            },
            "30000000-0000-4000-8000-000000000002": {
                "id": "30000000-0000-4000-8000-000000000002", "name": "Cherry tomatoes (g)", "amount": 250
            },
            "30000000-0000-4000-8000-000000000003": {
                "id": "30000000-0000-4000-8000-000000000003", "name": "Fresh basil leaves", "amount": 8
            }
        },
        "instructions": {
            "40000000-0000-4000-8000-000000000001": {
                "id": "40000000-0000-4000-8000-000000000001",
                "text": "Cook the pasta in salted water until al dente.", "images": ["50000000-0000-4000-8000-000000000004"]
            },
            "40000000-0000-4000-8000-000000000002": {
                "id": "40000000-0000-4000-8000-000000000002",
                "text": "Soften the tomatoes in olive oil, then toss with the pasta and basil.", "images": ["50000000-0000-4000-8000-000000000005"]
            }
        },
        "ingredientsOrder": [
            "30000000-0000-4000-8000-000000000001",
            "30000000-0000-4000-8000-000000000002",
            "30000000-0000-4000-8000-000000000003"
        ],
        "instructionsOrder": [
            "40000000-0000-4000-8000-000000000001",
            "40000000-0000-4000-8000-000000000002"
        ],
        "heroImagesOrder": ["50000000-0000-4000-8000-000000000001", "50000000-0000-4000-8000-000000000002", "50000000-0000-4000-8000-000000000003"]
     }'::jsonb),
    ('20000000-0000-4000-8000-000000000002',
     '10000000-0000-4000-8000-000000000002', 'Seed Marko',
     'Lemon and rosemary potatoes', 'Roasted potatoes with lemon zest and rosemary.',
     2, 4, '45m', 1, false, false,
     '{
        "imageIds": ["50000000-0000-4000-8000-000000000006", "50000000-0000-4000-8000-000000000007", "50000000-0000-4000-8000-000000000008", "50000000-0000-4000-8000-000000000009"],
        "ingredients": {},
        "instructions": {},
        "ingredientsOrder": [],
        "instructionsOrder": [],
        "heroImagesOrder": ["50000000-0000-4000-8000-000000000006", "50000000-0000-4000-8000-000000000007", "50000000-0000-4000-8000-000000000008", "50000000-0000-4000-8000-000000000009"]
     }'::jsonb),
    ('20000000-0000-4000-8000-000000000003',
     '10000000-0000-4000-8000-000000000001', 'Seed Ana',
     'Private tomato soup', 'A private recipe for testing owner access.',
     2, 4, '35m', 0, true, false, DEFAULT),
    ('20000000-0000-4000-8000-000000000004',
     '10000000-0000-4000-8000-000000000001', 'Seed Ana',
     'Tomato focaccia draft', 'An unfinished recipe for testing drafts.',
     2, 6, '1h', 0, false, true, DEFAULT)
ON CONFLICT (id) DO NOTHING;

-- Search for "tomato" to exercise multiple cursor pages.
WITH dishes (position, name, difficulty, portions, cook_time) AS (
    VALUES
        (1, 'pasta', 1, 2, '25m'),
        (2, 'soup', 1, 4, '35m'),
        (3, 'risotto', 3, 4, '45m'),
        (4, 'tart', 3, 6, '50m'),
        (5, 'salad', 1, 2, '15m'),
        (6, 'stew', 2, 4, '40m'),
        (7, 'flatbread', 2, 4, '30m'),
        (8, 'gnocchi', 2, 2, '25m'),
        (9, 'frittata', 2, 4, '30m'),
        (10, 'sandwich', 1, 2, '15m')
), variations (position, flavor) AS (
    VALUES
        (1, 'basil'),
        (2, 'oregano'),
        (3, 'roasted garlic'),
        (4, 'smoked paprika'),
        (5, 'lemon and thyme')
)
INSERT INTO public.recipes (
    id, user_id, user_name, title, description, difficulty, portions,
    cook_time, is_private, is_draft
)
SELECT
    ('20000000-0000-4000-8000-' ||
        lpad((100 + (dishes.position - 1) * 5 + variations.position)::text, 12, '0'))::uuid,
    '10000000-0000-4000-8000-000000000001'::uuid,
    'Seed Ana',
    format('Tomato %s with %s', dishes.name, variations.flavor),
    format('A simple tomato %s seasoned with %s.', dishes.name, variations.flavor),
    dishes.difficulty,
    dishes.portions,
    dishes.cook_time,
    false,
    false
FROM dishes
CROSS JOIN variations
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.recipe_likes (recipe_id, user_id)
VALUES ('20000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000002')
ON CONFLICT (recipe_id, user_id) DO NOTHING;

-- Together with the original liked recipe, the first 20 tomato results have one like.
INSERT INTO public.recipe_likes (recipe_id, user_id)
SELECT id, '10000000-0000-4000-8000-000000000002'::uuid
FROM public.recipes
WHERE id BETWEEN '20000000-0000-4000-8000-000000000101' AND '20000000-0000-4000-8000-000000000119'
ON CONFLICT (recipe_id, user_id) DO NOTHING;

COMMIT;

INSERT INTO public.parent_tags (name)
VALUES ('Cuisine'), ('Course')
ON CONFLICT DO NOTHING;

INSERT INTO public.tags (parent_tag_id, name)
SELECT parent.id, entry.name
FROM (VALUES
    ('Cuisine', 'American'), ('Cuisine', 'British'), ('Cuisine', 'Chinese'),
    ('Cuisine', 'Croatian'), ('Cuisine', 'French'), ('Cuisine', 'Greek'),
    ('Cuisine', 'Indian'), ('Cuisine', 'Italian'), ('Cuisine', 'Japanese'),
    ('Cuisine', 'Korean'), ('Cuisine', 'Lebanese'), ('Cuisine', 'Mediterranean'),
    ('Cuisine', 'Mexican'), ('Cuisine', 'Moroccan'), ('Cuisine', 'Spanish'),
    ('Cuisine', 'Thai'), ('Cuisine', 'Turkish'), ('Cuisine', 'Vietnamese'),
    ('Course', 'Main dish'), ('Course', 'Side dish'), ('Course', 'Starter'), ('Course', 'Dessert')
) AS entry(parent_name, name)
JOIN public.parent_tags AS parent ON parent.name = entry.parent_name
ON CONFLICT DO NOTHING;

INSERT INTO public.recipe_tags (recipe_id, tag_id)
SELECT assignment.recipe_id::uuid, tag.id
FROM (VALUES
    ('20000000-0000-4000-8000-000000000001', 'Cuisine', 'Italian'),
    ('20000000-0000-4000-8000-000000000001', 'Course', 'Main dish'),
    ('20000000-0000-4000-8000-000000000002', 'Cuisine', 'Mediterranean'),
    ('20000000-0000-4000-8000-000000000002', 'Course', 'Side dish')
) AS assignment(recipe_id, parent_name, tag_name)
JOIN public.parent_tags AS parent ON parent.name = assignment.parent_name
JOIN public.tags AS tag ON tag.parent_tag_id = parent.id AND tag.name = assignment.tag_name
ON CONFLICT DO NOTHING;

--Make seeded ingredients available before the first scheduled refresh.
REFRESH MATERIALIZED VIEW public.ingredient_suggestions;
