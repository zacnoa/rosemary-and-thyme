# Rosemary & Thyme

Rosemary & Thyme is, first and foremost, a digital notebook for your recipes, with a small social layer designed to help you discover new ones.

The goal is simple: make writing, organizing, finding, and reading your recipes as convenient as possible.

## What is it?

At the core of Rosemary & Thyme is the recipe editor. It is designed to let users quickly create, edit, find, and read their recipes without unnecessary distractions.

![Rosemary & Thyme Recipe Editor](assets/recipe.png)

![Rosemary & Thyme Recipe Editor](assets/recipe2.png)

Every user has their own account, with all of their recipes tied to it. This means their personal cookbook is available wherever they go.

![Rosemary & Thyme Dashboard](assets/dashboard.png)

Keeping your own recipes organized is, in my experience, about 60% of cooking. Another important part is finding new recipes to steal — or, perhaps more politely, *take inspiration from*. That's where the social aspect of the application comes in.

Users can search through any public recipe by name and discover recipes that closely match their query. If they find something they like, they can save it by liking it. Signed-in users can revisit these recipes with the **Liked** filter in search.

![Rosemary & Thyme Recipe search](assets/feed.png)

Search by language, difficulty and tags, or enter ingredients you have on hand. You can require all or any of them and give preference to recipes with additional ingredients.

Recipes can also be marked as private, allowing users to decide which parts of their cookbook they want to share.

The social side of Rosemary & Thyme is intentionally kept simple. It isn't supposed to distract from the main purpose of the application: **cultivating your own personal cookbook**.

The intended workflow is therefore fairly simple:

1. Write down and maintain your own recipes.
2. Search for new recipes when you need inspiration.
3. Like recipes you enjoyed so you can easily find them again.
4. If you want to change something, create your own version.

## Motivation

Most recipe websites are primarily blogs, where the actual recipe often occupies only a small portion of the page. At the same time, I haven't found many recipe applications whose UX for actually managing a personal collection of recipes I particularly enjoy.

So I decided to build one.

Rosemary & Thyme is my attempt at creating a recipe application centered around the recipe itself rather than everything surrounding it.

The name **Rosemary & Thyme** comes from the former name of Dandelion's cabaret in *The Witcher 3: Wild Hunt*.

## Repository guide

| Area | Start here |
| --- | --- |
| System design | [Architecture, endpoints and workflows](diagram.md) |
| Solid frontend | [Routes, editor and server functions](rosemary-and-thyme-frontend/README.md) |
| Ktor API | [Configuration, database and HTTP contracts](rosemary-and-thyme-backend/README.md) |
| Ingredient matching | [Seed sources, additions and catalog reset](rosemary-and-thyme-backend/db/ingredients/README.md) |
| Cloudflare Worker | [Image requests](cloudfare-worker/src/index.ts) and [bindings](cloudfare-worker/wrangler.jsonc) |
| Functional tests | [Isolated PostgreSQL and browser tests](e2e/README.md) |
| Image extraction | [Recipe Vision](recipe-vision/README.md) |

## Local development

For a repeatable check without production credentials, follow the [E2E guide](e2e/README.md).
The runner builds both applications, starts local substitutes for external services and
removes its temporary database on exit.

For interactive development, install Docker Compose, JDK 21, Node.js 22+ and pnpm.
Run the following commands from the repository root in separate terminals.

### 1. Start PostgreSQL

```sh
docker compose -f rosemary-and-thyme-backend/docker/docker-compose.yaml up -d --wait
```

**We use `tmpfs` in development to make testing repeatable.** Each time the
PostgreSQL container starts, it loads the current schema, ingredient catalog
and demo data into an empty database. Stopping or restarting the container
discards local changes.

PostgreSQL listens on port 5432 and pgAdmin on port 5050.
The demo accounts `seed-ana@example.com` and `seed-marko@example.com` both use
`SeedRecipe!2026`. Keep this setup local.

### 2. Run the API

Export the [backend environment variables](rosemary-and-thyme-backend/README.md#configuration)
in this terminal first. The default database connection matches Compose.

```sh
cd rosemary-and-thyme-backend
export FRONTEND_URL=http://localhost:3000
./gradlew jooqCodegen
./gradlew run
```

Check `http://localhost:8080/languages` to confirm the API can read the database.

### 3. Run the frontend

```sh
cd rosemary-and-thyme-frontend
pnpm install --frozen-lockfile
export API_URL=http://localhost:8080
pnpm dev
```

Open `http://localhost:3000`. Use the same hostname across authentication redirects.

### 4. Configure image reads

For local Worker development, set `JWT_PUBLIC_KEY` to the matching SPKI public
key in PEM format in the Worker environment. The checked-in value is a placeholder.
Set `RECIPE_MEDIA_WORKER_URL=http://localhost:8787` before starting the API.

```sh
cd cloudfare-worker
pnpm install --frozen-lockfile
pnpm dev
```

Wrangler uses local R2 storage by default. The API signs uploads for its configured
S3 endpoint. A file uploaded to remote R2 will only appear through a Worker reading
that same bucket. Use local fixtures for local Worker reads or point the API at a
development Worker backed by the upload bucket.

## Roadmap

Recipe forking would let users adapt an existing recipe while preserving a link
to its original author and the history of earlier versions.
