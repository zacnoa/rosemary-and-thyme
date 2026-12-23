CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS pg_cron;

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

CREATE TABLE IF NOT EXISTS app_auth.email_verification_tokens(
    -- Automatic PRIMARY KEY index used by queries that update or delete a verification token with `WHERE id = :tokenId`
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    -- Automatic UNIQUE index used by email verification queries with `WHERE token_hash = :tokenHash`
    token_hash varchar(64) UNIQUE NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    expires_at timestamp with time zone NOT NULL DEFAULT (now() + INTERVAL '24' HOUR),
    used_at timestamp with time zone,

    user_id uuid NOT NULL REFERENCES app_auth.users(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);
-- Supports token invalidation queries with `WHERE user_id = :userId AND used_at IS NULL`
CREATE INDEX IF NOT EXISTS email_verification_tokens_user_id_idx
    ON app_auth.email_verification_tokens(user_id);
-- Supports expired-token cleanup queries with `WHERE expires_at < now()`
CREATE INDEX IF NOT EXISTS email_verification_tokens_expires_at_idx
    ON app_auth.email_verification_tokens(expires_at);

CREATE TABLE IF NOT EXISTS app_auth.password_reset_tokens(
    -- Automatic PRIMARY KEY index used by queries that update or delete a password-reset token with `WHERE id = :tokenId`
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    -- Automatic UNIQUE index used by password-reset confirmation queries with `WHERE token_hash = :tokenHash`
    token_hash varchar(64) UNIQUE NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    expires_at timestamp with time zone NOT NULL DEFAULT (now() + INTERVAL '1' HOUR),
    used_at timestamp with time zone,

    user_id uuid NOT NULL REFERENCES app_auth.users(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);
-- Supports token invalidation queries with `WHERE user_id = :userId AND used_at IS NULL`
CREATE INDEX IF NOT EXISTS password_reset_tokens_user_id_idx
    ON app_auth.password_reset_tokens(user_id);
-- Supports expired-token cleanup queries with `WHERE expires_at < now()`
CREATE INDEX IF NOT EXISTS password_reset_tokens_expires_at_idx
    ON app_auth.password_reset_tokens(expires_at);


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
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    is_draft boolean NOT NULL DEFAULT true,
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

    ts_ingredients tsvector GENERATED ALWAYS AS (
        public.recipe_ingredients_tsv(content -> 'ingredients')
    ) STORED,

    user_id uuid NOT NULL REFERENCES app_auth.users(id)
        ON UPDATE NO ACTION
        ON DELETE CASCADE
);


-- Holds pending R2 deletions and retains retired image IDs so they cannot be reused.
-- No foreign key to recipes because deletions must survive removal of their recipe.
CREATE TABLE IF NOT EXISTS public.recipe_image_cleanup (
    recipe_id uuid NOT NULL,
    user_id uuid NOT NULL,
    image_id text NOT NULL,
    next_attempt_at timestamptz NOT NULL DEFAULT (clock_timestamp() + interval '15 minutes'),
    deleted_at timestamptz,
    PRIMARY KEY (recipe_id, image_id)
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
    ON CONFLICT (recipe_id, image_id) DO NOTHING;

    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER recipes_queue_image_cleanup
    AFTER UPDATE OF content OR DELETE ON public.recipes
    FOR EACH ROW EXECUTE FUNCTION public.queue_recipe_image_cleanup();

-- Supports filtering recipes with `WHERE ts_ingredients @@ :query`
CREATE INDEX IF NOT EXISTS recipes_ts_ingredients_idx
    ON public.recipes USING gin (ts_ingredients);

CREATE MATERIALIZED VIEW IF NOT EXISTS public.ingredient_suggestions AS
SELECT word AS name
FROM ts_stat($query$
    SELECT ts_ingredients
    FROM public.recipes
    WHERE NOT is_draft AND NOT is_private
$query$);

-- Supports concurrent refresh of the suggestions view
CREATE UNIQUE INDEX IF NOT EXISTS ingredient_suggestions_name_uidx
    ON public.ingredient_suggestions (name);
-- Supports nearest-name lookups with `ORDER BY name <-> :term LIMIT :limit`
CREATE INDEX IF NOT EXISTS ingredient_suggestions_name_trgm_idx
    ON public.ingredient_suggestions USING gist (name gist_trgm_ops);

SELECT cron.schedule(
    'refresh-ingredient-suggestions',
    '*/5 * * * *',
    'REFRESH MATERIALIZED VIEW CONCURRENTLY public.ingredient_suggestions'
);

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
