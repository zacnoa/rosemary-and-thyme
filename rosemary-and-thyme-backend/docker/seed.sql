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
     }'::jsonb)
ON CONFLICT (id) DO NOTHING;

-- Keep the image fixtures above intact. The remaining fixtures cover several languages,
-- shared ingredients, multiple tag groups, and enough results for cursor pagination.
CREATE TEMP TABLE seed_recipe_details (
    fixture_id integer PRIMARY KEY,
    owner_slot integer NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    difficulty integer NOT NULL,
    portions integer NOT NULL,
    cook_time text NOT NULL,
    is_private boolean NOT NULL,
    is_draft boolean NOT NULL,
    cuisine text NOT NULL,
    course text NOT NULL,
    ingredients jsonb NOT NULL,
    instructions jsonb NOT NULL
) ON COMMIT DROP;

INSERT INTO seed_recipe_details VALUES
    (3, 1, 'Juha od bundeve i đumbira', 'Kremasta juha od pečene bundeve s đumbirom.',
     2, 4, '35m', true, false, 'Croatian', 'Starter',
     '[["Bundeva (g)", 700], ["Luk", 1], ["Đumbir (g)", 15], ["Povrtni temeljac (ml)", 650], ["Maslinovo ulje (ml)", 20], ["Sol (g)", 4]]',
     '["Nareži bundevu i peci je dok ne omekša.", "Pirjaj luk i đumbir, dodaj bundevu i zalij temeljcem.", "Izmiksaj juhu i posoli."]'),
    (4, 1, 'Focaccia al rosmarino', 'Impasto morbido con rosmarino fresco e olio extravergine.',
     3, 6, '2h', false, true, 'Italian', 'Side dish',
     '[["Farina (g)", 500], ["Acqua (ml)", 380], ["Lievito secco (g)", 5], ["Sale (g)", 10], ["Olio extravergine (ml)", 40], ["Rosmarino (rametti)", 2]]',
     '["Impasta farina, acqua, lievito e sale.", "Lascia lievitare, poi stendi la pasta nella teglia unta.", "Forma le fossette, aggiungi olio e rosmarino e cuoci fino a doratura."]'),
    (101, 1, 'Rižoto s vrganjima', 'Kremasti rižoto sa suhim vrganjima i peršinom.',
     3, 4, '40m', false, false, 'Croatian', 'Main dish',
     '[["Riža arborio (g)", 320], ["Suhi vrganji (g)", 30], ["Luk", 1], ["Povrtni temeljac (ml)", 1000], ["Maslac (g)", 35], ["Peršin (g)", 10]]',
     '["Namoči vrganje i nasjeckaj ih.", "Na maslacu pirjaj luk i tostiraj rižu, zatim dodaj vrganje.", "Dolijevaj topli temeljac postupno uz miješanje i na kraju umiješaj peršin."]'),
    (102, 2, 'Tomato tart with oregano', 'A crisp pastry tart with sliced tomatoes and mustard.',
     2, 6, '45m', false, false, 'French', 'Main dish',
     '[["Tomatoes (g)", 450], ["Puff pastry (g)", 250], ["Dijon mustard (g)", 20], ["Dried oregano (g)", 3], ["Olive oil (ml)", 15]]',
     '["Roll out the pastry and score a border.", "Spread mustard inside the border and layer on the tomatoes.", "Add oregano and oil, then bake until the pastry is golden."]'),
    (103, 1, 'Tortilla de patatas', 'Tortilla jugosa de patatas y cebolla.',
     3, 4, '40m', false, false, 'Spanish', 'Main dish',
     '[["Patatas (g)", 600], ["Huevos", 6], ["Cebolla", 1], ["Aceite de oliva (ml)", 120], ["Sal (g)", 5]]',
     '["Cocina las patatas y la cebolla en aceite a fuego suave.", "Escurre y mezcla con los huevos batidos y la sal.", "Cuaja la tortilla en la sartén y dale la vuelta con un plato."]'),
    (104, 2, 'Salade de lentilles au citron', 'Salade tiède de lentilles et de carottes, à la vinaigrette citronnée.',
     1, 4, '30m', false, false, 'French', 'Starter',
     '[["Lentilles vertes (g)", 240], ["Carottes", 2], ["Citron", 1], ["Huile d’olive (ml)", 35], ["Persil (g)", 12], ["Sel (g)", 4]]',
     '["Fais cuire les lentilles et égoutte-les.", "Coupe les carottes en dés et cuis-les à la vapeur.", "Mélange avec le jus de citron, l’huile, le persil et le sel."]'),
    (105, 1, 'Miso soup with tofu and wakame', 'Light miso broth with silken tofu and wakame.',
     1, 2, '15m', false, false, 'Japanese', 'Starter',
     '[["Dashi (ml)", 550], ["Miso paste (g)", 35], ["Silken tofu (g)", 120], ["Dried wakame (g)", 4], ["Spring onions", 2]]',
     '["Soak the wakame and cut the tofu into cubes.", "Warm the dashi, add tofu and wakame, then take it off the heat.", "Dissolve the miso in a little broth, stir it in and top with spring onion."]'),
    (106, 2, 'Mămăligă cu brânză și smântână', 'Mămăligă cremoasă cu brânză sărată și smântână.',
     1, 4, '30m', false, false, 'Romanian', 'Side dish',
     '[["Mălai (g)", 200], ["Apă (ml)", 800], ["Brânză telemea (g)", 150], ["Smântână (g)", 100], ["Sare (g)", 4]]',
     '["Pune apa cu sare la fiert și adaugă mălaiul în ploaie.", "Amestecă pe foc mic până se îngroașă.", "Servește cu telemea sfărâmată și smântână."]'),
    (107, 1, 'Şakşuka', 'Patlıcan ve biber, sarımsaklı domates sosuyla.',
     2, 4, '40m', false, false, 'Turkish', 'Side dish',
     '[["Patlıcan", 2], ["Yeşil biber", 2], ["Domates (g)", 400], ["Sarımsak (diş)", 3], ["Zeytinyağı (ml)", 50], ["Tuz (g)", 4]]',
     '["Patlıcanı ve biberi doğra, yağla karıştır ve fırında kızart.", "Domatesi sarımsak ve tuzla pişir.", "Sebzeleri sosla birleştirip ılık servis et."]'),
    (108, 2, 'Apple and oat crumble', 'Tart apples under a buttery oat topping.',
     1, 6, '45m', false, false, 'British', 'Dessert',
     '[["Apples (g)", 650], ["Rolled oats (g)", 100], ["Flour (g)", 80], ["Butter (g)", 100], ["Brown sugar (g)", 75], ["Cinnamon (g)", 3]]',
     '["Slice the apples and toss with cinnamon and half the sugar.", "Rub the butter into the flour, oats and remaining sugar.", "Scatter the topping over the fruit and bake until bubbling."]'),
    (109, 1, 'Insalata di finocchi e arance', 'Finocchi croccanti con arance e olive nere.',
     1, 4, '15m', false, false, 'Italian', 'Starter',
     '[["Finocchi", 2], ["Arance", 3], ["Olive nere (g)", 70], ["Olio extravergine (ml)", 25], ["Sale (g)", 3]]',
     '["Affetta sottilmente i finocchi.", "Sbuccia le arance e tagliale a rondelle.", "Unisci le olive e condisci con olio e sale."]'),
    (110, 2, 'Chana masala', 'Chickpeas simmered with tomato, ginger and warming spices.',
     2, 4, '45m', false, false, 'Indian', 'Main dish',
     '[["Cooked chickpeas (g)", 480], ["Tomatoes (g)", 400], ["Onion", 1], ["Ginger (g)", 20], ["Garlic cloves", 3], ["Garam masala (g)", 8], ["Ground cumin (g)", 4], ["Oil (ml)", 25], ["Salt (g)", 5]]',
     '["Soften the onion in oil, then cook the ginger, garlic and spices briefly.", "Add tomatoes and simmer until thick.", "Add chickpeas and salt, then simmer until the chickpeas absorb the sauce."]'),
    (111, 1, 'Ensalada de nopal y aguacate', 'Nopales con aguacate y una vinagreta de lima.',
     2, 4, '25m', false, false, 'Mexican', 'Side dish',
     '[["Nopales (g)", 450], ["Aguacates", 2], ["Limas", 2], ["Cebolla morada", 1], ["Cilantro (g)", 15], ["Sal (g)", 4]]',
     '["Corta los nopales en tiras y cuécelos hasta que estén tiernos.", "Escurre y mezcla con cebolla, cilantro, lima y sal.", "Añade el aguacate justo antes de servir."]'),
    (112, 2, 'Grčki krumpir s limunom', 'Krumpir pečen u limunovu soku, temeljcu i origanu.',
     1, 4, '55m', false, false, 'Greek', 'Side dish',
     '[["Krumpir (g)", 900], ["Limun", 2], ["Povrtni temeljac (ml)", 200], ["Maslinovo ulje (ml)", 40], ["Origano (g)", 4], ["Sol (g)", 6]]',
     '["Nareži krumpir na kriške i složi ga u posudu za pečenje.", "Prelij sokom limuna, temeljcem i uljem pa dodaj origano i sol.", "Peci dok krumpir ne omekša i rubovi ne postanu zlatni."]'),
    (113, 1, 'Mapo tofu aux champignons', 'Tofu tendre et champignons hachés dans une sauce pimentée.',
     3, 4, '30m', false, false, 'Chinese', 'Main dish',
     '[["Tofu (g)", 500], ["Champignons (g)", 220], ["Doubanjiang (g)", 35], ["Sauce soja (ml)", 15], ["Fécule (g)", 12], ["Bouillon (ml)", 220], ["Huile (ml)", 25]]',
     '["Fais revenir les champignons dans l’huile, puis ajoute le doubanjiang.", "Verse le bouillon et la sauce soja, puis ajoute le tofu.", "Épaissis avec la fécule délayée dans un peu d’eau."]'),
    (114, 2, 'Pão de queijo', 'Pãezinhos de polvilho com queijo curado.',
     3, 8, '45m', false, false, 'Brazilian', 'Side dish',
     '[["Polvilho azedo (g)", 250], ["Leite (ml)", 150], ["Óleo (ml)", 50], ["Ovo", 1], ["Queijo curado (g)", 150], ["Sal (g)", 3]]',
     '["Aqueça o leite com o óleo e o sal e despeje sobre o polvilho.", "Deixe amornar, acrescente o ovo e o queijo e amasse.", "Forme bolinhas e asse até dourar."]'),
    (115, 1, 'Coconut rice pudding with mango', 'Creamy coconut rice topped with ripe mango.',
     2, 4, '40m', false, false, 'Thai', 'Dessert',
     '[["Glutinous rice (g)", 220], ["Coconut milk (ml)", 300], ["Sugar (g)", 45], ["Mangoes", 2], ["Salt (g)", 2]]',
     '["Soak and steam the rice until tender.", "Warm coconut milk with sugar and salt, then fold most of it into the rice.", "Serve with sliced mango and the remaining coconut sauce."]'),
    (116, 2, 'Kiseli kupus s grahom', 'Gusto varivo od bijelog graha i kiselog kupusa.',
     2, 6, '55m', false, false, 'Croatian', 'Main dish',
     '[["Kuhani bijeli grah (g)", 600], ["Kiseli kupus (g)", 450], ["Luk", 1], ["Češnjak (režnjevi)", 3], ["Dimljena paprika (g)", 4], ["Voda (ml)", 750], ["Ulje (ml)", 25]]',
     '["Pirjaj luk i češnjak pa umiješaj papriku.", "Dodaj kupus i vodu i kuhaj dok kupus ne omekša.", "Dodaj grah i kuhaj dok se varivo ne zgusne."]'),
    (117, 1, 'Gâteau au yaourt et au citron', 'Gâteau moelleux au yaourt, parfumé au zeste de citron.',
     2, 8, '50m', false, false, 'French', 'Dessert',
     '[["Yaourt nature (g)", 150], ["Farine (g)", 220], ["Sucre (g)", 150], ["Œufs", 3], ["Huile neutre (ml)", 80], ["Citron", 1], ["Levure chimique (g)", 8]]',
     '["Fouette les œufs avec le sucre, puis ajoute le yaourt, l’huile et le zeste.", "Incorpore la farine et la levure.", "Verse dans le moule et cuis jusqu’à ce que la lame ressorte sèche."]'),
    (118, 2, 'Bibimbap with mushrooms and greens', 'A rice bowl with sautéed vegetables and gochujang.',
     3, 2, '45m', false, false, 'Korean', 'Main dish',
     '[["Cooked rice (g)", 400], ["Shiitake mushrooms (g)", 150], ["Spinach (g)", 120], ["Carrot", 1], ["Eggs", 2], ["Gochujang (g)", 35], ["Sesame oil (ml)", 15], ["Soy sauce (ml)", 10]]',
     '["Cook the mushrooms and carrots separately and wilt the spinach.", "Fry the eggs and season the vegetables with sesame oil and soy sauce.", "Arrange everything over warm rice and serve with gochujang."]'),
    (119, 1, 'Sopa fría de pepino', 'Sopa fría de pepino y yogur con eneldo fresco.',
     1, 4, '15m', false, false, 'Mediterranean', 'Starter',
     '[["Pepinos", 2], ["Yogur natural (g)", 400], ["Limón", 1], ["Eneldo (g)", 10], ["Ajo (diente)", 1], ["Sal (g)", 4]]',
     '["Pela los pepinos y tritúralos con yogur, ajo, limón y sal.", "Enfría la sopa.", "Sirve con eneldo picado."]'),
    (120, 2, 'Caponata siciliana', 'Melanzane, pomodori e capperi in agrodolce.',
     3, 6, '50m', false, false, 'Italian', 'Side dish',
     '[["Melanzane (g)", 650], ["Pomodori (g)", 350], ["Sedano (g)", 150], ["Cipolla", 1], ["Capperi (g)", 25], ["Olive verdi (g)", 70], ["Aceto di vino (ml)", 35], ["Zucchero (g)", 15], ["Olio (ml)", 40]]',
     '["Rosola le melanzane a cubetti nell’olio.", "Cuoci cipolla, sedano e pomodori e aggiungi olive e capperi.", "Riunisci le verdure e lascia insaporire con aceto e zucchero."]'),
    (121, 1, 'Harira de lentilles et pois chiches', 'Soupe aux tomates, légumineuses et coriandre.',
     3, 6, '1h', false, false, 'Moroccan', 'Starter',
     '[["Tomates concassées (g)", 500], ["Lentilles vertes (g)", 140], ["Pois chiches cuits (g)", 250], ["Oignon", 1], ["Céleri (g)", 80], ["Coriandre (g)", 20], ["Cumin (g)", 4], ["Eau (ml)", 1200], ["Huile (ml)", 25], ["Sel (g)", 6]]',
     '["Fais revenir l’oignon, le céleri et le cumin dans l’huile.", "Ajoute tomates, lentilles et eau et cuis jusqu’à tendreté.", "Incorpore les pois chiches, le sel et la coriandre."]'),
    (122, 2, 'Scallion pancakes', 'Crisp, layered flatbreads with spring onion.',
     4, 4, '1h', false, false, 'Chinese', 'Starter',
     '[["Flour (g)", 300], ["Hot water (ml)", 190], ["Spring onions", 6], ["Neutral oil (ml)", 45], ["Salt (g)", 5]]',
     '["Mix flour with hot water, knead briefly and rest the dough.", "Roll out portions, brush with oil and sprinkle with onion and salt.", "Coil, flatten again and pan-fry both sides until crisp."]'),
    (123, 1, 'Knedle sa šljivama', 'Krumpirove knedle punjene šljivama i uvaljane u mrvice.',
     4, 8, '1h', false, false, 'Croatian', 'Dessert',
     '[["Krumpir (g)", 650], ["Brašno (g)", 200], ["Jaje", 1], ["Šljive", 8], ["Krušne mrvice (g)", 100], ["Maslac (g)", 50], ["Šećer (g)", 40]]',
     '["Skuhaj krumpir, zgnječi ga i umijesi s brašnom i jajetom.", "Omotaj svaku šljivu komadom tijesta i skuhaj knedle u vodi.", "Preprži mrvice na maslacu, uvaljaj knedle i pospi šećerom."]'),
    (124, 2, 'Tacos de coliflor asada', 'Coliflor con comino, tortillas y salsa de aguacate.',
     2, 4, '35m', false, false, 'Mexican', 'Main dish',
     '[["Coliflor (g)", 650], ["Tortillas", 8], ["Aguacate", 1], ["Lima", 1], ["Comino (g)", 5], ["Aceite (ml)", 25], ["Sal (g)", 5]]',
     '["Mezcla la coliflor con aceite, comino y sal y ásala.", "Tritura el aguacate con zumo de lima.", "Calienta las tortillas y rellénalas con coliflor y salsa."]'),
    (125, 1, 'Tabbouleh with mint and parsley', 'Parsley, mint, tomato and bulgur dressed with lemon.',
     1, 4, '25m', false, false, 'Lebanese', 'Starter',
     '[["Fine bulgur (g)", 90], ["Flat-leaf parsley (g)", 100], ["Mint (g)", 20], ["Tomatoes (g)", 250], ["Lemon", 1], ["Olive oil (ml)", 35], ["Salt (g)", 4]]',
     '["Soak the bulgur in warm water and drain well.", "Finely chop the herbs and dice the tomato.", "Toss everything with lemon juice, oil and salt."]'),
    (126, 2, 'Tarte fine aux poires', 'Poires fines et pâte feuilletée caramélisée.',
     2, 6, '40m', false, false, 'French', 'Dessert',
     '[["Poires", 3], ["Pâte feuilletée (g)", 250], ["Beurre (g)", 30], ["Sucre roux (g)", 25]]',
     '["Étale la pâte et pique-la à la fourchette.", "Dispose les lamelles de poire, ajoute beurre et sucre.", "Fais cuire jusqu’à ce que la pâte soit croustillante."]'),
    (127, 1, 'Salsa de tomate asado', 'Tomates asados con chile, cebolla y cilantro.',
     1, 6, '25m', false, false, 'Mexican', 'Side dish',
     '[["Tomates (g)", 500], ["Chile serrano", 1], ["Cebolla", 1], ["Cilantro (g)", 15], ["Lima", 1], ["Sal (g)", 4]]',
     '["Asa los tomates, el chile y la cebolla hasta que se doren.", "Tritura ligeramente las verduras.", "Añade cilantro, zumo de lima y sal."]'),
    (128, 2, 'Rösti de pommes de terre', 'Galette croustillante de pommes de terre au beurre.',
     2, 4, '35m', false, false, 'Swiss', 'Side dish',
     '[["Pommes de terre (g)", 650], ["Beurre (g)", 40], ["Sel (g)", 5]]',
     '["Râpe les pommes de terre et presse-les dans un torchon.", "Sale et tasse dans une poêle avec la moitié du beurre.", "Retourne la galette et cuis l’autre face avec le reste du beurre."]'),
    (129, 1, 'Yakisoba with cabbage', 'Stir-fried noodles with cabbage, carrot and a sweet-savory sauce.',
     2, 3, '25m', false, false, 'Japanese', 'Main dish',
     '[["Yakisoba noodles (g)", 350], ["Cabbage (g)", 230], ["Carrot", 1], ["Button mushrooms (g)", 120], ["Soy sauce (ml)", 25], ["Worcestershire sauce (ml)", 25], ["Oil (ml)", 20]]',
     '["Slice the vegetables and stir-fry in oil over high heat.", "Add the noodles and both sauces.", "Toss until the noodles are hot and the sauce coats them."]'),
    (130, 2, 'Gỏi cuốn chay', 'Gỏi cuốn với đậu phụ, bún, rau thơm và dưa leo.',
     3, 4, '35m', false, false, 'Vietnamese', 'Starter',
     '[["Bánh tráng (lá)", 8], ["Đậu phụ (g)", 200], ["Bún gạo (g)", 150], ["Dưa leo", 1], ["Xà lách (lá)", 8], ["Húng quế (g)", 15], ["Nước tương (ml)", 35], ["Chanh", 1]]',
     '["Luộc bún rồi để ráo, áp chảo đậu phụ và thái dưa leo.", "Nhúng bánh tráng cho mềm rồi cuốn với bún, đậu phụ và rau.", "Pha nước tương với nước cốt chanh để chấm."]'),
    (131, 1, 'Huevos en salsa de tomate', 'Huevos cuajados en salsa de tomate con pimiento.',
     2, 2, '30m', false, false, 'Spanish', 'Main dish',
     '[["Huevos", 4], ["Tomates (g)", 400], ["Pimiento rojo", 1], ["Cebolla", 1], ["Pimentón (g)", 4], ["Aceite de oliva (ml)", 25], ["Sal (g)", 4]]',
     '["Sofríe la cebolla y el pimiento.", "Añade el tomate, el pimentón y la sal y deja espesar.", "Haz huecos en la salsa, añade los huevos, tapa y cocina hasta que cuajen."]'),
    (132, 2, 'Mujaddara with crispy onions', 'Lentils and rice topped with deeply browned onions.',
     2, 4, '50m', false, false, 'Lebanese', 'Main dish',
     '[["Brown lentils (g)", 200], ["Long-grain rice (g)", 160], ["Onions", 3], ["Olive oil (ml)", 55], ["Ground cumin (g)", 4], ["Water (ml)", 750], ["Salt (g)", 6]]',
     '["Fry sliced onions in oil until deeply golden and reserve half.", "Simmer lentils with water until partly tender, then add rice, cumin and salt.", "Rest the cooked lentils and rice, then top with the reserved onions."]'),
    (133, 1, 'Palenta s gljivama i timijanom', 'Mekana palenta s pirjanim gljivama i timijanom.',
     2, 4, '30m', false, false, 'Croatian', 'Main dish',
     '[["Palenta (g)", 180], ["Gljive (g)", 350], ["Voda (ml)", 750], ["Maslac (g)", 35], ["Timijan (grančice)", 3], ["Sol (g)", 5]]',
     '["Skuhaj palentu u posoljenoj vodi uz miješanje.", "Na maslacu pirjaj gljive s timijanom do zlatne boje.", "Posluži gljive preko tople palente."]'),
    (134, 2, 'No-bake tahini oat bites', 'Small oat bites with tahini and dates.',
     1, 8, '20m', false, false, 'Mediterranean', 'Dessert',
     '[["Rolled oats (g)", 100], ["Pitted dates (g)", 150], ["Tahini (g)", 60], ["Sesame seeds (g)", 20]]',
     '["Blend the dates and tahini into a paste.", "Mix in the oats and shape into small balls.", "Roll in sesame seeds and chill until firm."]'),
    (135, 1, 'Salade de betteraves et feta', 'Betteraves rôties, feta émiettée et noix.',
     1, 4, '55m', false, false, 'Greek', 'Starter',
     '[["Betteraves (g)", 650], ["Feta (g)", 150], ["Noix (g)", 50], ["Vinaigre de vin (ml)", 20], ["Huile d’olive (ml)", 35], ["Sel (g)", 3]]',
     '["Enveloppe les betteraves et fais-les rôtir jusqu’à tendreté.", "Épluche et coupe les betteraves tièdes.", "Assaisonne avec huile, vinaigre et sel, puis ajoute feta et noix."]'),
    (136, 2, '달걀말이', '당근과 대파를 넣은 부드러운 달걀말이.',
     3, 2, '20m', false, false, 'Korean', 'Side dish',
     '[["달걀", 4], ["당근 (g)", 40], ["대파 (g)", 30], ["식용유 (ml)", 10], ["소금 (g)", 2]]',
     '["달걀을 풀고 잘게 썬 당근, 대파, 소금을 섞는다.", "기름을 두른 팬에 달걀물을 얇게 붓고 가장자리부터 말아 준다.", "남은 달걀물을 부어 같은 방법으로 말고 식힌 뒤 썬다."]'),
    (137, 1, 'Pancakes ai mirtilli', 'Frittelle soffici ai mirtilli per la colazione.',
     2, 4, '30m', false, false, 'American', 'Dessert',
     '[["Farina (g)", 200], ["Latte (ml)", 230], ["Uova", 2], ["Mirtilli (g)", 140], ["Lievito chimico (g)", 8], ["Zucchero (g)", 25], ["Burro (g)", 30]]',
     '["Mescola farina, lievito e zucchero, poi incorpora latte e uova.", "Sciogli il burro in padella e versa la pastella a mestoli.", "Aggiungi i mirtilli e gira le frittelle quando si formano le bolle."]'),
    (138, 2, 'Tomato and white bean stew', 'A pantry stew with rosemary, butter beans and crushed tomatoes.',
     1, 4, '35m', false, false, 'British', 'Main dish',
     '[["Crushed tomatoes (g)", 400], ["Butter beans (g)", 480], ["Onion", 1], ["Garlic cloves", 3], ["Rosemary sprigs", 2], ["Stock (ml)", 250], ["Olive oil (ml)", 25], ["Salt (g)", 4]]',
     '["Soften the onion and garlic in oil.", "Add tomatoes, beans, rosemary and stock and simmer until thick.", "Season and remove the rosemary stems before serving."]'),
    (139, 1, 'Matbucha de tomate y pimiento', 'Tomates y pimientos cocinados lentamente con ajo.',
     2, 6, '1h', false, false, 'Moroccan', 'Starter',
     '[["Tomates (g)", 700], ["Pimientos rojos", 2], ["Ajo (dientes)", 4], ["Aceite de oliva (ml)", 35], ["Pimentón (g)", 5], ["Sal (g)", 5]]',
     '["Asa los pimientos, pélalos y córtalos en tiras.", "Cocina los tomates con ajo y aceite a fuego suave.", "Añade pimientos, pimentón y sal y reduce hasta obtener una salsa espesa."]'),
    (140, 2, 'Galettes de sarrasin aux champignons', 'Crêpes bretonnes garnies de champignons et d’épinards.',
     4, 4, '1h', false, false, 'French', 'Main dish',
     '[["Farine de sarrasin (g)", 200], ["Eau (ml)", 440], ["Œuf", 1], ["Champignons (g)", 300], ["Épinards (g)", 130], ["Beurre (g)", 35], ["Sel (g)", 4]]',
     '["Mélange la farine, l’eau, l’œuf et le sel, puis laisse reposer.", "Fais sauter les champignons et les épinards au beurre.", "Cuis les galettes, garnis-les de légumes et replie les bords."]'),
    (141, 1, 'นมถั่วเหลืองใบเตย', 'นมถั่วเหลืองหอมใบเตย รสหวานอ่อน ๆ',
     3, 6, '55m', false, false, 'Thai', 'Dessert',
     '[["ถั่วเหลืองแห้ง (g)", 200], ["น้ำ (ml)", 1300], ["ใบเตย", 3], ["น้ำตาล (g)", 45]]',
     '["แช่ถั่วเหลืองให้นิ่มแล้วปั่นกับน้ำ.", "กรองด้วยผ้าขาวบางแล้วต้มพร้อมใบเตยจนสุก.", "เติมน้ำตาลแล้วนำใบเตยออกก่อนเสิร์ฟ."]'),
    (142, 2, 'Sardine s blitvom i krumpirom', 'Pečene sardine s blitvom, krumpirom i maslinovim uljem.',
     2, 4, '35m', false, false, 'Croatian', 'Main dish',
     '[["Sardine (g)", 650], ["Blitva (g)", 350], ["Krumpir (g)", 450], ["Češnjak (režnjevi)", 3], ["Limun", 1], ["Maslinovo ulje (ml)", 45], ["Sol (g)", 6]]',
     '["Skuhaj krumpir i dodaj blitvu pred kraj kuhanja.", "Ocijedi i začini uljem, češnjakom i solju.", "Ispeci očišćene sardine i posluži ih s blitvom i limunom."]'),
    (143, 1, 'Kısır', 'İnce bulgurlu, nar ekşili ve yeşillikli salata.',
     2, 6, '25m', false, false, 'Turkish', 'Starter',
     '[["İnce bulgur (g)", 250], ["Sıcak su (ml)", 300], ["Domates salçası (g)", 35], ["Nar ekşisi (ml)", 25], ["Maydanoz (g)", 30], ["Taze soğan", 4], ["Zeytinyağı (ml)", 35], ["Tuz (g)", 5]]',
     '["Bulguru sıcak suyla ıslat ve kapağını kapat.", "Salça, yağ, tuz ve nar ekşisini bulgura yedir.", "Maydanozu ve taze soğanı doğrayıp karıştır."]'),
    (144, 2, 'Gâteau de semoule à la fleur d’oranger', 'Gâteau de semoule imbibé d’un sirop à la fleur d’oranger.',
     3, 8, '55m', false, false, 'Moroccan', 'Dessert',
     '[["Semoule moyenne (g)", 250], ["Yaourt (g)", 200], ["Sucre (g)", 220], ["Beurre (g)", 75], ["Eau (ml)", 160], ["Fleur d’oranger (ml)", 15], ["Levure chimique (g)", 8]]',
     '["Mélange semoule, yaourt, beurre, levure et la moitié du sucre.", "Étale la pâte dans un moule et cuis jusqu’à ce qu’elle soit dorée.", "Fais un sirop avec l’eau et le sucre restant, parfume-le et verse-le sur le gâteau."]'),
    (145, 1, 'Broccoli and cheddar baked potatoes', 'Baked potatoes filled with broccoli and melted cheddar.',
     2, 4, '1h', false, false, 'British', 'Main dish',
     '[["Baking potatoes", 4], ["Broccoli (g)", 300], ["Cheddar (g)", 140], ["Butter (g)", 35], ["Milk (ml)", 70], ["Salt (g)", 5]]',
     '["Bake the potatoes until soft and steam the broccoli.", "Scoop out the potato flesh and mash with butter, milk and salt.", "Fold in broccoli and cheddar, refill the skins and bake until golden."]'),
    (146, 2, 'Pasta e ceci al pomodoro', 'Minestra densa di ceci, pasta corta e pomodoro.',
     2, 4, '40m', false, false, 'Italian', 'Main dish',
     '[["Ceci cotti (g)", 450], ["Pasta corta (g)", 240], ["Passata di pomodoro (g)", 300], ["Aglio (spicchi)", 2], ["Rosmarino (rametto)", 1], ["Acqua (ml)", 700], ["Olio (ml)", 25], ["Sale (g)", 6]]',
     '["Scalda olio, aglio e rosmarino, poi aggiungi la passata.", "Unisci ceci e acqua e porta a ebollizione.", "Cuoci la pasta nella minestra e regola di sale."]'),
    (147, 1, 'Roasted beet and apple soup', 'Smooth beetroot soup with tart apple and dill.',
     2, 4, '55m', false, false, 'American', 'Starter',
     '[["Beetroot (g)", 600], ["Apples", 2], ["Onion", 1], ["Vegetable stock (ml)", 700], ["Dill (g)", 12], ["Olive oil (ml)", 25], ["Salt (g)", 5]]',
     '["Roast diced beets and apples with oil until tender.", "Simmer them with the chopped onion and stock.", "Blend until smooth and finish with dill and salt."]'),
    (148, 2, 'Limonlu irmik tatlısı', 'Limon kabuğu ile tatlandırılmış sütlü irmik tatlısı.',
     1, 6, '25m', false, false, 'Turkish', 'Dessert',
     '[["Süt (ml)", 750], ["İrmik (g)", 100], ["Şeker (g)", 75], ["Limon", 1], ["Tereyağı (g)", 20]]',
     '["Süt, irmik ve şekeri sürekli karıştırarak pişir.", "Koyulaşınca limon kabuğu rendesi ve tereyağını karıştır.", "Kaselere paylaştır ve soğumaya bırak."]'),
    (149, 1, 'ข้าวผัดสับปะรด', 'ข้าวผัดสับปะรดกับเม็ดมะม่วงหิมพานต์และต้นหอม',
     2, 3, '25m', false, false, 'Thai', 'Main dish',
     '[["ข้าวสวย (g)", 450], ["สับปะรด (g)", 220], ["ไข่", 2], ["เม็ดมะม่วงหิมพานต์ (g)", 45], ["ต้นหอม (g)", 35], ["ซีอิ๊วขาว (ml)", 25], ["น้ำมัน (ml)", 20]]',
     '["ตั้งกระทะใส่น้ำมันแล้วผัดไข่ให้สุก.", "ใส่ข้าว สับปะรด และซีอิ๊วขาว ผัดให้เข้ากัน.", "โรยเม็ดมะม่วงหิมพานต์กับต้นหอมก่อนเสิร์ฟ."]'),
    (150, 2, 'Palačinke s jabukama i cimetom', 'Tanke palačinke s pirjanim jabukama i cimetom.',
     2, 6, '40m', false, false, 'Croatian', 'Dessert',
     '[["Brašno (g)", 180], ["Mlijeko (ml)", 320], ["Jaja", 2], ["Jabuke", 3], ["Cimet (g)", 3], ["Šećer (g)", 35], ["Maslac (g)", 30]]',
     '["Umijesi glatku smjesu od brašna, mlijeka i jaja pa ispeci tanke palačinke.", "Na maslacu pirjaj narezane jabuke sa šećerom i cimetom.", "Napuni palačinke toplim jabukama i preklopi ih."]');

