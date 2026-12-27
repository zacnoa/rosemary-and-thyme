package rosemary_and_thyme.models.responses
import kotlinx.serialization.Serializable

@Serializable
data class PostRecipeResponse(
    val recipeId: String,
    val version: Long,
)

