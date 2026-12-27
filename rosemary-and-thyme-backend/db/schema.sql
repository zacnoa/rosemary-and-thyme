CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE IF NOT EXISTS public.languages (
    code varchar(3) PRIMARY KEY,
    name text NOT NULL,
    native_name text NOT NULL
);

INSERT INTO public.languages (code, name, native_name) VALUES
    ('aa', 'Afar', 'Afaraf'),
    ('ab', 'Abkhazian', 'Аҧсуа'),
    ('ae', 'Avestan', 'Avesta'),
    ('af', 'Afrikaans', 'Afrikaans'),
    ('ak', 'Akan', 'Akan'),
    ('am', 'Amharic', 'አማርኛ'),
    ('an', 'Aragonese', 'Aragonés'),
    ('ar', 'Arabic', 'العربية'),
    ('as', 'Assamese', 'অসমীয়া'),
    ('av', 'Avaric', 'МагӀарул мацӀ'),
    ('ay', 'Aymara', 'Aymar aru'),
    ('az', 'Azerbaijani', 'azərbaycan'),
    ('ba', 'Bashkir', 'башҡорт'),
    ('be', 'Belarusian', 'беларуская'),
    ('bg', 'Bulgarian', 'български'),
    ('bi', 'Bislama', 'Bislama'),
    ('bm', 'Bambara', 'bamanakan'),
    ('bn', 'Bangla', 'বাংলা'),
    ('bo', 'Tibetan', 'བོད་སྐད་'),
    ('br', 'Breton', 'brezhoneg'),
    ('bs', 'Bosnian', 'bosanski'),
    ('ca', 'Catalan', 'català'),
    ('ce', 'Chechen', 'нохчийн'),
    ('ch', 'Chamorro', 'Chamoru'),
    ('co', 'Corsican', 'Corsu'),
    ('cr', 'Cree', 'ᓀᐦᐃᔭᐍᐏᐣ'),
    ('cs', 'Czech', 'čeština'),
    ('cu', 'Church Slavic', 'Словѣньскъ'),
    ('cv', 'Chuvash', 'чӑваш чӗлхи'),
    ('cy', 'Welsh', 'Cymraeg'),
    ('da', 'Danish', 'dansk'),
    ('de', 'German', 'Deutsch'),
    ('dv', 'Divehi', 'ދިވެހި'),
    ('dz', 'Dzongkha', 'རྫོང་ཁ'),
    ('ee', 'Ewe', 'eʋegbe'),
    ('el', 'Greek', 'Ελληνικά'),
    ('en', 'English', 'English'),
    ('eo', 'Esperanto', 'Esperanto'),
    ('es', 'Spanish', 'español'),
    ('et', 'Estonian', 'eesti'),
    ('eu', 'Basque', 'euskara'),
    ('fa', 'Persian', 'فارسی'),
    ('ff', 'Fula', 'Pulaar'),
    ('fi', 'Finnish', 'suomi'),
    ('fj', 'Fijian', 'Vosa Vakaviti'),
    ('fo', 'Faroese', 'føroyskt'),
    ('fr', 'French', 'français'),
    ('fy', 'Western Frisian', 'Frysk'),
    ('ga', 'Irish', 'Gaeilge'),
    ('gd', 'Scottish Gaelic', 'Gàidhlig'),
    ('gl', 'Galician', 'galego'),
    ('gn', 'Guarani', 'Avañe’ẽ'),
    ('gu', 'Gujarati', 'ગુજરાતી'),
    ('gv', 'Manx', 'Gaelg'),
    ('ha', 'Hausa', 'Hausa'),
    ('he', 'Hebrew', 'עברית'),
    ('hi', 'Hindi', 'हिन्दी'),
    ('ho', 'Hiri Motu', 'Hiri Motu'),
    ('hr', 'Croatian', 'hrvatski'),
    ('ht', 'Haitian Creole', 'Kreyòl ayisyen'),
    ('hu', 'Hungarian', 'magyar'),
    ('hy', 'Armenian', 'հայերեն'),
    ('hz', 'Herero', 'Otjiherero'),
    ('ia', 'Interlingua', 'interlingua'),
    ('id', 'Indonesian', 'Indonesia'),
    ('ie', 'Interlingue', 'Interlingue'),
    ('ig', 'Igbo', 'Igbo'),
    ('ii', 'Sichuan Yi', 'ꆈꌠꉙ'),
    ('ik', 'Inupiaq', 'Iñupiaq'),
    ('io', 'Ido', 'Ido'),
    ('is', 'Icelandic', 'íslenska'),
    ('it', 'Italian', 'italiano'),
    ('iu', 'Inuktitut', 'ᐃᓄᒃᑎᑐᑦ'),
    ('ja', 'Japanese', '日本語'),
    ('jv', 'Javanese', 'Jawa'),
    ('ka', 'Georgian', 'ქართული'),
    ('kg', 'Kongo', 'Kikongo'),
    ('ki', 'Kikuyu', 'Gikuyu'),
    ('kj', 'Kuanyama', 'Kuanyama'),
    ('kk', 'Kazakh', 'қазақ тілі'),
    ('kl', 'Kalaallisut', 'kalaallisut'),
    ('km', 'Khmer', 'ខ្មែរ'),
    ('kn', 'Kannada', 'ಕನ್ನಡ'),
    ('ko', 'Korean', '한국어'),
    ('kr', 'Kanuri', 'Kanuri'),
    ('ks', 'Kashmiri', 'کٲشُر'),
    ('ku', 'Kurdish', 'kurdî (kurmancî)'),
    ('kv', 'Komi', 'Коми кыв'),
    ('kw', 'Cornish', 'kernewek'),
    ('ky', 'Kyrgyz', 'кыргызча'),
    ('la', 'Latin', 'Latina'),
    ('lb', 'Luxembourgish', 'Lëtzebuergesch'),
    ('lg', 'Ganda', 'Luganda'),
    ('li', 'Limburgish', 'Limburgs'),
    ('ln', 'Lingala', 'lingála'),
    ('lo', 'Lao', 'ລາວ'),
    ('lt', 'Lithuanian', 'lietuvių'),
    ('lu', 'Luba-Katanga', 'Tshiluba'),
    ('lv', 'Latvian', 'latviešu'),
    ('mg', 'Malagasy', 'Malagasy'),
    ('mh', 'Marshallese', 'Kajin M̧ajeļ'),
    ('mi', 'Māori', 'Māori'),
    ('mk', 'Macedonian', 'македонски'),
    ('ml', 'Malayalam', 'മലയാളം'),
    ('mn', 'Mongolian', 'монгол'),
    ('mr', 'Marathi', 'मराठी'),
    ('ms', 'Malay', 'Melayu'),
    ('mt', 'Maltese', 'Malti'),
    ('my', 'Burmese', 'မြန်မာ'),
    ('na', 'Nauru', 'Dorerin Naoero'),
    ('nb', 'Norwegian Bokmål', 'norsk bokmål'),
    ('nd', 'North Ndebele', 'isiNdebele'),
    ('ne', 'Nepali', 'नेपाली'),
    ('ng', 'Ndonga', 'Owambo'),
    ('nl', 'Dutch', 'Nederlands'),
    ('nn', 'Norwegian Nynorsk', 'norsk nynorsk'),
    ('no', 'Norwegian', 'norsk'),
    ('nr', 'South Ndebele', 'IsiNdebele'),
    ('nv', 'Navajo', 'Diné bizaad'),
    ('ny', 'Nyanja', 'Chichewa'),
    ('oc', 'Occitan', 'occitan'),
    ('oj', 'Ojibwa', 'Anishinaabemowin'),
    ('om', 'Oromo', 'Oromoo'),
    ('or', 'Odia', 'ଓଡ଼ିଆ'),
    ('os', 'Ossetic', 'ирон'),
    ('pa', 'Punjabi', 'ਪੰਜਾਬੀ'),
    ('pi', 'Pali', 'Pāḷi'),
    ('pl', 'Polish', 'polski'),
    ('ps', 'Pashto', 'پښتو'),
    ('pt', 'Portuguese', 'português'),
    ('qu', 'Quechua', 'Runasimi'),
    ('rm', 'Romansh', 'rumantsch'),
    ('rn', 'Rundi', 'Ikirundi'),
    ('ro', 'Romanian', 'română'),
    ('ru', 'Russian', 'русский'),
    ('rw', 'Kinyarwanda', 'Ikinyarwanda'),
    ('sa', 'Sanskrit', 'संस्कृत भाषा'),
    ('sc', 'Sardinian', 'sardu'),
    ('sd', 'Sindhi', 'سنڌي'),
    ('se', 'Northern Sami', 'davvisámegiella'),
    ('sg', 'Sango', 'Sängö'),
    ('si', 'Sinhala', 'සිංහල'),
    ('sk', 'Slovak', 'slovenčina'),
    ('sl', 'Slovenian', 'slovenščina'),
    ('sm', 'Samoan', 'Gagana Sāmoa'),
    ('sn', 'Shona', 'chiShona'),
    ('so', 'Somali', 'Soomaali'),
    ('sq', 'Albanian', 'shqip'),
    ('sr', 'Serbian', 'српски'),
    ('ss', 'Swati', 'SiSwati'),
    ('st', 'Southern Sotho', 'Sesotho'),
    ('su', 'Sundanese', 'Basa Sunda'),
    ('sv', 'Swedish', 'svenska'),
    ('sw', 'Swahili', 'Kiswahili'),
    ('ta', 'Tamil', 'தமிழ்'),
    ('te', 'Telugu', 'తెలుగు'),
    ('tg', 'Tajik', 'тоҷикӣ'),
    ('th', 'Thai', 'ไทย'),
    ('ti', 'Tigrinya', 'ትግርኛ'),
    ('tk', 'Turkmen', 'türkmen dili'),
    ('tl', 'Filipino', 'Filipino'),
    ('tn', 'Tswana', 'Setswana'),
    ('to', 'Tongan', 'lea fakatonga'),
    ('tr', 'Turkish', 'Türkçe'),
    ('ts', 'Tsonga', 'itsonga'),
    ('tt', 'Tatar', 'татар'),
    ('tw', 'Akan', 'Twi'),
    ('ty', 'Tahitian', 'Reo Tahiti'),
    ('ug', 'Uyghur', 'ئۇيغۇرچە'),
    ('uk', 'Ukrainian', 'українська'),
    ('ur', 'Urdu', 'اردو'),
    ('uz', 'Uzbek', 'o‘zbek'),
    ('ve', 'Venda', 'Tshivenḓa'),
    ('vi', 'Vietnamese', 'Tiếng Việt'),
    ('vo', 'Volapük', 'Volapük'),
    ('wa', 'Walloon', 'Walon'),
    ('wo', 'Wolof', 'Wolof'),
    ('xh', 'Xhosa', 'IsiXhosa'),
    ('yi', 'Yiddish', 'ייִדיש'),
    ('yo', 'Yoruba', 'Èdè Yorùbá'),
    ('za', 'Zhuang', 'Vahcuengh'),
    ('zh', 'Chinese', '中文'),
    ('zu', 'Zulu', 'isiZulu')
