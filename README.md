# Rosemary & Thyme

Rosemary & Thyme is, first and foremost, a digital notebook for your recipes, with a small social layer designed to help you discover new ones.

The goal is simple: make writing, organizing, finding, and reading your recipes as convenient as possible.

## What is it?

At the core of Rosemary & Thyme is the recipe editor. It is designed to let users quickly create, edit, find, and read their recipes without unnecessary distractions.

![Rosemary & Thyme Recipe Editor](assets/recipe.png)

![Rosemary & Thyme Recipe Editor](assets/recipe2.png)

Every user has their own account, with all of their recipes tied to it. This means their personal cookbook is available wherever they go.

![Rosemary & Thyme Recipe Editor](assets/dashboard.png)
Keeping your own recipes organized is, in my experience, about 60% of cooking. Another important part is finding new recipes to steal — or, perhaps more politely, *take inspiration from*. That's where the social aspect of the application comes in.

Users can search through any public recipe by name and discover recipes that closely match their query. If they find something they like, they can save it by liking it. Liked recipes remain available in the **Liked Recipes** section of their dashboard, making them easy to revisit later.

![Rosemary & Thyme Recipe Editor](assets/feed.png)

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

## Navigation

Go to rosemary-and-thyme-frontend for the frontend code.

Go to rosemary-and-thyme-backend for the backend code.

Go to recipe-vision for the code concerning image to recipe conversion.

## Local development

Install Docker with Compose, JDK 21, Node.js, pnpm, and OpenSSL. From the repository root:

```bash
pnpm --dir rosemary-and-thyme-frontend install --frozen-lockfile
pnpm --dir cloudfare-worker install --frozen-lockfile
cp .env.example .env
```

Fill in the development credentials in `.env` using Bash assignment syntax.
Then run `./dev up`. The app runs at `http://localhost:3000`, the Kotlin API at
`http://localhost:8080`, the Worker at `http://localhost:8787`, and pgAdmin at
`http://localhost:5050`.

Press Ctrl+C to stop the app, API, and Worker. Run `./dev down` to stop
PostgreSQL and pgAdmin. PostgreSQL keeps its development data in memory and
discards it when the container stops. Each start loads the schema and sample
data again. To reset a running database, restart the PostgreSQL container:

```bash
docker compose -f rosemary-and-thyme-backend/docker/docker-compose.yaml restart postgres
```

The sample accounts are `seed-ana@example.com` and `seed-marko@example.com`.
Both use the password `SeedRecipe!2026`. The seed includes public and private
recipes, a draft, and a like.

Wrangler uses a local R2 bucket. Add image fixtures with
`wrangler r2 object put --local` from the Worker project to test image reads.
The Kotlin API still presigns uploads to Cloudflare R2, so those uploads
will not appear in the local bucket.

## What's Next

* [x] **Recipe extraction from images** — Use an LLM to extract recipes from images and semantically format them into the structure expected by Rosemary & Thyme.
* [ ] **Recipe tags** — Add a tagging system to make organizing and searching through recipes easier.
* [ ] **Recipe forking** — Allow users to fork another user's recipe and create their own modified version while preserving its history.

The last one doesn't necessarily solve a major problem — I just think it's a neat idea.

Most recipes are, after all, variations of something that came before them. Given enough modifications, recipes can form surprisingly long family trees. Tracking those relationships digitally could make it possible to see how a recipe evolved and trace different versions back to their origins.
