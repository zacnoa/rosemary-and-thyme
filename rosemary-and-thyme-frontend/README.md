# Rosemary & Thyme frontend

The Solid 2 application uses Vite, file-based routing, server-side rendering
and Tailwind. The Node server calls the [Ktor API](../rosemary-and-thyme-backend/README.md).
See [local development](../README.md#local-development) to start the database and API.

## Run locally

From this directory with Node.js 22+ and pnpm installed, run the following commands.

```sh
pnpm install --frozen-lockfile
export API_URL=http://localhost:8080
pnpm dev
```

Open `http://localhost:3000`. The server reads `API_URL` at runtime. The optional
`VITE_APP_NAME` is public and compiled into the client bundle through [env.ts](env.ts).

For a production build, run `pnpm build` and then `pnpm start` with `API_URL` set.
Serve the Node handler and `dist/client` from the same build. If a browser reports
HTML for a JavaScript module, check the requested asset in the Network panel.
A missing `/assets/` file should return 404. Check for stale HTML, an old Node
process or a proxy fallback serving the application page for asset requests.

## Routes and state

[App.tsx](src/App.tsx) wraps the router content in the notification provider and
a loading boundary. [Routes](src/routes/) select providers and handle loading,
errors and authentication. [Pages](src/pages/) contain the feature components.

| URL | Behavior |
| --- | --- |
| `/` and `/privacy-policy` | Landing page and privacy policy |
| `/auth` and `/auth/reset-password` | Sign in, register, verify email or reset a password |
| `/account` | Account settings, language and account management |
| `/dashboard` | Signed-in user's cookbook |
| `/recipes` | Search public recipes and the viewer's private recipes |
| `/recipes/new` | Start an unsaved recipe as a signed-in user |
| `/recipes/:id` and `/recipes/:id/edit` | View a recipe or edit it as its owner |
| `/api/ingredients` | Server proxy for ingredient suggestions |

[UserContext](src/pages/shared/user-context/userContext.tsx) supplies the viewer.
The [dock](src/pages/shared/dock-context/) exposes navigation and page actions.
[AuthFlow](src/pages/auth-page/authFlow.ts) handles form transitions and request
results. [submitAuth.ts](src/pages/auth-page/submitAuth.ts) handles authentication
requests. Server functions forward the relevant cookies to Kotlin. For Google
sign-in, the browser must be able to reach the API origin directly.

## Editing and saving

The [recipe page](src/pages/recipe-page/) shares layouts between the viewer and editor.
[RecipeContext](src/pages/recipe-page/recipeContext.tsx) supplies a store per recipe.

1. A new editor generates a UUID locally and starts at version zero. Leaving before
   the first save creates no recipe row.
2. [RecipeStore](src/pages/recipe-page/recipeStore.ts) exposes editing actions.
   Maps hold items by ID and separate arrays define their display order.
   [RecipeImageStore](src/pages/recipe-page/recipeImageStore.ts) manages preview URLs
   and keeps images referenced by another step.
3. [RecipeSave](src/pages/recipe-page/recipeSave.ts) validates a snapshot and
   [uploads new images](src/pages/recipe-page/uploadRecipeImages.ts) as PNGs
   using presigned URLs. Progress appears in the notification area.
4. [Server requests](src/pages/recipe-page/saveRecipe.ts) use POST for the first
   save and PUT with the latest version for subsequent saves. The saved snapshot
   excludes edits made while the request was running. A conflict leaves local
   edits intact. Preserve them before reloading the latest version.

## Finding recipes

[Search](src/pages/shared/searchEngine/) keeps filters in the URL. Changing criteria
starts a new result set. Loading more reuses the previous `X-Next-Cursor`.
The dashboard restricts results to the owner. The Liked filter on `/recipes`
requires a session. [Ingredient autocomplete](src/pages/shared/ingredientAutocomplete.tsx)
starts after three characters and cancels outdated requests. Free text is accepted.
See the [search contract](../rosemary-and-thyme-backend/README.md#recipe-search)
for required and optional ingredients, language, tags and ranking.

## Development checks

```sh
pnpm lint
pnpm exec tsc --noEmit
pnpm test run
pnpm build
```

Use the [E2E suite](../e2e/README.md) for cross-browser workflows.
Follow [STYLE.md](STYLE.md) for component conventions and [AGENTS.md](AGENTS.md)
for Solid 2 reactivity.

### Standalone authentication check

Start the local backend with its development seed and serve a fresh frontend production build. Set `CHROMIUM_BIN` to Chrome, Chromium, or Chrome Headless Shell, then set `AUTH_TEST_EMAIL` and `AUTH_TEST_PASSWORD` to a test account. Run `pnpm test:auth-browser`. Set `AUTH_TEST_ORIGIN` if the frontend uses a port other than 3000.
