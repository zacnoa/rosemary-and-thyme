package rosemary_and_thyme.services.recipe_service

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.models.exceptions.ResourceNotFoundException
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import java.util.UUID

/** Deletes an owned recipe. The database queues its images for cleanup in the same transaction. */
suspend fun RecipeService.deleteRecipe(recipeId: UUID, userPrincipal: UserPrincipal) {
    val deleted = withContext(Dispatchers.IO) {
        Service.dsl.deleteFrom(RECIPES)
            .where(RECIPES.ID.eq(recipeId))
            .and(RECIPES.USER_ID.eq(userPrincipal.id))
            .execute()
    }
    if (deleted == 0) {
        throw ResourceNotFoundException("Recipe does not exist or does not belong to the authenticated user")
    }
}
