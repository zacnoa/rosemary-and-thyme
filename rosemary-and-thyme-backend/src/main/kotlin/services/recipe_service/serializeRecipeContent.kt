package rosemary_and_thyme.services.recipe_service

import kotlinx.serialization.json.Json
import org.jooq.JSONB
import rosemary_and_thyme.models.requests.RecipeWriteRequest
import rosemary_and_thyme.models.responses.RecipeContentDTO
import rosemary_and_thyme.services.RecipeService

private val recipeContentJson = Json { encodeDefaults = true }

/**
 * Serializes structured recipe content for storage in the database.
 *
 * @param content recipe content to serialize
 * @return the content encoded as a JSON string
 */
fun RecipeService.serializeRecipeContent(content: RecipeContentDTO): String =
    recipeContentJson.encodeToString(RecipeContentDTO.serializer(), content)

internal fun RecipeService.recipeJson(request: RecipeWriteRequest): JSONB {
    val content = RecipeContentDTO(
        imageIds = request.imageIds,
        ingredients = request.ingredients,
        instructions = request.instructions,
        ingredientsOrder = request.ingredientsOrder,
        instructionsOrder = request.instructionsOrder,
        heroImagesOrder = request.heroImagesOrder
    )
    return JSONB.jsonb(serializeRecipeContent(content))
}
