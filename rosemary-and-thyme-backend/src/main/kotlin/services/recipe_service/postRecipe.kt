package rosemary_and_thyme.services.recipe_service

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.models.exceptions.BadRecipeFormat
import rosemary_and_thyme.models.exceptions.RecipeVersionConflict
import rosemary_and_thyme.models.requests.PostRecipeRequest
import rosemary_and_thyme.models.responses.PostRecipeResponse
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.requireLanguage
import rosemary_and_thyme.services.s3_service.verifyUploadedRecipeImages
import java.util.UUID

suspend fun RecipeService.postRecipe(
    request: PostRecipeRequest,
    userPrincipal: UserPrincipal,
): PostRecipeResponse {

    requireLanguage(request.language)
    val errorMessages = validateRecipe(request)
    if (errorMessages.isNotEmpty()) {
        throw BadRecipeFormat(message = errorMessages.joinToString(separator = "\n"))
    }

    val recipeId = runCatching { UUID.fromString(request.id) }.getOrNull()
    if (recipeId == null || !recipeId.toString().equals(request.id, ignoreCase = true)) {
        throw BadRecipeFormat("Invalid recipe ID")
    }
    val tagIds = parseRecipeTagIds(request.tagIds)
    withContext(Dispatchers.IO) {
        if (Service.dsl.fetchExists(RECIPES, RECIPES.ID.eq(recipeId))) {
            throw RecipeVersionConflict("Recipe ID already exists")
        }
        Service.dsl.requireActiveRecipeImageIds(userPrincipal.id, recipeId, request.imageIds)
    }
    Service.s3Service.verifyUploadedRecipeImages(recipeId, userPrincipal.id, request.imageIds)
    val contentJson = recipeJson(request)

    return withContext(Dispatchers.IO) {
        Service.dsl.transactionResult { configuration ->
            val tx = DSL.using(configuration)
            tx.lockRecipeUploads(recipeId)
            val version = tx.insertInto(RECIPES)
                .set(RECIPES.ID, recipeId)
                .set(RECIPES.IS_PRIVATE, request.isPrivate)
                .set(RECIPES.LANGUAGE, request.language)
                .set(RECIPES.TITLE, request.title)
                .set(RECIPES.DESCRIPTION, request.description)
                .set(RECIPES.SIDE_NOTES, request.sideNote)
                .set(RECIPES.DIFFICULTY, request.difficulty)
                .set(RECIPES.PORTIONS, request.portions)
                .set(RECIPES.COOK_TIME, request.cookTime)
                .set(RECIPES.USER_ID, userPrincipal.id)
                .set(RECIPES.USER_NAME, userPrincipal.username)
                .set(RECIPES.CONTENT, contentJson)
                .onConflict(RECIPES.ID).doNothing()
                .returning(RECIPES.VERSION)
                .fetchOne(RECIPES.VERSION)
                ?: throw RecipeVersionConflict("Recipe ID already exists")
            tx.acceptRecipeUploads(userPrincipal.id, recipeId, request.imageIds)
            tx.replaceRecipeTags(recipeId, tagIds)
            PostRecipeResponse(recipeId.toString(), version)
        }
    }
}
