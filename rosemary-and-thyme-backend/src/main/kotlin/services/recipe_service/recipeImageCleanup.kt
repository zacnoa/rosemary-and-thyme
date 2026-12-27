package rosemary_and_thyme.services.recipe_service

import org.jooq.DSLContext
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.jooq.public.tables.references.RECIPE_IMAGE_CLEANUP as CLEANUP
import rosemary_and_thyme.models.exceptions.BadRecipeFormat
import rosemary_and_thyme.models.exceptions.ResourceNotFoundException
import rosemary_and_thyme.services.Service
import java.time.OffsetDateTime
import java.util.UUID

// The recipe row may not exist yet. Serialize presign registration and the first save.
internal fun DSLContext.lockRecipeUploads(recipeId: UUID) {
    fetch("select pg_advisory_xact_lock(hashtextextended(cast(? as text), 0))", recipeId.toString())
}

private fun imageKeys(userId: UUID, recipeId: UUID, imageIds: Set<String>) =
    CLEANUP.USER_ID.eq(userId)
        .and(CLEANUP.RECIPE_ID.eq(recipeId))
        .and(CLEANUP.IMAGE_ID.`in`(imageIds))

internal fun DSLContext.requireActiveRecipeImageIds(userId: UUID, recipeId: UUID, imageIds: Set<String>) {
    if (imageIds.isEmpty()) return
    if (fetchExists(CLEANUP, imageKeys(userId, recipeId, imageIds).and(CLEANUP.STATUS.ne("PENDING")))) {
        throw BadRecipeFormat("A removed recipe image must be uploaded with a new image ID")
    }
}

/** Register grants and refresh retries, excluding images already attached to the recipe. */
internal fun DSLContext.trackRecipeUploads(userId: UUID, recipeId: UUID, imageIds: Set<String>) {
    if (imageIds.isEmpty()) return
    lockRecipeUploads(recipeId)
    val recipe = select(RECIPES.USER_ID, RECIPES.CONTENT).from(RECIPES)
        .where(RECIPES.ID.eq(recipeId))
        .forUpdate()
        .fetchOne()
    if (recipe != null && recipe.value1() != userId) {
        throw ResourceNotFoundException("Recipe with that id does not exist")
    }
    val saved = recipe?.value2()?.let { Service.recipeService.deserializeRecipeContent(it.data()).imageIds }
    val pending = imageIds - saved.orEmpty()
    if (pending.isEmpty()) return

    val expires = OffsetDateTime.now().plusHours(24)
    val insert = insertInto(CLEANUP, CLEANUP.USER_ID, CLEANUP.RECIPE_ID, CLEANUP.IMAGE_ID,
        CLEANUP.STATUS, CLEANUP.NEXT_ATTEMPT_AT)
    for (id in pending.sorted()) insert.values(userId, recipeId, id, "PENDING", expires)
    insert.onConflict(CLEANUP.USER_ID, CLEANUP.RECIPE_ID, CLEANUP.IMAGE_ID)
        .doUpdate()
        .set(CLEANUP.NEXT_ATTEMPT_AT, expires)
        .where(CLEANUP.STATUS.eq("PENDING"))
        .execute()
    requireActiveRecipeImageIds(userId, recipeId, pending)
}

/** If cleanup won the row lock, the retired key must abort the whole recipe write. */
internal fun DSLContext.acceptRecipeUploads(userId: UUID, recipeId: UUID, imageIds: Set<String>) {
    if (imageIds.isEmpty()) return
    deleteFrom(CLEANUP)
        .where(imageKeys(userId, recipeId, imageIds))
        .and(CLEANUP.STATUS.eq("PENDING"))
        .execute()
    requireActiveRecipeImageIds(userId, recipeId, imageIds)
}
