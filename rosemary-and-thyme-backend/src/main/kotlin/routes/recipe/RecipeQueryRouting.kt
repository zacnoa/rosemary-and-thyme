package rosemary_and_thyme.routes.recipe

import io.ktor.http.HttpHeaders
import io.ktor.http.HttpStatusCode
import io.ktor.server.plugins.BadRequestException
import io.ktor.server.response.header
import io.ktor.server.response.respond
import io.ktor.server.routing.Route
import io.ktor.server.routing.get
import io.ktor.server.sessions.get
import io.ktor.server.sessions.sessions
import rosemary_and_thyme.models.auth.UserSession
import rosemary_and_thyme.models.exceptions.AuthenticationException
import rosemary_and_thyme.routes.utils.requireUuidPathParameter
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.requireLanguage
import rosemary_and_thyme.services.auth_service.authenticateSession
import rosemary_and_thyme.services.recipe_service.FilterConditions
import rosemary_and_thyme.services.recipe_service.IngredientMatchMode
import rosemary_and_thyme.services.recipe_service.RecipeFeedSort
import rosemary_and_thyme.services.recipe_service.getRecipeById
import rosemary_and_thyme.services.recipe_service.getRecipeTagGroups
import rosemary_and_thyme.services.recipe_service.parseRecipeTagIds
import rosemary_and_thyme.services.recipe_service.searchRecipes
import rosemary_and_thyme.services.recipe_service.suggestIngredients
import rosemary_and_thyme.services.s3_service.mediaAccessToken

/**
 * Registers recipe search and detail routes under `/recipe`.
 * Search resolves the session when present. The optional `ownOnly` parameter defaults to
 * `false`. When set to `true`, the route uses the authenticated viewer's ID as the owner
 * filter and returns HTTP 401 if there is no authenticated viewer.
 * With `likedOnly=true`, search requires a session and returns recipes liked by the viewer.
 * Search accepts up to ten combined `ingredient` and `optionalIngredient` values
 * of up to 100 characters each. Optional matches rank ahead of other eligible recipes.
 * Each parameter is one full name. The optional `ingredientMatch` parameter accepts `all`
 * (default) or `any`. Fuzzy alternatives for one name are ORed in either mode.
 * Repeated `tag` IDs match any selected tag within each group and require every selected group.
 * Search returns a page as a JSON array and sends the next cursor in `X-Next-Cursor`.
 * Each search image URL carries a JWT scoped to that image.
 * The detail route checks recipe visibility before issuing image-scoped Worker URLs.
 */
