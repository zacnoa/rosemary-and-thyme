package rosemary_and_thyme.services.recipe_service

import org.jooq.DSLContext
import org.jooq.impl.DSL
import rosemary_and_thyme.models.exceptions.BadRecipeFormat
import java.time.OffsetDateTime
import java.util.UUID

internal val recipeImageCleanup = DSL.table(DSL.name("public", "recipe_image_cleanup"))
internal val cleanupRecipeId = DSL.field(DSL.name("recipe_id"), UUID::class.java)
internal val cleanupUserId = DSL.field(DSL.name("user_id"), UUID::class.java)
internal val cleanupImageId = DSL.field(DSL.name("image_id"), String::class.java)
internal val cleanupNextAttempt = DSL.field(DSL.name("next_attempt_at"), OffsetDateTime::class.java)
internal val cleanupDeletedAt = DSL.field(DSL.name("deleted_at"), OffsetDateTime::class.java)

/** Removed image IDs stay retired so concurrent cleanup cannot delete a newly attached image. */
internal fun DSLContext.requireActiveRecipeImageIds(recipeId: UUID, imageIds: Set<String>) {
    if (imageIds.isEmpty()) return

    val retiredImageExists = fetchExists(
        recipeImageCleanup,
        cleanupRecipeId.eq(recipeId).and(cleanupImageId.`in`(imageIds))
    )
    if (retiredImageExists) {
        throw BadRecipeFormat("A removed recipe image must be uploaded with a new image ID")
    }
}