INSERT INTO public.recipes (
    id, user_id, user_name, title, description, difficulty, portions,
    cook_time, times_made, is_private, is_draft, content
)
SELECT
    ('20000000-0000-4000-8000-' || lpad(seed.fixture_id::text, 12, '0'))::uuid,
    owner.id,
    owner.username,
    seed.title,
    seed.description,
    seed.difficulty,
    seed.portions,
    seed.cook_time,
    CASE WHEN seed.is_private OR seed.is_draft THEN 0 ELSE seed.fixture_id % 9 END,
    seed.is_private,
    seed.is_draft,
    jsonb_build_object(
        'imageIds', '[]'::jsonb,
        'ingredients', ingredients.entries,
        'instructions', instructions.entries,
        'ingredientsOrder', ingredients.display_order,
        'instructionsOrder', instructions.display_order,
        'heroImagesOrder', '[]'::jsonb
    )
FROM seed_recipe_details AS seed
JOIN app_auth.users AS owner
    ON owner.id = ('10000000-0000-4000-8000-' || lpad(seed.owner_slot::text, 12, '0'))::uuid
CROSS JOIN LATERAL (
    SELECT
        jsonb_object_agg(item_id, jsonb_build_object(
            'id', item_id, 'name', ingredient ->> 0, 'amount', ingredient -> 1
        )) AS entries,
        jsonb_agg(item_id ORDER BY position) AS display_order
    FROM jsonb_array_elements(seed.ingredients) WITH ORDINALITY AS item(ingredient, position)
    CROSS JOIN LATERAL (
        SELECT '30000000-0000-4000-8000-' || lpad((seed.fixture_id * 100 + position)::text, 12, '0') AS item_id
    ) AS ids
) AS ingredients
CROSS JOIN LATERAL (
    SELECT
        jsonb_object_agg(item_id, jsonb_build_object(
            'id', item_id, 'text', step, 'images', '[]'::jsonb
        )) AS entries,
        jsonb_agg(item_id ORDER BY position) AS display_order
    FROM jsonb_array_elements_text(seed.instructions) WITH ORDINALITY AS item(step, position)
    CROSS JOIN LATERAL (
        SELECT '40000000-0000-4000-8000-' || lpad((seed.fixture_id * 100 + position)::text, 12, '0') AS item_id
    ) AS ids
) AS instructions
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.recipe_likes (recipe_id, user_id)
VALUES ('20000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000002')
ON CONFLICT (recipe_id, user_id) DO NOTHING;

