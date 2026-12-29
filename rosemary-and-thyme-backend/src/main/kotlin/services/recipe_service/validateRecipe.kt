package rosemary_and_thyme.services.recipe_service

import rosemary_and_thyme.models.requests.RecipeWriteRequest
import rosemary_and_thyme.services.RecipeService
import java.util.UUID

fun RecipeService.validateRecipe(request: RecipeWriteRequest): List<String> = with(request) {
    val messages = mutableListOf<String>()
    val instructionImageIds = instructions.values.flatMapTo(mutableSetOf()) { instruction -> instruction.images }

    if (title.isBlank()) {
        messages.add("Title should not be empty")
    }
    if (title.length > 60) {
        messages.add("title should not be longer than 60 characters")
    }
    if (imageIds.size > 20) {
        messages.add("Only 20 images are allowed per recipe")
    }
    validateIds(messages, instructionImageIds)
    if (ingredients.values.any { it.name.length > 40 }) {
        messages.add("ingredient name should not be longer than 40 characters")
    }
    if (ingredients.values.any { it.unit.length > 32 }) {
        messages.add("Ingredient units must be at most 32 characters")
    }
    if (ingredients.values.any { !it.amount.isFinite() }) {
        messages.add("Every ingredient amount must be a finite number")
    }
    if (instructions.values.any { it.text.length > 1000 }) {
        messages.add("No instruction should be longer than a 1000 characters")
    }
    if (portions <= 0) {
        messages.add("Portions must be greater than zero")
    }
    if (difficulty !in 1..5) {
        messages.add("The difficulty should be between 1 and 5")
    }
    if (description.length > 1000) {
        messages.add("The description should not be longer than 1000 characters")
    }
    if (cookTime.length > 20) {
        messages.add("The cook time should not be longer than 20 characters")
    }

    validateOrder(messages)
    validateImages(messages, instructionImageIds)
    messages
}

private fun RecipeWriteRequest.validateIds(messages: MutableList<String>, instructionImageIds: Set<String>) {
    val allImageIds = buildSet {
        addAll(imageIds)
        addAll(heroImagesOrder)
        addAll(instructionImageIds)
    }
    if (allImageIds.containsInvalidUuid()) {
        messages.add("Every image id must be a valid UUID")
    }
    val allIngredientIds = buildSet {
        addAll(ingredients.keys)
        ingredients.values.mapTo(this) { ingredient -> ingredient.id }
        addAll(ingredientsOrder)
    }
    if (allIngredientIds.containsInvalidUuid()) {
        messages.add("Every ingredient id must be a valid UUID")
    }
    val allInstructionIds = buildSet {
        addAll(instructions.keys)
        instructions.values.mapTo(this) { instruction -> instruction.id }
        addAll(instructionsOrder)
    }
    if (allInstructionIds.containsInvalidUuid()) {
        messages.add("Every instruction id must be a valid UUID")
    }
}

private fun RecipeWriteRequest.validateOrder(messages: MutableList<String>) {
    val instructionIds = instructions.keys
    val instructionOrderIsValid =
        instructionsOrder.size == instructionIds.size &&
                instructionsOrder.toSet() == instructionIds

    if (!instructionOrderIsValid) {
        messages.add("instructionsOrder must contain every instruction id exactly once")
    }

    if (instructions.any { (id, instruction) -> id != instruction.id }) {
        messages.add("Every instruction map key must match the instruction id")
    }

    val ingredientIds = ingredients.keys
    val ingredientOrderIsValid =
        ingredientsOrder.size == ingredientIds.size &&
                ingredientsOrder.toSet() == ingredientIds

    if (!ingredientOrderIsValid) {
        messages.add("ingredientsOrder must contain every ingredient id exactly once")
    }

    if (ingredients.any { (id, ingredient) -> id != ingredient.id }) {
        messages.add("Every ingredient map key must match the ingredient id")
    }
}

private fun RecipeWriteRequest.validateImages(messages: MutableList<String>, instructionImageIds: Set<String>) {
    if (heroImagesOrder.size != heroImagesOrder.toSet().size) {
        messages.add("heroImagesOrder must not contain duplicate image ids")
    }

    if (!imageIds.containsAll(heroImagesOrder)) {
        messages.add("heroImagesOrder may reference only images belonging to the recipe")
    }

    if (!imageIds.containsAll(instructionImageIds)) {
        messages.add("Instructions may reference only images belonging to the recipe")
    }

    if (heroImagesOrder.any { it in instructionImageIds }) {
        messages.add("An image cannot appear in both the recipe gallery and an instruction")
    }
}

private fun Iterable<String>.containsInvalidUuid(): Boolean =
    any { id -> runCatching { UUID.fromString(id) }.isFailure }