ON CONFLICT (code) DO NOTHING;

CREATE SCHEMA IF NOT EXISTS app_auth;


CREATE TABLE IF NOT EXISTS app_auth.users(
    -- Automatic PRIMARY KEY index used by queries that fetch, update, or delete a user with `WHERE id = :userId`
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    password varchar(255),
    username varchar(60) NOT NULL,
    -- Here we add a unique constraint on a normalized(lowercase+trim) username for use when searching for a specific user
    -- to make it easier to distinguish between users
    username_normalized varchar(60) UNIQUE NOT NULL,
    email varchar(255),
    preferred_language varchar(3) REFERENCES public.languages(code),
    email_verified boolean NOT NULL DEFAULT false,
    deletion_requested_at timestamp with time zone
);
-- Enforces case-insensitive email uniqueness and supports lookups with `WHERE lower(email) = :email`
CREATE UNIQUE INDEX IF NOT EXISTS users_email_normalized_key
    ON app_auth.users (lower(email));
-- Supports account cleanup queries with `WHERE deletion_requested_at < :cutoff`; rows without a deletion request are excluded
CREATE INDEX IF NOT EXISTS users_deletion_requested_at_idx
    ON app_auth.users(deletion_requested_at)
    WHERE deletion_requested_at IS NOT NULL;

