package rosemary_and_thyme.services.cron_service

import org.jooq.impl.DSL
import rosemary_and_thyme.services.CronService
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.recipe_service.cleanupDeletedAt
import rosemary_and_thyme.services.recipe_service.cleanupImageId
import rosemary_and_thyme.services.recipe_service.cleanupNextAttempt
import rosemary_and_thyme.services.recipe_service.cleanupRecipeId
import rosemary_and_thyme.services.recipe_service.cleanupUserId
import rosemary_and_thyme.services.recipe_service.recipeImageCleanup
import rosemary_and_thyme.services.s3_service.deleteImages
import rosemary_and_thyme.services.s3_service.recipeImageObjectKey
import java.time.OffsetDateTime

private const val BATCH_SIZE = 100
private const val RETRY_DELAY_MINUTES = 5L

/** Processes a batch on the IO dispatcher. A failed or interrupted batch becomes eligible again. */
suspend fun CronService.deleteRemovedRecipeImages() {
    val pending = Service.dsl.transactionResult { configuration ->
        val tx = DSL.using(configuration)
        val now = OffsetDateTime.now()
        val rows = tx.select(cleanupRecipeId, cleanupUserId, cleanupImageId)
            .from(recipeImageCleanup)
            .where(cleanupDeletedAt.isNull)
            .and(cleanupNextAttempt.le(now))
            .orderBy(cleanupNextAttempt, cleanupRecipeId, cleanupImageId)
            .limit(BATCH_SIZE)
            .forUpdate()
            .skipLocked()
            .fetch()

        if (rows.isNotEmpty()) {
            val keys = rows.map { DSL.row(checkNotNull(it.value1()), checkNotNull(it.value3())) }
            tx.update(recipeImageCleanup)
                .set(cleanupNextAttempt, now.plusMinutes(RETRY_DELAY_MINUTES))
                .where(DSL.row(cleanupRecipeId, cleanupImageId).`in`(keys))
                .execute()
        }
        rows
    }
    if (pending.isEmpty()) return

    val objectKeys = pending.mapTo(mutableSetOf()) { row ->
        Service.s3Service.recipeImageObjectKey(
            userId = checkNotNull(row.value2()).toString(),
            recipeId = checkNotNull(row.value1()).toString(),
            imageId = checkNotNull(row.value3())
        )
    }

    Service.s3Service.deleteImages(objectKeys)

    val keys = pending.map { DSL.row(checkNotNull(it.value1()), checkNotNull(it.value3())) }
    Service.dsl.update(recipeImageCleanup)
        .set(cleanupDeletedAt, OffsetDateTime.now())
        .where(DSL.row(cleanupRecipeId, cleanupImageId).`in`(keys))
        .and(cleanupDeletedAt.isNull)
        .execute()
}
