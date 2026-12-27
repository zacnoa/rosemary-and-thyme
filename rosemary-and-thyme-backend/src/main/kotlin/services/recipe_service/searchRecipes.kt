package rosemary_and_thyme.services.recipe_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.Condition
import org.jooq.DSLContext
import org.jooq.Field
import org.jooq.impl.DSL
import org.jooq.impl.SQLDataType
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.jooq.public.tables.references.RECIPE_LIKES
import rosemary_and_thyme.models.responses.RecipeFeedItem
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.CryptoService
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import java.time.OffsetDateTime
import java.util.UUID

/**
 * Page of recipe summaries before the route attaches signed image URLs.
 *
 * @property items results in descending order by the selected sort field, then recipe ID
 * @property nextCursor position of the last returned recipe, or `null` when there is no next page
 */
data class RecipeSearchPage(
    val items: List<RecipeFeedItem>,
    val nextCursor: String?
)

/**
 * Optional filter values for recipe search.
 *
 * @property ownerId recipe owner's ID, or `null` to search across owners
 * @property likedOnly restrict results to recipes liked by the authenticated viewer
 * @property difficulty exact difficulty level, or `null` for any difficulty
 * @property ingredients full ingredient names supplied by the viewer
 * @property ingredientMatch whether to require all supplied ingredients or any of them
 * @property optionalIngredients preferred names, or alternatives when there are no required names
 * @property tagIds selected tags, matched with OR within each group and AND across groups
 */
data class FilterConditions(
    val language: String? = null,
    val ownerId: UUID? = null,
    val difficulty: Short? = null,
    val ingredients: List<String> = emptyList(),
    val ingredientMatch: IngredientMatchMode = IngredientMatchMode.ALL,
    val optionalIngredients: List<String> = emptyList(),
    val tagIds: Set<UUID> = emptySet(),
    val likedOnly: Boolean = false,
)

enum class RecipeFeedSort(val parameter: String) {
    MOST_LIKED("most-liked"),
    MOST_MADE("most-made"),
    MOST_RECENT("most-recent"),
}

/**
 * Builds optional `WHERE` conditions for the recipe feed.
 *
 * @param query trimmed title search term, or an empty string to browse recipes
 * @param filters values to match against recipe fields
 * @return the applicable owner, difficulty and title conditions
 */
private fun recipeFeedQueryConditions(query: String, filters: FilterConditions): List<Condition> =
    buildList {
        filters.language?.let { add(RECIPES.LANGUAGE.eq(it)) }
        filters.ownerId?.let { add(RECIPES.USER_ID.eq(it)) }
        filters.difficulty?.let { add(RECIPES.DIFFICULTY.eq(it)) }
        if (query.isNotEmpty()) {
            add(DSL.condition("{0} <% {1}", DSL.`val`(query), RECIPES.TITLE))
        }
    }

/** Continues after the cursor using the same descending sort field and recipe ID as ORDER BY. */
private fun <T> recipeFeedCursorCondition(field: Field<T>, value: T, recipeId: UUID): Condition =
    field.lt(value).or(field.eq(value).and(RECIPES.ID.lt(recipeId)))

/**
 * Lists visible recipes by the selected sort field and recipe ID, both descending.
 * Applies trigram title matching and ingredient filtering when supplied. Ingredient names are
 * resolved in one batch before matching the generated ingredient vector. When required and
 * optional ingredients are both supplied, an optional match ranks ahead of the selected sort.
 * Fetches one extra row to detect the next page. Public recipes and the viewer's private recipes are visible.
 *
 * @param query trimmed recipe title search term
 * @param limit maximum number of recipes to return, validated by the route
 * @param cursorToken cursor returned for an earlier page, or `null` for the first page
 * @param userPrincipal authenticated viewer, or `null` for a guest
 * @param filters optional constraints on the matching recipes
 * @param sort sort field used for ranking and pagination
 * @return ordered recipe summaries and the cursor for the next page, if one exists
 * @throws BadRequestException if [cursorToken] cannot be decoded
 */
