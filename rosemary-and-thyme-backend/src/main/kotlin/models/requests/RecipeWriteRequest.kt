package rosemary_and_thyme.models.requests

import rosemary_and_thyme.models.responses.IngredientDTO
import rosemary_and_thyme.models.responses.InstructionDTO

interface RecipeWriteRequest {
    val isPrivate: Boolean
    val language: String
    val title: String
    val description: String
    val portions: Short
    val difficulty: Short
    val sideNote: String
    val imageIds: Set<String>
    val ingredients: Map<String, IngredientDTO>
    val instructions: Map<String, InstructionDTO>
    val ingredientsOrder: List<String>
    val instructionsOrder: List<String>
    val heroImagesOrder: List<String>
    val cookTime: String
}
