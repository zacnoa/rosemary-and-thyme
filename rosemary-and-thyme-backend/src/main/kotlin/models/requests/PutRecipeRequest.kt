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
    val title: String,
    val description: String = "",
    val portions: Short = 1,
    val difficulty: Short = 1,
    val sideNote: String = "",
    val imageIds: Set<String> = emptySet(),
    val ingredients: Map<String, IngredientDTO> = emptyMap(),
    val instructions: Map<String, InstructionDTO> = emptyMap(),
    val ingredientsOrder: List<String> = ingredients.keys.toList(),
    val instructionsOrder: List<String> = instructions.keys.toList(),
    val heroImagesOrder: List<String> = emptyList(),
    val isPrivate: Boolean,
    val version: Long,
    val cookTime: String,
    val tagIds: Set<String>? = null
)
