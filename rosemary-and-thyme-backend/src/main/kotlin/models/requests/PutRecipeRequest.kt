package rosemary_and_thyme.models.requests

import kotlinx.serialization.Serializable
import rosemary_and_thyme.models.responses.IngredientDTO
import rosemary_and_thyme.models.responses.InstructionDTO

/**
 * Client-editable data used to replace an existing recipe.
 * Resource identity, ownership, creation time, and counters are controlled by the server.
 *
 * @property cookTime display text for the cooking duration, up to 20 characters
 * @property imageIds complete set of image identifiers retained by the replacement recipe
 * @property tagIds complete replacement of assigned tags; omitted values preserve assignments
 * @property version recipe version read by the client; stale replacements are rejected
 */
@Serializable
data class PutRecipeRequest(
    override val language: String,
    override val title: String,
    override val description: String = "",
    override val portions: Short = 1,
    override val difficulty: Short = 1,
    override val sideNote: String = "",
    override val imageIds: Set<String> = emptySet(),
    override val ingredients: Map<String, IngredientDTO> = emptyMap(),
    override val instructions: Map<String, InstructionDTO> = emptyMap(),
    override val ingredientsOrder: List<String> = ingredients.keys.toList(),
    override val instructionsOrder: List<String> = instructions.keys.toList(),
    override val heroImagesOrder: List<String> = emptyList(),
    override val isPrivate: Boolean,
    val version: Long,
    override val cookTime: String,
    val tagIds: Set<String>? = null
) : RecipeWriteRequest