-- Keep a group of recipes tied on likes for testing pagination and its tie-breakers.
INSERT INTO public.recipe_likes (recipe_id, user_id)
SELECT recipe.id, fixture_user.id
FROM public.recipes AS recipe
CROSS JOIN (VALUES
    ('10000000-0000-4000-8000-000000000001'::uuid),
    ('10000000-0000-4000-8000-000000000002'::uuid)
) AS fixture_user(id)
WHERE recipe.id BETWEEN '20000000-0000-4000-8000-000000000101' AND '20000000-0000-4000-8000-000000000119'
  AND recipe.user_id <> fixture_user.id
ON CONFLICT (recipe_id, user_id) DO NOTHING;

INSERT INTO public.parent_tags (name)
VALUES ('Cuisine'), ('Course')
ON CONFLICT DO NOTHING;

INSERT INTO public.tags (parent_tag_id, name)
SELECT parent.id, entry.name
FROM (VALUES
    ('Cuisine', 'American'), ('Cuisine', 'Brazilian'), ('Cuisine', 'British'), ('Cuisine', 'Chinese'),
    ('Cuisine', 'Croatian'), ('Cuisine', 'French'), ('Cuisine', 'Greek'),
    ('Cuisine', 'Indian'), ('Cuisine', 'Italian'), ('Cuisine', 'Japanese'),
    ('Cuisine', 'Korean'), ('Cuisine', 'Lebanese'), ('Cuisine', 'Mediterranean'),
    ('Cuisine', 'Mexican'), ('Cuisine', 'Moroccan'), ('Cuisine', 'Romanian'),
    ('Cuisine', 'Spanish'), ('Cuisine', 'Swiss'),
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

INSERT INTO public.recipe_tags (recipe_id, tag_id)
SELECT recipe.id, tag.id
FROM seed_recipe_details AS seed
JOIN public.recipes AS recipe
    ON recipe.id = ('20000000-0000-4000-8000-' || lpad(seed.fixture_id::text, 12, '0'))::uuid
CROSS JOIN LATERAL (
    VALUES ('Cuisine', seed.cuisine), ('Course', seed.course)
) AS assignment(parent_name, name)
JOIN public.parent_tags AS parent ON parent.name = assignment.parent_name
JOIN public.tags AS tag ON tag.parent_tag_id = parent.id AND tag.name = assignment.name
ON CONFLICT DO NOTHING;

-- Make seeded ingredients available before the first scheduled refresh.
REFRESH MATERIALIZED VIEW public.ingredient_suggestions;

COMMIT;
