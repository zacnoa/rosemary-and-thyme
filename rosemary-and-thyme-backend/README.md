# backend

Follow [STYLES.md](STYLES.md) for backend code conventions.

This project was created using the [Ktor Project Generator](https://start.ktor.io).

Here are some useful links to get you started:
 * [Ktor Documentation](https://ktor.io/docs/home.html)
 * [Ktor GitHub page](https://github.com/ktorio/ktor)
 * [Ktor Slack chat](https://app.slack.com/client/T09229ZC6/C0A974TJ9). [Request an invite](https://surveys.jetbrains.com/s3/kotlin-slack-sign-up).


## Features
Here's a list of features included in this project:

| Name | Description |
|------|-------------|
| Recipe search | Fuzzy title search with cursor pagination and signed image URLs |

## Database setup

Initialize PostgreSQL with `db/schema.sql` followed by [the starter ingredient catalog](db/ingredients/README.md) in `db/ingredients/catalog.sql`. The local Docker setup then loads `docker/seed.sql`. The development Compose service stores PostgreSQL data in a temporary filesystem that is recreated with the container. Regenerate jOOQ bindings with `./gradlew jooqCodegen` against the initialized database.

## Database calls and coroutines

The backend uses blocking jOOQ/JDBC calls through a HikariCP connection pool. Suspend service functions run their database work in `withContext(Dispatchers.IO)`, so a waiting JDBC call does not occupy a request-processing thread. A database transaction stays inside one IO block. Operations that also call R2 keep those suspend calls outside the JDBC block.

Synchronous database helpers such as `createSession` and `requestEmailVerification` run inside their caller's IO-backed transaction; the OIDC callback moves its standalone `createSession` call to IO. The scheduled account cleanup already runs on IO. Switching dispatchers does not make JDBC non-blocking or increase the connection pool's capacity: database concurrency is still limited by the HikariCP pool and PostgreSQL.

## Recipe search

`GET /recipe/search?q=lasagna&limit=20` returns a JSON array of `RecipeFeedItem` objects. It matches published recipe titles using PostgreSQL's `pg_trgm` word-similarity operator `<%`. The default sort is like count, then recipe ID, both descending.

| Query parameter | Rules |
|-----------------|-------|
| `q` | Optional. A trimmed title search term of up to 100 characters. Omit it to browse. |
| `limit` | Optional. An integer from 1 to 50. The default is 20. |
| `ownOnly` | Optional. Accepts `true` or `false` and defaults to `false`. With `true`, search only recipes owned by the authenticated viewer. |
| `likedOnly` | Optional. Accepts `true` or `false` and defaults to `false`. With `true`, returns only recipes liked by the authenticated viewer. Guests receive `401 Unauthorized`. |
| `sort` | Optional. Supports `most-liked` (default), `most-made`, and `most-recent`. |
| `difficulty` | Optional. Exact difficulty from 1 to 5. |
| `ingredient`, `optionalIngredient` | Repeated full names with up to 100 characters each and a combined limit of 10. Optional matches rank ahead when both filters are supplied. With only optional ingredients, a match to any of them qualifies. |
| `ingredientMatch` | Optional. Use `all` (default) or `any` for repeated `ingredient` values. |
| `cursor` | Optional. Send the previous response's `X-Next-Cursor` with the same sort and filters. |

Guests see public recipes. A valid session also lets the viewer see their own private recipes. Invalid parameters return `400 Bad Request`.

`GET /recipe/search?q=lasagna&ownOnly=true` returns the viewer's published public and private recipes that match the search term. It returns `401 Unauthorized` when the viewer has no valid session.

The response includes `X-Next-Cursor` only when there is another page. The cursor is a Base64URL position, and the query uses the current like counts on each request. If those counts change between requests, recipes can move between pages.

### Recipe tags

`GET /recipe/tags` returns an array of groups with `id`, `name`, and `tags`. Each tag has its own `id` and `name`. Groups and tags come from `parent_tags` and `tags`. The development seed includes Cuisine and Course groups.

Pass repeated `tag` UUID parameters to `GET /recipe/search` to filter by tags. Selected tags in the same group are alternatives. A result must match at least one selected tag in every selected group. Tag filtering also applies to subsequent pages.

`GET /recipe/{id}` returns assigned tags as `tags`. An authenticated owner can send `tagIds` with `PUT /recipe/{id}` to replace the assignments in the same transaction as the versioned recipe update. Omit the field to preserve assignments or send an empty array to clear them. Search and update requests accept up to 50 tag IDs.

### Recipe images

Search uses the first entry in `heroImagesOrder` for `imageId` and `imageUrl`. Cards without gallery images have no cover. In `GET /recipe/{id}`, the `images` object maps each image ID to its own signed Worker URL:

```json
{
  "images": {
    "74668f2a-45f0-4328-9f7d-1d234567890a": "https://rosemary-and-thyme.com/recipe-images/{userId}/{recipeId}/74668f2a-45f0-4328-9f7d-1d234567890a?token={jwt}"
  }
}
```

Image IDs are the stable references used by `heroImagesOrder` and `instructions[id].images`. Give gallery photos and instruction photos distinct IDs. A create or replace request with the same ID in both places receives `400 Bad Request` with problem type `problem/invalid-recipe`. Stored recipe content and recipe write requests use an `imageIds` array. Set `RECIPE_MEDIA_WORKER_URL` to the Worker's HTTPS origin. It defaults to `https://rosemary-and-thyme.com`.

Both search and detail URLs have the path `/recipe-images/{userId}/{recipeId}/{imageId}?token=…`. Each token expires after 15 minutes and contains `userId`, `recipeId`, and `imageId`. The Worker verifies the RS256 signature, issuer `rosemary_and_thyme`, audience `rosemary_and_thyme_worker`, expiration, and exact match of all three claims to the path before reading the image. The detail endpoint checks recipe visibility before issuing URLs. A private recipe is visible only to its authenticated owner; other viewers receive `404 Not Found`. The detail endpoint no longer issues a media cookie. Exclude the `token` query parameter from request logs.

## Content languages

`GET /languages` returns the supported language codes, English names and native names.
`PATCH /user/language` accepts `{"language":"hr"}` or `{"language":null}` for automatic selection.
New recipes default to the account preference, then the browser language, then English.
POST and PUT require a supported `language` code. Recipe detail and feed responses include this code.
`GET /recipe/search?language=hr` limits recipes and free-text ingredient matching to Croatian. Omit the parameter to search all languages.

## Recipe image uploads

`POST /recipe/{id}/images/presign` accepts the complete intended `imageIds` set and an `imageSizes` map containing the exact byte size of each new file. The ID may be new. For an existing recipe the authenticated user must be its owner. The request can contain at most 20 image IDs.

The limit applies to the images retained after saving. Removed images can temporarily coexist with their replacements in R2. To upload an image again after removal, use a new image ID.

```json
{
  "imageIds": ["74668f2a-45f0-4328-9f7d-1d234567890a"],
  "imageSizes": {"74668f2a-45f0-4328-9f7d-1d234567890a": 2097152}
}
```

The response contains an upload grant for each image not already in R2. Each grant includes `imageId`, `uploadUrl`, and `headers`. Send the raw PNG file as the body of a `PUT` to `uploadUrl`, using the returned `Content-Type: image/png` and `If-None-Match: *` headers. The browser sets `Content-Length` from the file body. Other HTTP clients must send the same content length that was declared in `imageSizes`.

Each URL expires after ten minutes and signs the exact file size, which must be between one byte and 10 MiB. The `If-None-Match` condition rejects writes while an object already exists at that key. If the object is deleted before the URL expires, the URL can create it again. Configure the R2 bucket's CORS rule to allow `PUT`, `Content-Type`, and `If-None-Match` from the application's origin.

`POST /recipe` accepts the full recipe, a client-generated UUID in `id`, optional `isPrivate` (default false) and `tagIds` (default empty). Upload images using the same ID before submitting. The server verifies uploads and saves the recipe and tags atomically. Success returns `201 Created` with `{"recipeId":"…","version":1}`. An existing ID returns `409 Conflict`.

## Recipe updates

`POST /recipe` and `PUT /recipe/{id}` require `cookTime` as a string of up to 20 characters, such as `"45m"` or `"2h 30m"`. Recipe detail and search results return the saved text as `cookTime`. Portions default to one and must be positive. The backend writes all six recipe content keys, including empty collections. Missing ingredient and instruction order lists default to the corresponding map keys.

`GET /recipe/{id}` includes the recipe's current `version`. Send that value as a required field in the JSON body of `PUT /recipe/{id}`. A successful replacement increments the version and returns `200 OK` with `{"version":2}`.

A stale version returns `409 Conflict` with problem type `problem/recipe-version-conflict` before checking images in R2. The final database update also checks the version atomically, so a conflicting save that occurs during image verification is rejected before deleting any images. Reload the recipe before submitting another replacement.

`PATCH /recipe/{id}/private` also increments the edit version because replacements include the privacy flag. Likes and the made counter do not change it.

## Recipe interactions and deletion

Only public recipes can receive likes, and owners cannot like their own recipes. The made counter can be incremented for a public recipe or the authenticated owner's private recipe.

`DELETE /recipe/{id}` checks ownership and deletes the recipe. PostgreSQL queues image deletions in the same transaction when a recipe is updated, deleted, or removed by account deletion. The backend starts R2 cleanup after the upload URLs have expired and retries failures. Presigning tracks unsaved images as `PENDING` for 24 hours. Saving consumes these entries in the recipe transaction. Removed images have a 15-minute grace period. Cleanup marks expired uploads `REMOVED` before contacting R2 and records `DELETED` after successful deletion. Retired keys cannot be reused.

`POST /user/delete` schedules account deletion after 30 days, and `DELETE /user/delete` cancels the request. Both return `200 OK` after the database update succeeds.

## Google sign-in and linking

Google sign-in looks up the verified Google subject. An existing account with the same email can link Google by signing in first and submitting `POST /auth/google/link` from the signed-in browser. The linking callback checks that the Google email matches the account's verified email. Both flows use the same authorized redirect URI, `/oidc/google/callback` on the backend's public origin.

## Email verification

`POST /auth/register` returns `emailSent`. A login with valid credentials and an unverified email returns 403 so the client can resume verification.

| Endpoint | JSON body |
| --- | --- |
| `POST /auth/verify-email` | `{"email":"user@example.com","code":"012345"}` |
| `POST /auth/verify-email/resend` | `{"email":"user@example.com"}` |

The six-digit code expires after five minutes. Confirmation consumes it and starts a session. Resending replaces the code and returns the same response for unknown and verified addresses.

## Password reset

Each new link replaces the previous link and expires after 30 minutes. Confirmation verifies the email, consumes both token types and revokes existing sessions. Sign in with the new password.

`POST /auth/password-reset/request` returns `200 OK` with the same message for a missing account, a reset email accepted by the provider, or an email delivery failure. Invalid request bodies and invalid email input still receive their normal error responses. The authenticated `/user/password-reset/request` route retains its delivery error response.

## Logout

`POST /auth/logout` requires an active `user_session` cookie. It deletes the session represented by that cookie and returns `200 OK` with a confirmation message and a `Set-Cookie` header that clears the cookie. The user's other sessions remain active.

## Building & Running
To build or run the project, use one of the following tasks:


| Task | Description |
|------|-------------|
| `./gradlew test`    | Run the tests     |
| `./gradlew build`   | Build the project |
| `./gradlew run`     | Run the server    |

If the server starts successfully, you'll see the following output:
```
2024-12-04 14:32:45.584 [main] INFO  Application - Application started in 0.303 seconds.
2024-12-04 14:32:45.682 [main] INFO  Application - Responding at http://0.0.0.0:8080
```

### Ingredient suggestions and indexing

`GET /recipe/ingredients?q=raj&language=hr&limit=5` returns up to five JSON objects with a `name`.
Supply 3–100 characters and a supported language. Four or more characters enable fuzzy suggestions.
Exact names and prefixes rank first. Free-text searches keep the original normalized term and
can include one nearest alternative for an unknown name.

Public writes extend the language catalog only for unmatched terms that pass the [seed and name checks](db/ingredients/README.md#automatic-additions). Private recipes use the
same index without publishing names. The scheduler calls `public.refresh_recipe_ingredients()`
on startup and every 24 hours. It only updates changed vectors and leaves recipe versions unchanged.
Run `src/test/sql/ingredients.sql` against a freshly seeded test database to check this workflow.
