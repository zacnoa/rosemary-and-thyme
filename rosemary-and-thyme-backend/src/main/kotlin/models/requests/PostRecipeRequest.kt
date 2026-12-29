package rosemary_and_thyme.models.requests

import kotlinx.serialization.Serializable
import rosemary_and_thyme.models.responses.IngredientDTO
import rosemary_and_thyme.models.responses.InstructionDTO

@Serializable
data class PostRecipeRequest(
    val id: String,
    override val isPrivate: Boolean = false,
    val tagIds: Set<String> = emptySet(),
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
    override val cookTime: String
) : RecipeWriteRequest
