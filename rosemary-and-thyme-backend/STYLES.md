# Backend Style

## Kotlin and project layout

- Use `PascalCase` for types, `camelCase` for functions and properties, and
  `UPPER_SNAKE_CASE` for constants. Keep the existing package names under
  `rosemary_and_thyme`, including service packages such as `recipe_service`.
- Name Ktor configuration files for what they configure, such as `StatusPages.kt`,
  and route files for their group, such as `RecipeQueryRouting.kt`. Match an
  operation file to its main function, as in `putRecipe.kt`. Keep closely related
  operations and their file-private helpers together.
- Use four spaces for indentation, spaces around operators and after commas, and
  a space before a block. Use named arguments for DTO construction and calls with
  several similar parameters. Prefer explicit imports in new Kotlin files.
- Add KDoc to public entry points where it explains the contract. Document side
  effects, ownership requirements, or expected failures when they matter. Use
  `@param`, `@return`, and `@throws` for details callers need.

## Application modules and HTTP routes

- Install Ktor plugins and wire shared dependencies through `Application.configure…`
  extensions under `modules/`. Read settings from Ktor application configuration
  and declare environment-backed values in `src/main/resources/application.yaml`.
  See [ApplicationModules.kt](src/main/kotlin/modules/ApplicationModules.kt) and
  [module service setup](src/main/kotlin/modules/Service.kt).
- Group endpoints by domain using `Route` extensions under `routes/`. Recipe reads
  and writes have separate groups under `/recipe`. At the HTTP boundary, receive
  a typed body with `call.receive<T>()`, parse query and path parameters, resolve
  the caller, invoke the service, and send the status, headers, and response. Use
  `call.requireUuidPathParameter("id")` for UUID path parameters.
  See [RecipeRouting.kt](src/main/kotlin/routes/recipe/RecipeRouting.kt) and
  [PathParameters.kt](src/main/kotlin/routes/utils/PathParameters.kt).
- Put protected routes under `authenticate("auth-session")` and read the validated
  principal with `checkNotNull(call.principal<UserPrincipal>())`. For public recipe
  reads, resolve the optional session and pass a nullable principal to the service.
  Derive the actor from that principal. Apply ownership and visibility in the jOOQ
  query so a missing or inaccessible recipe can use the same not-found response.
  See [Authentication.kt](src/main/kotlin/modules/Authentication.kt) and
  [getRecipeById.kt](src/main/kotlin/services/recipe_service/getRecipeById.kt).
- For logout, use the session cookie from the authenticated request to identify
  the session row. Clear the cookie after deleting the matching row by token hash.
  See [AuthRouting.kt](src/main/kotlin/routes/auth/AuthRouting.kt) and
  [logoutUser.kt](src/main/kotlin/services/auth_service/logoutUser.kt).
- Put expected domain failures in `models/exceptions/` and map them in `StatusPages`
  to `application/problem+json` with a stable `problem/...` type. Throw
  `BadRequestException` for invalid HTTP input and use `check` or `checkNotNull`
  for internal invariants. See [StatusPages.kt](src/main/kotlin/modules/StatusPages.kt).

## Services and database access

- Implement domain operations as extension functions on the existing service
  classes under `services/<domain>_service/`. Call them through `Service.recipeService`,
  `Service.authService`, or the corresponding service. The `Service` object holds
  shared clients initialized by the application module. See
  [Service.kt](src/main/kotlin/services/Service.kt).
- Use `Service.dsl` and generated jOOQ tables and fields. Keep account data in
  `app_auth` and recipe data in `public`. Use `snake_case` for SQL identifiers and
  document the query an index supports. Change [db/schema.sql](db/schema.sql) first
  and regenerate bindings with `./gradlew jooqCodegen` against the updated PostgreSQL
  schema. The build writes generated sources under `build/generated-src/jooq/main`.
  Keep local fixture data in [docker/seed.sql](docker/seed.sql). See
  [build.gradle.kts](build.gradle.kts).
