package rosemary_and_thyme.services.recipe_service

import io.ktor.server.plugins.BadRequestException
import java.time.OffsetDateTime
import java.util.UUID
import org.jooq.Condition
import org.jooq.Field
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.services.CryptoService

enum class RecipeFeedSort(val parameter: String) {
    MOST_LIKED("most-liked"),
    MOST_MADE("most-made"),
    MOST_RECENT("most-recent"),
}

/** Continues after the cursor using the same descending sort field and recipe ID as ORDER BY. */
private fun <T> recipeFeedCursorCondition(field: Field<T>, value: T, recipeId: UUID): Condition =
    field.lt(value).or(field.eq(value).and(RECIPES.ID.lt(recipeId)))

internal fun recipeFeedPageCondition(
    cursor: CryptoService.RecipeFeedCursor,
    likeCount: Field<Int>,
    optionalRank: Field<Int>?
): Condition {
    val sortCondition = when (cursor.sort) {
        RecipeFeedSort.MOST_LIKED ->
            recipeFeedCursorCondition(likeCount, cursor.value.toInt(), cursor.recipeId)
        RecipeFeedSort.MOST_MADE ->
            recipeFeedCursorCondition(RECIPES.TIMES_MADE, cursor.value.toInt(), cursor.recipeId)
        RecipeFeedSort.MOST_RECENT ->
            recipeFeedCursorCondition(RECIPES.CREATED_DATE, OffsetDateTime.parse(cursor.value), cursor.recipeId)
    }

    val rank = cursor.optionalRank
    if (rank == null && optionalRank == null) return sortCondition
    if (rank == null || optionalRank == null) {
        throw BadRequestException("Invalid recipe search cursor")
    }

    return optionalRank.lt(rank).or(optionalRank.eq(rank).and(sortCondition))
}
