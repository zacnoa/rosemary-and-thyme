package rosemary_and_thyme.services.cron_service

import org.jooq.impl.DSL
import rosemary_and_thyme.services.CronService
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.jooq.public.tables.references.RECIPE_IMAGE_CLEANUP as CLEANUP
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
        val rows = tx.select(CLEANUP.USER_ID, CLEANUP.RECIPE_ID, CLEANUP.IMAGE_ID)
            .from(CLEANUP)
            .where(CLEANUP.DELETED_AT.isNull)
            .and(CLEANUP.NEXT_ATTEMPT_AT.le(now))
            .orderBy(CLEANUP.NEXT_ATTEMPT_AT, CLEANUP.RECIPE_ID, CLEANUP.IMAGE_ID)
            .limit(BATCH_SIZE)
            .forUpdate()
            .skipLocked()
            .fetch()

        if (rows.isNotEmpty()) {
            val keys = rows.map { DSL.row(it.value1(), it.value2(), it.value3()) }
            tx.update(CLEANUP)
                .set(CLEANUP.STATUS, "REMOVED")
                .set(CLEANUP.NEXT_ATTEMPT_AT, now.plusMinutes(RETRY_DELAY_MINUTES))
                .where(DSL.row(CLEANUP.USER_ID, CLEANUP.RECIPE_ID, CLEANUP.IMAGE_ID).`in`(keys))
                .execute()
        }
        rows
    }
    if (pending.isEmpty()) return

    val objectKeys = pending.mapTo(mutableSetOf()) { row ->
        Service.s3Service.recipeImageObjectKey(
            userId = checkNotNull(row.value1()).toString(),
            recipeId = checkNotNull(row.value2()).toString(),
            imageId = checkNotNull(row.value3())
        )
    }

    Service.s3Service.deleteImages(objectKeys)

    val keys = pending.map { DSL.row(it.value1(), it.value2(), it.value3()) }
    Service.dsl.update(CLEANUP)
        .set(CLEANUP.STATUS, "DELETED")
        .set(CLEANUP.DELETED_AT, OffsetDateTime.now())
        .where(DSL.row(CLEANUP.USER_ID, CLEANUP.RECIPE_ID, CLEANUP.IMAGE_ID).`in`(keys))
        .and(CLEANUP.DELETED_AT.isNull)
        .execute()
}
