package rosemary_and_thyme.models.responses

import kotlinx.serialization.Serializable

@Serializable
data class RecipeTag(val id: String, val name: String)

@Serializable
data class RecipeTagGroup(val id: String, val name: String, val tags: List<RecipeTag>)
