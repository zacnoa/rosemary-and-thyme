package rosemary_and_thyme

import kotlinx.serialization.json.Json
import kotlinx.serialization.json.jsonObject
import rosemary_and_thyme.models.requests.PostRecipeRequest
import rosemary_and_thyme.models.requests.PutRecipeRequest
import rosemary_and_thyme.models.responses.RecipeContentDTO
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.recipe_service.serializeRecipeContent
import rosemary_and_thyme.services.recipe_service.validateRecipe
import kotlin.test.Test
import kotlin.test.assertContains
import kotlin.test.assertEquals

class RecipeContentDefaultsTest {
    @Test
    fun `recipe storage writes every content key even when all values are empty`() {
        val content = Service.recipeService.serializeRecipeContent(RecipeContentDTO())
        val expected = """
            {
                "imageIds": [],
                "ingredients": {},
                "instructions": {},
                "ingredientsOrder": [],
                "instructionsOrder": [],
                "heroImagesOrder": []
            }
        """.trimIndent()
        assertEquals(Json.parseToJsonElement(expected).jsonObject, Json.parseToJsonElement(content).jsonObject)
    }

    @Test
    fun `create and replace default missing portions and collections`() {
        val create = Json.decodeFromString<PostRecipeRequest>("""{"id":"20000000-0000-4000-8000-000000000001","language":"en", "title":"Soup","cookTime":"10m"}""")
        val replace = Json.decodeFromString<PutRecipeRequest>(
            """{"language":"en", "title":"Soup","cookTime":"10m","version":1,"isPrivate":false}"""
        )

        assertEquals(1, create.portions.toInt())
        assertEquals(1, replace.portions.toInt())
        assertEquals(emptyList(), Service.recipeService.validateRecipe(create))
        assertEquals(emptyList(), Service.recipeService.validateRecipe(replace))
    }

    @Test
    fun `create and replace reject nonpositive portions`() {
        val create = PostRecipeRequest(id = "20000000-0000-4000-8000-000000000001", language = "en", title = "Soup", cookTime = "10m", portions = 0)
        val replace = PutRecipeRequest(language = "en", title = "Soup", cookTime = "10m", portions = -1, version = 1, isPrivate = false)

        assertContains(Service.recipeService.validateRecipe(create), "Portions must be greater than zero")
        assertContains(Service.recipeService.validateRecipe(replace), "Portions must be greater than zero")
    }
}
