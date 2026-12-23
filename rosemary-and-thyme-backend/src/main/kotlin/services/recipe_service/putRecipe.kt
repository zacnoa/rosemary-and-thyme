package rosemary_and_thyme.services.recipe_service

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.JSONB
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.models.exceptions.BadRecipeFormat
import rosemary_and_thyme.models.exceptions.RecipeImageUploadException
import rosemary_and_thyme.models.exceptions.RecipeVersionConflict
import rosemary_and_thyme.models.exceptions.ResourceNotFoundException
import rosemary_and_thyme.models.responses.RecipeContentDTO
import rosemary_and_thyme.models.requests.PutRecipeRequest
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.s3_service.verifyUploadedRecipeImages
import java.util.UUID

/**
 * Replaces the editable data of a recipe owned by the authenticated user.
 * Checks the edit version before reading R2 and again in the atomic update.
 * The database queues removed images in the same transaction.
 *
 * @param request replacement data to validate
 * @param userPrincipal authenticated user who must own the recipe
 * @param recipeId identifier of the recipe to update
 * @return the new edit version of the saved recipe
 * @throws BadRecipeFormat if the replacement data fails validation
 * @throws RecipeImageUploadException if one or more requested images are not available in R2
 * @throws RecipeVersionConflict if the version is stale or the recipe disappears before the update
 * @throws ResourceNotFoundException if the recipe does not exist or is owned by another user
 */
suspend fun RecipeService.putRecipe(
    request: PutRecipeRequest,
    userPrincipal: UserPrincipal,
    recipeId: UUID
): Long {
    val errorMessages = validateRecipe(request)
    if (errorMessages.isNotEmpty()) {
        throw BadRecipeFormat(message = errorMessages.joinToString(separator = "\n"))
    }

    val tagIds = request.tagIds?.let(::parseRecipeTagIds)

    withContext(Dispatchers.IO) {
        val previousVersion = Service.dsl.select(RECIPES.VERSION)
            .from(RECIPES)
            .where(RECIPES.ID.eq(recipeId))
            .and(RECIPES.USER_ID.eq(userPrincipal.id))
            .fetchOne(RECIPES.VERSION)
            ?: throw ResourceNotFoundException(
                "Recipe does not exist or does not belong to the authenticated user"
            )

        if (previousVersion != request.version) {
            throw RecipeVersionConflict("The recipe was modified. Reload it before saving again.")
        }
        Service.dsl.requireActiveRecipeImageIds(recipeId, request.imageIds)
    }

    Service.s3Service.verifyUploadedRecipeImages(
        recipeId = recipeId,
        userId = userPrincipal.id,
        imageIds = request.imageIds
    )

    val content = RecipeContentDTO(
        imageIds = request.imageIds,
        ingredients = request.ingredients,
        instructions = request.instructions,
        ingredientsOrder = request.ingredientsOrder,
        instructionsOrder = request.instructionsOrder,
        heroImagesOrder = request.heroImagesOrder
    )

    val contentJson = JSONB.jsonb(
        serializeRecipeContent(content)
    )

    return withContext(Dispatchers.IO) {
        Service.dsl.transactionResult { configuration ->
            val tx = DSL.using(configuration)
            val newVersion = tx.update(RECIPES)
                .set(RECIPES.TITLE, request.title)
                .set(RECIPES.DESCRIPTION, request.description)
                .set(RECIPES.SIDE_NOTES, request.sideNote)
                .set(RECIPES.DIFFICULTY, request.difficulty)
                .set(RECIPES.PORTIONS, request.portions)
                .set(RECIPES.COOK_TIME, request.cookTime)
                .set(RECIPES.IS_PRIVATE, request.isPrivate)
                .set(RECIPES.CONTENT, contentJson)
                .set(RECIPES.VERSION, RECIPES.VERSION.plus(1L))
                .where(RECIPES.ID.eq(recipeId))
                .and(RECIPES.USER_ID.eq(userPrincipal.id))
                .and(RECIPES.VERSION.eq(request.version))
                .returning(RECIPES.VERSION)
                .fetchOne(RECIPES.VERSION)
                ?: throw RecipeVersionConflict(
                    "The recipe changed or is no longer available. Reload it before saving again."
                )
            tx.requireActiveRecipeImageIds(recipeId, request.imageIds)
            tagIds?.let { tx.replaceRecipeTags(recipeId, it) }
            newVersion
        }
    }
}