CREATE TABLE IF NOT EXISTS app_auth.oauth_identities
(
    -- Automatic PRIMARY KEY index used by queries that fetch, update, or delete an OAuth identity with `WHERE id = :identityId`
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    provider varchar(20) NOT NULL,
    provider_subject varchar(255) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    -- Automatic UNIQUE index used by OAuth login queries with `WHERE provider = :provider AND provider_subject = :subject`
    CONSTRAINT oauth_identities_provider_subject_key UNIQUE (provider, provider_subject),

    user_id uuid NOT NULL REFERENCES app_auth.users(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);
-- Supports identity lookup and cascade cleanup queries with `WHERE user_id = :userId`
CREATE INDEX IF NOT EXISTS oauth_identities_user_id_idx
    ON app_auth.oauth_identities(user_id);

CREATE TABLE IF NOT EXISTS app_auth.sessions(
    -- Automatic PRIMARY KEY index used by queries that update or delete a session with `WHERE id = :sessionId`
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    -- Automatic UNIQUE index used by authentication queries with `WHERE session_hash = :sessionHash`
    session_hash varchar(64) UNIQUE NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    expires_at timestamp with time zone NOT NULL DEFAULT (now() + INTERVAL '30' DAY),
    last_used_at timestamp with time zone NOT NULL DEFAULT now(),
    revoked boolean NOT NULL DEFAULT false,

    user_id uuid NOT NULL REFERENCES app_auth.users(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);

-- Supports session listing and revocation queries with `WHERE user_id = :userId`
CREATE INDEX IF NOT EXISTS sessions_user_id_idx
    ON app_auth.sessions(user_id);
-- Supports session cleanup queries with `WHERE revoked = true`; only revoked rows are stored in this partial index
CREATE INDEX IF NOT EXISTS sessions_revoked_true_idx
    ON app_auth.sessions(id)
    WHERE revoked = true;
-- Supports session cleanup queries with `WHERE expires_at < now()`
CREATE INDEX IF NOT EXISTS sessions_expires_at_idx
    ON app_auth.sessions(expires_at);

CREATE TABLE IF NOT EXISTS app_auth.email_verification_tokens (
    user_id uuid PRIMARY KEY REFERENCES app_auth.users(id) ON DELETE CASCADE,
    token_hash varchar(64) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    expires_at timestamptz NOT NULL
);

CREATE TABLE IF NOT EXISTS app_auth.password_reset_tokens (
    user_id uuid PRIMARY KEY REFERENCES app_auth.users(id) ON DELETE CASCADE,
    token_hash varchar(64) UNIQUE NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    expires_at timestamptz NOT NULL
);

CREATE SCHEMA IF NOT EXISTS public;

CREATE OR REPLACE FUNCTION public.normalize_ingredient_name(name text)
RETURNS text
LANGUAGE sql
IMMUTABLE
STRICT
SET search_path = pg_catalog
AS $$
    SELECT lower(btrim(regexp_replace(name, '[[:space:]]+', ' ', 'g')));
$$;

CREATE OR REPLACE FUNCTION public.recipe_ingredients_tsv(ingredients jsonb)
RETURNS tsvector
LANGUAGE sql
IMMUTABLE
SET search_path = pg_catalog
AS $$
    SELECT array_to_tsvector(ARRAY(
        SELECT DISTINCT public.normalize_ingredient_name(value ->> 'name') AS name
        FROM jsonb_each(
            CASE WHEN jsonb_typeof(ingredients) = 'object' THEN ingredients ELSE '{}'::jsonb END
        )
        WHERE jsonb_typeof(value -> 'name') = 'string'
            AND value ->> 'name' ~ '[^[:space:]]'
    ));
$$;

CREATE TABLE IF NOT EXISTS public.recipes (
    -- Automatic PRIMARY KEY index used by recipe detail, update, and delete queries with `WHERE id = :recipeId`
    id uuid PRIMARY KEY,
    language varchar(3) NOT NULL REFERENCES public.languages(code),
    title varchar(60) NOT NULL,
    description text NOT NULL DEFAULT '',
    side_notes text NOT NULL DEFAULT '',
    difficulty smallint NOT NULL DEFAULT 1 CHECK (difficulty BETWEEN 1 AND 5),
    portions smallint NOT NULL DEFAULT 1 CONSTRAINT recipes_portions_positive CHECK (portions > 0),
    cook_time varchar(20) NOT NULL DEFAULT '0',
    times_made integer NOT NULL DEFAULT 0,
    created_date timestamp with time zone NOT NULL DEFAULT now(),
    user_name varchar(60) NOT NULL,
    is_private boolean NOT NULL DEFAULT false,
    -- Used to reject stale recipe replacements.
    version bigint NOT NULL DEFAULT 1,
    content jsonb NOT NULL DEFAULT
        '{
            "imageIds": [],
            "ingredients": {},
            "instructions": {},
            "ingredientsOrder": [],
            "instructionsOrder": [],
            "heroImagesOrder": []
        }'::jsonb
        CONSTRAINT recipes_content_shape CHECK (
            jsonb_typeof(content) = 'object'
            AND (jsonb_typeof(content -> 'imageIds') = 'array') IS TRUE
            AND (jsonb_typeof(content -> 'ingredients') = 'object') IS TRUE
            AND (jsonb_typeof(content -> 'instructions') = 'object') IS TRUE
            AND (jsonb_typeof(content -> 'ingredientsOrder') = 'array') IS TRUE
            AND (jsonb_typeof(content -> 'instructionsOrder') = 'array') IS TRUE
            AND (jsonb_typeof(content -> 'heroImagesOrder') = 'array') IS TRUE
        ),

    ts_ingredients tsvector NOT NULL,

    user_id uuid NOT NULL REFERENCES app_auth.users(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);


-- Tracks temporary uploads and permanently retires keys claimed for deletion.
-- No foreign key to recipes because deletions must survive removal of their recipe.
CREATE TABLE IF NOT EXISTS public.recipe_image_cleanup (
    recipe_id uuid NOT NULL,
    user_id uuid NOT NULL,
    image_id text NOT NULL,
    status text NOT NULL DEFAULT 'REMOVED' CHECK (status IN ('PENDING', 'REMOVED', 'DELETED')),
    next_attempt_at timestamptz NOT NULL DEFAULT (clock_timestamp() + interval '15 minutes'),
    deleted_at timestamptz,
    CHECK ((status = 'DELETED') = (deleted_at IS NOT NULL)),
    PRIMARY KEY (user_id, recipe_id, image_id)
);

CREATE INDEX IF NOT EXISTS recipe_image_cleanup_pending_idx
    ON public.recipe_image_cleanup (next_attempt_at, recipe_id, image_id)
    WHERE deleted_at IS NULL;

CREATE OR REPLACE FUNCTION public.queue_recipe_image_cleanup()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $$
DECLARE
    remaining_images jsonb := '[]'::jsonb;
BEGIN
    IF TG_OP = 'UPDATE' THEN
        remaining_images := NEW.content -> 'imageIds';
    END IF;

    INSERT INTO public.recipe_image_cleanup (recipe_id, user_id, image_id)
    SELECT OLD.id, OLD.user_id, previous_image.id
    FROM jsonb_array_elements_text(OLD.content -> 'imageIds') AS previous_image(id)
    WHERE previous_image.id IS NOT NULL
        AND NOT (remaining_images ? previous_image.id)
    ON CONFLICT (user_id, recipe_id, image_id) DO UPDATE
        SET status = 'REMOVED', next_attempt_at = EXCLUDED.next_attempt_at
        WHERE recipe_image_cleanup.status = 'PENDING';

    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER recipes_queue_image_cleanup
    AFTER UPDATE OF content OR DELETE ON public.recipes
    FOR EACH ROW EXECUTE FUNCTION public.queue_recipe_image_cleanup();

-- Supports filtering recipes with `WHERE ts_ingredients @@ :query`
CREATE INDEX IF NOT EXISTS recipes_ts_ingredients_idx
    ON public.recipes USING gin (ts_ingredients);

CREATE TABLE IF NOT EXISTS public.ingredients (
    language varchar(3) NOT NULL REFERENCES public.languages(code),
    name text NOT NULL,
    is_seed boolean NOT NULL DEFAULT false,
    PRIMARY KEY (language, name)
);

-- Supports nearest-name lookups with `ORDER BY name <-> :term LIMIT :limit`
CREATE INDEX IF NOT EXISTS ingredients_name_trgm_idx
    ON public.ingredients USING gist (language, name gist_trgm_ops);

CREATE INDEX IF NOT EXISTS ingredients_seed_name_trgm_idx
    ON public.ingredients USING gist (language, name gist_trgm_ops)
    WHERE is_seed;

-- Input is already normalized. Require letters on both sides of separators.
CREATE FUNCTION public.valid_catalog_name(lang text, term text)
RETURNS boolean LANGUAGE sql IMMUTABLE STRICT AS $$
    SELECT length(term) BETWEEN 2 AND 40
        AND array_length(string_to_array(term, ' '), 1) <= 4
        AND term ~ '^[[:alpha:]]+([ ''’-][[:alpha:]]+)*$'
        AND NOT (lang IN ('hr', 'bs', 'sr') AND term ~
            '^(čaša|čaše|šalica|šalice|žlica|žlice|žličica|žličice|kašika|kašičica|litra|litre|šaka|vrećica|limenka|boca|komad|paket|prstohvat|kg|g|ml|dl|l) ')
        AND NOT (lang = 'en' AND term ~
            '^(cups?|glass|glasses|spoonfuls?|teaspoons?|tablespoons?|tsp|tbsp|grams?|litres?|liters?|pinch|handful|bottles?|cans?|bags?|packets?|kg|g|ml|l) ')
$$;

-- An empty seed set permits a language to bootstrap. Never expand from user additions.
CREATE FUNCTION public.near_ingredient_seed(lang text, term text)
RETURNS boolean LANGUAGE sql STABLE STRICT AS $$
    SELECT coalesce((
        SELECT (name <-> term) <= 0.7::real
        FROM public.ingredients
        WHERE language = lang AND is_seed
        ORDER BY name <-> term LIMIT 1
    ), true)
$$;

-- Exact names need no expansion. Only compare original terms, never previous candidates.
CREATE FUNCTION public.ingredient_candidates(lang text, term text)
RETURNS text[] LANGUAGE sql STABLE AS $$
    SELECT CASE
        WHEN EXISTS (SELECT FROM public.ingredients WHERE language = lang AND name = term)
            THEN ARRAY[term]
        WHEN length(term) < 4 THEN ARRAY[]::text[]
        ELSE ARRAY(
            SELECT name FROM (
                SELECT name, name <-> term AS distance
                FROM public.ingredients
                WHERE language = lang AND length(name) >= 4
                ORDER BY distance, name LIMIT 3
            ) nearest WHERE distance <= 0.4::real
            ORDER BY distance, name
        )
    END
$$;

CREATE FUNCTION public.index_recipe_ingredients(lang text, items jsonb)
RETURNS tsvector LANGUAGE sql STABLE AS $$
    SELECT array_to_tsvector(ARRAY(
        SELECT DISTINCT candidate
        FROM unnest(tsvector_to_array(public.recipe_ingredients_tsv(items))) AS original(term)
        CROSS JOIN LATERAL unnest(array_prepend(term, public.ingredient_candidates(lang, term))) AS names(candidate)
    ))
$$;

CREATE FUNCTION public.catalog_recipe_ingredients()
RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE
    term text;
BEGIN
    IF NOT NEW.is_private THEN
        FOR term IN
            SELECT unnest(tsvector_to_array(public.recipe_ingredients_tsv(NEW.content -> 'ingredients')))
        LOOP
            IF public.valid_catalog_name(NEW.language, term)
                AND cardinality(public.ingredient_candidates(NEW.language, term)) = 0
                AND public.near_ingredient_seed(NEW.language, term)
            THEN
                INSERT INTO public.ingredients (language, name) VALUES (NEW.language, term)
                ON CONFLICT DO NOTHING;
            END IF;
        END LOOP;
    END IF;
    NEW.ts_ingredients := public.index_recipe_ingredients(NEW.language, NEW.content -> 'ingredients');
    RETURN NEW;
END;
$$;

CREATE TRIGGER recipes_catalog_ingredients
    BEFORE INSERT OR UPDATE OF content, language, is_private ON public.recipes
    FOR EACH ROW EXECUTE FUNCTION public.catalog_recipe_ingredients();

-- Skip concurrent edits. Their write trigger already indexed the new content.
CREATE FUNCTION public.refresh_recipe_ingredients()
RETURNS integer LANGUAGE plpgsql AS $$
DECLARE
    changed integer;
BEGIN
    IF NOT pg_try_advisory_xact_lock(72451, 1) THEN RETURN 0; END IF;
    WITH vectors AS MATERIALIZED (
        SELECT id, xmin AS revision, public.index_recipe_ingredients(language, content -> 'ingredients') AS value
        FROM public.recipes
    )
    UPDATE public.recipes AS r SET ts_ingredients = v.value
    FROM vectors AS v
    WHERE r.id = v.id AND r.xmin = v.revision AND r.ts_ingredients IS DISTINCT FROM v.value;
    GET DIAGNOSTICS changed = ROW_COUNT;
    RETURN changed;
END;
$$;

-- Supports recipe lookups by owner and alphabetical scans using `WHERE user_id = :userId ORDER BY title ASC, id ASC`, including private recipes
CREATE INDEX IF NOT EXISTS recipes_user_name_id_idx
    ON public.recipes(user_id, title ASC, id ASC);
-- Supports fuzzy title searches with `WHERE title %> :term` across public and owner-visible private recipes
CREATE INDEX IF NOT EXISTS recipes_name_trgm_idx
    ON public.recipes USING gin (title gin_trgm_ops);
-- Supports alphabetical scans of public recipes using `WHERE is_private = false ORDER BY title ASC, id ASC`
CREATE INDEX IF NOT EXISTS recipes_public_name_id_idx
    ON public.recipes(title ASC, id ASC)
    WHERE is_private = false;


CREATE TABLE IF NOT EXISTS public.parent_tags(
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL CHECK (name <> '' AND name = btrim(name))
);
CREATE UNIQUE INDEX IF NOT EXISTS parent_tags_lower_name_uidx
    ON public.parent_tags (lower(name));

CREATE TABLE IF NOT EXISTS public.tags(
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_tag_id uuid NOT NULL REFERENCES public.parent_tags(id),
    name text NOT NULL CHECK (name <> '' AND name = btrim(name))
);
-- A label is unique within its group.
CREATE UNIQUE INDEX IF NOT EXISTS tags_parent_lower_name_uidx
    ON public.tags (parent_tag_id, lower(name));


-- Default tag catalog for recipe editing and search.
INSERT INTO public.parent_tags (name)
VALUES ('Cuisine'), ('Course')
ON CONFLICT DO NOTHING;

INSERT INTO public.tags (parent_tag_id, name)
SELECT parent.id, entry.name
FROM (VALUES
    ('Cuisine', 'Afghan'), ('Cuisine', 'Albanian'), ('Cuisine', 'Algerian'),
    ('Cuisine', 'American'), ('Cuisine', 'Andorran'), ('Cuisine', 'Angolan'),
    ('Cuisine', 'Antiguan and Barbudan'), ('Cuisine', 'Argentine'), ('Cuisine', 'Armenian'),
    ('Cuisine', 'Australian'), ('Cuisine', 'Austrian'), ('Cuisine', 'Azerbaijani'),
    ('Cuisine', 'Bahamian'), ('Cuisine', 'Bahraini'), ('Cuisine', 'Bangladeshi'),
    ('Cuisine', 'Barbadian'), ('Cuisine', 'Basotho'), ('Cuisine', 'Belarusian'),
    ('Cuisine', 'Belgian'), ('Cuisine', 'Belizean'), ('Cuisine', 'Beninese'),
    ('Cuisine', 'Bhutanese'), ('Cuisine', 'Bissau-Guinean'), ('Cuisine', 'Bolivian'),
    ('Cuisine', 'Bosnian and Herzegovinian'), ('Cuisine', 'Botswanan'), ('Cuisine', 'Brazilian'),
    ('Cuisine', 'British'), ('Cuisine', 'Bruneian'), ('Cuisine', 'Bulgarian'),
    ('Cuisine', 'Burkinabè'), ('Cuisine', 'Burundian'), ('Cuisine', 'Cabo Verdean'),
    ('Cuisine', 'Cambodian'), ('Cuisine', 'Cameroonian'), ('Cuisine', 'Canadian'),
    ('Cuisine', 'Central African'), ('Cuisine', 'Chadian'), ('Cuisine', 'Chilean'),
    ('Cuisine', 'Chinese'), ('Cuisine', 'Colombian'), ('Cuisine', 'Comorian'),
    ('Cuisine', 'Congolese (DR Congo)'), ('Cuisine', 'Congolese (Republic of the Congo)'), ('Cuisine', 'Costa Rican'),
    ('Cuisine', 'Croatian'), ('Cuisine', 'Cuban'), ('Cuisine', 'Cypriot'),
    ('Cuisine', 'Czech'), ('Cuisine', 'Danish'), ('Cuisine', 'Djiboutian'),
    ('Cuisine', 'Dominican (Dominica)'), ('Cuisine', 'Dominican (Dominican Republic)'), ('Cuisine', 'Dutch'),
    ('Cuisine', 'Ecuadorian'), ('Cuisine', 'Egyptian'), ('Cuisine', 'Emirati'),
    ('Cuisine', 'Equatorial Guinean'), ('Cuisine', 'Eritrean'), ('Cuisine', 'Estonian'),
    ('Cuisine', 'Eswatini'), ('Cuisine', 'Ethiopian'), ('Cuisine', 'Fijian'),
    ('Cuisine', 'Filipino'), ('Cuisine', 'Finnish'), ('Cuisine', 'French'),
    ('Cuisine', 'Gabonese'), ('Cuisine', 'Gambian'), ('Cuisine', 'Georgian'),
    ('Cuisine', 'German'), ('Cuisine', 'Ghanaian'), ('Cuisine', 'Greek'),
    ('Cuisine', 'Grenadian'), ('Cuisine', 'Guatemalan'), ('Cuisine', 'Guinean'),
    ('Cuisine', 'Guyanese'), ('Cuisine', 'Haitian'), ('Cuisine', 'Honduran'),
    ('Cuisine', 'Hungarian'), ('Cuisine', 'I-Kiribati'), ('Cuisine', 'Icelandic'),
    ('Cuisine', 'Indian'), ('Cuisine', 'Indonesian'), ('Cuisine', 'Iranian'),
    ('Cuisine', 'Iraqi'), ('Cuisine', 'Irish'), ('Cuisine', 'Israeli'),
    ('Cuisine', 'Italian'), ('Cuisine', 'Ivorian'), ('Cuisine', 'Jamaican'),
    ('Cuisine', 'Japanese'), ('Cuisine', 'Jordanian'), ('Cuisine', 'Kazakh'),
    ('Cuisine', 'Kenyan'), ('Cuisine', 'Kittitian and Nevisian'), ('Cuisine', 'Korean'),
    ('Cuisine', 'Kuwaiti'), ('Cuisine', 'Kyrgyz'), ('Cuisine', 'Lao'),
    ('Cuisine', 'Latvian'), ('Cuisine', 'Lebanese'), ('Cuisine', 'Liberian'),
    ('Cuisine', 'Libyan'), ('Cuisine', 'Liechtensteiner'), ('Cuisine', 'Lithuanian'),
    ('Cuisine', 'Luxembourgish'), ('Cuisine', 'Malagasy'), ('Cuisine', 'Malawian'),
    ('Cuisine', 'Malaysian'), ('Cuisine', 'Maldivian'), ('Cuisine', 'Malian'),
    ('Cuisine', 'Maltese'), ('Cuisine', 'Marshallese'), ('Cuisine', 'Mauritanian'),
    ('Cuisine', 'Mauritian'), ('Cuisine', 'Mediterranean'), ('Cuisine', 'Mexican'),
    ('Cuisine', 'Micronesian'), ('Cuisine', 'Moldovan'), ('Cuisine', 'Mongolian'),
    ('Cuisine', 'Montenegrin'), ('Cuisine', 'Monégasque'), ('Cuisine', 'Moroccan'),
    ('Cuisine', 'Mozambican'), ('Cuisine', 'Myanmar'), ('Cuisine', 'Namibian'),
    ('Cuisine', 'Nauruan'), ('Cuisine', 'Nepalese'), ('Cuisine', 'New Zealand'),
    ('Cuisine', 'Ni-Vanuatu'), ('Cuisine', 'Nicaraguan'), ('Cuisine', 'Nigerian'),
    ('Cuisine', 'Nigerien'), ('Cuisine', 'North Korean'), ('Cuisine', 'North Macedonian'),
    ('Cuisine', 'Norwegian'), ('Cuisine', 'Omani'), ('Cuisine', 'Pakistani'),
    ('Cuisine', 'Palauan'), ('Cuisine', 'Palestinian'), ('Cuisine', 'Panamanian'),
    ('Cuisine', 'Papua New Guinean'), ('Cuisine', 'Paraguayan'), ('Cuisine', 'Peruvian'),
    ('Cuisine', 'Polish'), ('Cuisine', 'Portuguese'), ('Cuisine', 'Qatari'),
    ('Cuisine', 'Romanian'), ('Cuisine', 'Russian'), ('Cuisine', 'Rwandan'),
    ('Cuisine', 'Saint Lucian'), ('Cuisine', 'Salvadoran'), ('Cuisine', 'Sammarinese'),
    ('Cuisine', 'Samoan'), ('Cuisine', 'Saudi'), ('Cuisine', 'Senegalese'),
    ('Cuisine', 'Serbian'), ('Cuisine', 'Seychellois'), ('Cuisine', 'Sierra Leonean'),
    ('Cuisine', 'Singaporean'), ('Cuisine', 'Slovak'), ('Cuisine', 'Slovenian'),
    ('Cuisine', 'Solomon Islander'), ('Cuisine', 'Somali'), ('Cuisine', 'South African'),
    ('Cuisine', 'South Korean'), ('Cuisine', 'South Sudanese'), ('Cuisine', 'Spanish'),
    ('Cuisine', 'Sri Lankan'), ('Cuisine', 'Sudanese'), ('Cuisine', 'Surinamese'),
    ('Cuisine', 'Swedish'), ('Cuisine', 'Swiss'), ('Cuisine', 'Syrian'),
    ('Cuisine', 'São Toméan'), ('Cuisine', 'Tajik'), ('Cuisine', 'Tanzanian'),
    ('Cuisine', 'Thai'), ('Cuisine', 'Timorese'), ('Cuisine', 'Togolese'),
    ('Cuisine', 'Tongan'), ('Cuisine', 'Trinidadian and Tobagonian'), ('Cuisine', 'Tunisian'),
    ('Cuisine', 'Turkish'), ('Cuisine', 'Turkmen'), ('Cuisine', 'Tuvaluan'),
    ('Cuisine', 'Ugandan'), ('Cuisine', 'Ukrainian'), ('Cuisine', 'Uruguayan'),
    ('Cuisine', 'Uzbek'), ('Cuisine', 'Vatican'), ('Cuisine', 'Venezuelan'),
    ('Cuisine', 'Vietnamese'), ('Cuisine', 'Vincentian'), ('Cuisine', 'Yemeni'),
    ('Cuisine', 'Zambian'), ('Cuisine', 'Zimbabwean'),
    ('Course', 'Main dish'), ('Course', 'Side dish'), ('Course', 'Starter'), ('Course', 'Dessert')
) AS entry(parent_name, name)
JOIN public.parent_tags AS parent ON parent.name = entry.parent_name
ON CONFLICT DO NOTHING;

CREATE TABLE IF NOT EXISTS public.recipe_tags(
    recipe_id uuid NOT NULL REFERENCES public.recipes(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE,
    tag_id uuid NOT NULL REFERENCES public.tags(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE,

    -- Prevents duplicate assignments and supports lookups with `WHERE recipe_id = :recipeId`
    PRIMARY KEY (recipe_id, tag_id)
);
-- Supports filtering recipes with `WHERE tag_id = :tagId`
CREATE INDEX IF NOT EXISTS recipe_tags_tag_recipe_idx
    ON public.recipe_tags (tag_id, recipe_id);


CREATE TABLE IF NOT EXISTS public.recipe_likes(
    recipe_id uuid NOT NULL REFERENCES public.recipes(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE,
    user_id uuid NOT NULL REFERENCES app_auth.users(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE,
    created_at timestamp with time zone NOT NULL DEFAULT now(),

    -- Automatic composite PRIMARY KEY index used by liked-state and unlike queries with `WHERE recipe_id = :recipeId AND user_id = :userId`
    PRIMARY KEY (recipe_id, user_id)
);
-- Supports liked-recipe feed queries with `WHERE user_id = :userId ORDER BY created_at DESC, recipe_id DESC`
CREATE INDEX IF NOT EXISTS recipe_likes_user_created_idx
    ON public.recipe_likes(user_id, created_at DESC, recipe_id DESC);