- Run blocking JDBC calls in `withContext(Dispatchers.IO)`. Keep each transaction
  inside one IO block and use `DSL.using(configuration)` from `transactionResult`
  for every statement and database helper in it. Synchronous helpers such as
  `createSession` accept the transaction's `DSLContext`. See
  [confirmPasswordReset.kt](src/main/kotlin/services/auth_service/confirmPasswordReset.kt).
- Put write preconditions in the database statement when state can change between
  reading and writing. Inspect the affected row count or a `returning(...)` result.
  `putRecipe` checks the version before verifying images and includes ID, owner,
  and expected version in the final update. Multi-step account changes use
  transactions and lock the relevant rows. See
  [putRecipe.kt](src/main/kotlin/services/recipe_service/putRecipe.kt) and
  [loginUser.kt](src/main/kotlin/services/auth_service/loginUser.kt).
- Keep R2 calls and email delivery outside JDBC transactions. Verify staged objects
  before saving a replacement, and clean up removed objects after the database
  write succeeds. Send email after the token or account state has been persisted.
  Use the existing `S3Service`, `EmailService`, and `CryptoService` helpers for
  object keys, delivery, and cryptographic operations. See
  [putRecipe.kt](src/main/kotlin/services/recipe_service/putRecipe.kt) and
  [AuthRouting.kt](src/main/kotlin/routes/auth/AuthRouting.kt).

## API models and recipe data

- Use `@Serializable` data classes for structured JSON bodies. Put `…Request`
  classes under `models/requests/` and response models under `models/responses/`
  or the corresponding model package, as with `UserDTO`. Map jOOQ data to a DTO
  before returning it. Use `UUID` for database and service identifiers and
  strings for IDs and timestamps on the wire. Preserve wire field names when
  renaming Kotlin properties, using `@SerialName` where needed. Ktor ignores unknown
  JSON input fields and omits explicit nulls from its JSON output. See
  [RecipeFeedItem.kt](src/main/kotlin/models/responses/RecipeFeedItem.kt) and
  [Serialization.kt](src/main/kotlin/modules/Serialization.kt).
- Keep recipe items in maps keyed by ID and preserve display order with separate
  ID lists. Use `RecipeContentDTO` and `serializeRecipeContent` or
  `deserializeRecipeContent` for the JSONB content column. Use `validateRecipe`
  for create and replace through [recipeWrite.kt](src/main/kotlin/services/recipe_service/recipeWrite.kt).
  Keep editable column mapping there so both operations enforce the same map keys, order lists, and image
  references. Give gallery photos and instruction photos distinct IDs. Stored content
  and write requests carry `imageIds`. The detail response exposes `images`, a map
  from those IDs to temporary URLs issued after checking the viewer's access. See
  [RecipeDTO.kt](src/main/kotlin/models/responses/RecipeDTO.kt),
  [validateRecipe.kt](src/main/kotlin/services/recipe_service/validateRecipe.kt), and
  [RecipeQueryRouting.kt](src/main/kotlin/routes/recipe/RecipeQueryRouting.kt).
- For recipe search, keep the same ordering and tie-breaker in the query and its
  cursor condition. Fetch `limit + 1` rows to detect another page, then return a
  JSON array and put the optional position in `X-Next-Cursor`. See
  [searchRecipes.kt](src/main/kotlin/services/recipe_service/searchRecipes.kt) and
  [recipeFeedCursor.kt](src/main/kotlin/services/recipe_service/recipeFeedCursor.kt).

## Tests

Put Kotlin tests in `src/test/kotlin/` and name them `…Test.kt`. Use `kotlin.test`
assertions and descriptive backtick test names. Use Ktor `testApplication` for
HTTP behavior and direct serialization tests for DTO contracts. Run `./gradlew test`
from this directory. See [ServerTest.kt](src/test/kotlin/ServerTest.kt) and
[RecipeCookTimeTest.kt](src/test/kotlin/RecipeCookTimeTest.kt).