fun Route.recipeQueryingRoutes() {
    get("/tags") {
        call.respond(Service.recipeService.getRecipeTagGroups())
    }
    get("/ingredients") {
        val params = call.request.queryParameters
        val language = params["language"] ?: throw BadRequestException("language is required")
        val query = params["q"]?.trim().orEmpty()
        if (query.length !in 3..100 || '\u0000' in query) {
            throw BadRequestException("q must contain 3 to 100 characters")
        }
        val limit = params["limit"]?.let {
            it.toIntOrNull()?.takeIf { value -> value in 1..5 }
                ?: throw BadRequestException("limit must be between 1 and 5")
        } ?: 5
        requireLanguage(language)
        call.respond(Service.recipeService.suggestIngredients(query, language, limit))
    }
    get("/search") {
        val params = call.request.queryParameters
        val query = params["q"]?.trim().orEmpty()
        if (query.length > 100) {
            throw BadRequestException("q must contain at most 100 characters")
        }

        val limit = params["limit"]?.let {
            it.toIntOrNull()?.takeIf { value -> value in 1..50 }
                ?: throw BadRequestException("limit must be between 1 and 50")
        } ?: 20

        val difficulty = params["difficulty"]?.takeIf { it.isNotEmpty() }?.let {
            it.toShortOrNull()?.takeIf { value -> value in 1..5 }
                ?: throw BadRequestException("difficulty must be between 1 and 5")
        }
        val sort = params["sort"]?.let { parameter ->
            RecipeFeedSort.entries.firstOrNull { it.parameter == parameter }
                ?: throw BadRequestException("Invalid recipe sort")
        } ?: RecipeFeedSort.MOST_LIKED

        val ingredients = params.getAll("ingredient").orEmpty().map(String::trim)
        val optionalIngredients = params.getAll("optionalIngredient").orEmpty().map(String::trim)
        val allIngredients = ingredients + optionalIngredients
        if (allIngredients.size > 10 || allIngredients.any { it.isEmpty() || it.length > 100 || '\u0000' in it }) {
            throw BadRequestException("Supply at most 10 ingredient names of 1 to 100 characters each")
        }
        val ingredientMatch = params["ingredientMatch"]?.let { parameter ->
            IngredientMatchMode.entries.firstOrNull { it.parameter == parameter }
                ?: throw BadRequestException("ingredientMatch must be all or any")
        } ?: IngredientMatchMode.ALL

        val ownOnly = params["ownOnly"]?.let {
            it.toBooleanStrictOrNull()
                ?: throw BadRequestException("ownOnly must be true or false")
        } ?: false

        val likedOnly = params["likedOnly"]?.let {
            it.toBooleanStrictOrNull()
                ?: throw BadRequestException("likedOnly must be true or false")
        } ?: false

        val userPrincipal = call.sessions.get<UserSession>()?.let { session ->
            Service.authService.authenticateSession(session.cookie)
        }

        if (ownOnly && userPrincipal == null) {
            throw AuthenticationException("Sign in to search your own recipes")
        }

        if (likedOnly && userPrincipal == null) {
            throw AuthenticationException("Sign in to search liked recipes")
        }

        val language = params["language"]
        if (language != null) requireLanguage(language)
        val filters = FilterConditions(
            language = language,
            ownerId = userPrincipal?.id.takeIf { ownOnly },
            likedOnly = likedOnly,
            difficulty = difficulty,
            ingredients = ingredients,
            ingredientMatch = ingredientMatch,
            optionalIngredients = optionalIngredients,
            tagIds = parseRecipeTagIds(params.getAll("tag").orEmpty())
        )
        val page = Service.recipeService.searchRecipes(
            query = query,
            limit = limit,
            cursorToken = params["cursor"],
            userPrincipal = userPrincipal,
            filters = filters,
            sort = sort
        )

        val workerBaseUrl = call.application.environment.config
            .property("recipeMedia.workerBaseUrl").getString().trimEnd('/')
        val items = page.items.map { item ->
            val imageId = item.imageId ?: return@map item

            val mediaAccessToken = Service.s3Service.mediaAccessToken(
                workerBaseUrl = workerBaseUrl,
                userId = item.userId,
                recipeId = item.recipeId,
                imageId = imageId
            )

            item.copy(
                imageUrl = mediaAccessToken
            )
        }

        call.response.header(HttpHeaders.CacheControl, "private, no-store")
        page.nextCursor?.let { call.response.header("X-Next-Cursor", it) }
        call.respond(status = HttpStatusCode.OK, items)
    }
    // Returns a recipe identified by a UUID path parameter.
    get("/{id}") {
        val recipeId = call.requireUuidPathParameter("id")

        val workerBaseUrl = call.application.environment.config
            .property("recipeMedia.workerBaseUrl").getString().trimEnd('/')
        val userPrincipal = call.sessions.get<UserSession>()?.let { session ->
            Service.authService.authenticateSession(session.cookie)
        }

        val recipe = Service.recipeService.getRecipeById(recipeId, userPrincipal)
        // Replace placeholder image IDs with image-scoped Worker URLs.
        val recipeWithUrls = recipe.copy(
            images = recipe.images.keys.associateWith { id ->
                Service.s3Service.mediaAccessToken(
                    workerBaseUrl = workerBaseUrl,
                    recipeId = recipeId.toString(),
                    userId = recipe.userId,
                    imageId = id
                )
            }
        )

        call.response.header(HttpHeaders.CacheControl, "private, no-store")
        call.respond(status = HttpStatusCode.OK, message = recipeWithUrls)
    }
}
