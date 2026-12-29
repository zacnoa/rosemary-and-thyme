package rosemary_and_thyme.services.recipe_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.impl.DSL
import org.jooq.impl.SQLDataType
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.jooq.public.tables.references.RECIPE_LIKES
import rosemary_and_thyme.models.responses.RecipeFeedItem
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.CryptoService
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service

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

    val items = rows.take(limit).map { it.toRecipeFeedItem(likes, viewerLikesSelection, firstImageId) }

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
