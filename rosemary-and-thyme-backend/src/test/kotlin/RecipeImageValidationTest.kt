package rosemary_and_thyme

import kotlinx.serialization.json.Json
import rosemary_and_thyme.models.requests.PostRecipeRequest
import rosemary_and_thyme.models.requests.PutRecipeRequest
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.recipe_service.validateRecipe
import kotlin.test.Test
import kotlin.test.assertContains
import kotlin.test.assertTrue

class RecipeImageValidationTest {
    private val galleryImageId = "50000000-0000-4000-8000-000000000001"
    private val instructionImageId = "50000000-0000-4000-8000-000000000002"
    private val instructionId = "60000000-0000-4000-8000-000000000001"
    private val json = Json { ignoreUnknownKeys = true }

    @Test
    fun `create and replace accept distinct image IDs for the gallery and instructions`() {
        val body = requestBody(galleryImageId)
        val create = json.decodeFromString<PostRecipeRequest>(body)
        val replace = json.decodeFromString<PutRecipeRequest>(body)

        assertTrue(Service.recipeService.validateRecipe(create).isEmpty())
        assertTrue(Service.recipeService.validateRecipe(replace).isEmpty())
    }

    @Test
    fun `create and replace reject the same image ID in the gallery and an instruction`() {
        val body = requestBody(instructionImageId)
        val create = json.decodeFromString<PostRecipeRequest>(body)
        val replace = json.decodeFromString<PutRecipeRequest>(body)
        val error = "An image cannot appear in both the recipe gallery and an instruction"

        assertContains(Service.recipeService.validateRecipe(create), error)
        assertContains(Service.recipeService.validateRecipe(replace), error)
    }

    private fun requestBody(heroImageId: String): String = """
        {
            "id": "20000000-0000-4000-8000-000000000001",
            "language":"en", "title": "Lasagna",
            "description": "",
            "portions": 4,
            "difficulty": 2,
            "sideNote": "",
            "cookTime": "45m",
            "imageIds": ["$galleryImageId", "$instructionImageId"],
            "ingredients": {},
            "instructions": {
                "$instructionId": {
                    "id": "$instructionId",
                    "text": "Bake the lasagna.",
                    "images": ["$instructionImageId"]
                }
            },
            "instructionsOrder": ["$instructionId"],
            "ingredientsOrder": [],
            "heroImagesOrder": ["$heroImageId"],
            "isPrivate": false,
            "version": 1
        }
    """.trimIndent()
}