suspend fun RecipeService.searchRecipes(
    query: String,
    limit: Int,
    cursorToken: String?,
    userPrincipal: UserPrincipal?,
    filters: FilterConditions = FilterConditions(),
    sort: RecipeFeedSort = RecipeFeedSort.MOST_LIKED,
): RecipeSearchPage {
    val viewerId = userPrincipal?.id
    val likeCount = DSL.count(RECIPE_LIKES.RECIPE_ID)
    val likes = likeCount.`as`("likes")
    val sortField = when (sort) {
        RecipeFeedSort.MOST_LIKED -> likes
        RecipeFeedSort.MOST_MADE -> RECIPES.TIMES_MADE
        RecipeFeedSort.MOST_RECENT -> RECIPES.CREATED_DATE
    }
    val cursor = cursorToken?.let {
        CryptoService.decodeRecipeFeedCursor(it)
            ?.takeIf { position -> position.sort == sort }
            ?: throw BadRequestException("Invalid recipe search cursor")
    }
    val viewerLikes = DSL.count(RECIPE_LIKES.RECIPE_ID)
        .filterWhere(viewerId?.let { RECIPE_LIKES.USER_ID.eq(it) } ?: DSL.falseCondition())
    val viewerLikesSelection = viewerLikes.`as`("viewer_likes")
    val firstImageId = DSL.field(
        "{0} -> 'heroImagesOrder' ->> 0",
        SQLDataType.VARCHAR,
        RECIPES.CONTENT
    ).`as`("first_image_id")

    val rankField = DSL.field(DSL.name("optional_ingredient_rank"), SQLDataType.INTEGER)
    val rows = withContext(Dispatchers.IO) {
        val (requiredMatch, optionalMatch) = Service.dsl.ingredientMatches(filters)
        val optionalRank = optionalMatch?.takeIf { requiredMatch != null }?.let {
            DSL.`when`(it, DSL.inline(1)).otherwise(DSL.inline(0))
        }
        val optionalRankSelection = (optionalRank ?: DSL.inline(null, SQLDataType.INTEGER))
            .`as`("optional_ingredient_rank")
        val pageCondition = cursor?.let { recipeFeedPageCondition(it, likeCount, optionalRank) }
            ?: DSL.noCondition()
        val ordering = listOfNotNull(
            optionalRank?.let { optionalRankSelection.desc() },
            sortField.desc(),
            RECIPES.ID.desc()
        )

        Service.dsl.select(
            RECIPES.ID,
            RECIPES.USER_ID,
            RECIPES.USER_NAME,
            RECIPES.IS_PRIVATE,
            RECIPES.LANGUAGE,
            RECIPES.TITLE,
            likes,
            viewerLikesSelection,
            RECIPES.DESCRIPTION,
            RECIPES.DIFFICULTY,
            RECIPES.PORTIONS,
            RECIPES.COOK_TIME,
            RECIPES.CREATED_DATE,
            RECIPES.TIMES_MADE,
            firstImageId,
            optionalRankSelection
        )
            .from(RECIPES)
            .leftJoin(RECIPE_LIKES).on(RECIPE_LIKES.RECIPE_ID.eq(RECIPES.ID))
            .where(
                if (viewerId == null) {
                    RECIPES.IS_PRIVATE.eq(false)
                } else {
                    RECIPES.IS_PRIVATE.eq(false).or(RECIPES.USER_ID.eq(viewerId))
                }
            )
            .and(DSL.and(recipeFeedQueryConditions(query, filters)))
            .and(Service.dsl.recipeTagCondition(filters.tagIds))
            .and(requiredMatch ?: optionalMatch ?: DSL.noCondition())
            .groupBy(RECIPES.ID)
            .having(pageCondition)
            .and(if (filters.likedOnly) viewerLikes.gt(0) else DSL.noCondition())
            .orderBy(ordering)
            .limit(limit + 1)
            .fetch()
    }

    val items = rows.take(limit).map { row ->
        val recipeId = checkNotNull(row.get(RECIPES.ID)).toString()
        val userId = checkNotNull(row.get(RECIPES.USER_ID)).toString()

        RecipeFeedItem(
            recipeId = recipeId,
            userId = userId,
            username = checkNotNull(row.get(RECIPES.USER_NAME)),
            isPublic = row.get(RECIPES.IS_PRIVATE) == false,
            language = checkNotNull(row.get(RECIPES.LANGUAGE)),
            title = checkNotNull(row.get(RECIPES.TITLE)),
            likes = checkNotNull(row.get(likes)),
            likedByViewer = checkNotNull(row.get(viewerLikesSelection)) > 0,
            description = checkNotNull(row.get(RECIPES.DESCRIPTION)),
            difficulty = checkNotNull(row.get(RECIPES.DIFFICULTY)),
            portions = checkNotNull(row.get(RECIPES.PORTIONS)),
            cookTime = checkNotNull(row.get(RECIPES.COOK_TIME)),
            createdDate = checkNotNull(row.get(RECIPES.CREATED_DATE)).toString(),
            timesMade = checkNotNull(row.get(RECIPES.TIMES_MADE)),
            imageId = row.get(firstImageId),
            imageUrl = null
        )
    }

    val nextCursor = if (rows.size > limit) {
        val last = rows[limit - 1]
        CryptoService.encodeRecipeFeedCursor(
            sort = sort,
            value = checkNotNull(last.get(sortField)).toString(),
            recipeId = checkNotNull(last.get(RECIPES.ID)),
            optionalRank = last.get(rankField)
        )
    } else {
        null
    }

    return RecipeSearchPage(items, nextCursor)
}

private fun ingredientVectorMatch(query: String?): Condition? = query?.let {
    DSL.condition("{0} @@ CAST({1} AS tsquery)", RECIPES.TS_INGREDIENTS, DSL.`val`(it))
}

private fun DSLContext.ingredientMatches(filters: FilterConditions): Pair<Condition?, Condition?> {
    val groups = resolveIngredientGroups(filters.ingredients + filters.optionalIngredients, filters.language)
    val required = buildIngredientTsQuery(
        filters.ingredients.mapNotNull(groups::get).distinct(),
        filters.ingredientMatch
    )
    val optional = buildIngredientTsQuery(
        filters.optionalIngredients.mapNotNull(groups::get).distinct(),
        IngredientMatchMode.ANY
    )
    return ingredientVectorMatch(required) to ingredientVectorMatch(optional)
}

private fun recipeFeedPageCondition(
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
