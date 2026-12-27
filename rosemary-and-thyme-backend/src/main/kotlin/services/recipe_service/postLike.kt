package rosemary_and_thyme.services.recipe_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.public.tables.references.RECIPE_LIKES
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.models.exceptions.ResourceNotFoundException
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import java.time.OffsetDateTime
import java.util.UUID

/**
 * Creates a like for a recipe on behalf of the authenticated user.
 * Only public recipes can be liked.
 * Recipe owners cannot like their own recipes, and duplicate likes are ignored by the database.
 *
 * @param recipeId identifier of the recipe to like
 * @param userPrincipal authenticated user creating the like
 * @throws ResourceNotFoundException if the recipe is missing or hidden from the user
 * @throws BadRequestException if the recipe is already liked or owned by the user
 */
suspend fun RecipeService.postLike(
    recipeId: UUID,
    userPrincipal: UserPrincipal
) {
    withContext(Dispatchers.IO) {
        val affectedRows = Service.dsl.insertInto(
            RECIPE_LIKES,
            RECIPE_LIKES.RECIPE_ID,
            RECIPE_LIKES.USER_ID,
            RECIPE_LIKES.CREATED_AT
        )
            .select(
                Service.dsl.select(
                    RECIPES.ID,
                    DSL.value(userPrincipal.id),
                    DSL.value(OffsetDateTime.now())
                )
                    .from(RECIPES)
                    .where(RECIPES.ID.eq(recipeId))
                    .and(RECIPES.USER_ID.ne(userPrincipal.id))
                    .and(RECIPES.IS_PRIVATE.eq(false))
            )
            .onConflictDoNothing()
            .execute()

        if (affectedRows == 1) return@withContext

        val visible = Service.dsl.fetchExists(
            RECIPES,
            RECIPES.ID.eq(recipeId),
            RECIPES.IS_PRIVATE.eq(false).or(RECIPES.USER_ID.eq(userPrincipal.id))
        )
        if (!visible) throw ResourceNotFoundException("Recipe with that id does not exist")
        throw BadRequestException("The recipe is already liked or belongs to the authenticated user")
    }
}
