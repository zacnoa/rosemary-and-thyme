package rosemary_and_thyme.services.recipe_service

import rosemary_and_thyme.jooq.public.tables.records.RecipesRecord
import rosemary_and_thyme.models.exceptions.BadRecipeFormat
import rosemary_and_thyme.models.requests.RecipeWriteRequest
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.requireLanguage

internal suspend fun RecipeService.requireValidRecipe(request: RecipeWriteRequest) {
    requireLanguage(request.language)
    val errors = validateRecipe(request)
    if (errors.isNotEmpty()) throw BadRecipeFormat(message = errors.joinToString("\n"))
}

/** Only fields editable by the author are marked for INSERT or UPDATE. */
internal fun RecipeService.editableRecipeFields(request: RecipeWriteRequest) = RecipesRecord().apply {
    isPrivate = request.isPrivate
    language = request.language
    title = request.title
    description = request.description
    sideNotes = request.sideNote
    difficulty = request.difficulty
    portions = request.portions
    cookTime = request.cookTime
    content = recipeJson(request)
}
