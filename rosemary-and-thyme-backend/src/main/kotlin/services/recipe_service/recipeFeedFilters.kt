package rosemary_and_thyme.services.recipe_service

import java.util.UUID
import org.jooq.Condition
import org.jooq.DSLContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.public.tables.references.RECIPES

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

/**
 * Builds optional `WHERE` conditions for the recipe feed.
 *
 * @param query trimmed title search term, or an empty string to browse recipes
 * @param filters values to match against recipe fields
 * @return the applicable owner, difficulty and title conditions
 */
internal fun recipeFeedQueryConditions(query: String, filters: FilterConditions): List<Condition> =
    buildList {
        filters.language?.let { add(RECIPES.LANGUAGE.eq(it)) }
        filters.ownerId?.let { add(RECIPES.USER_ID.eq(it)) }
        filters.difficulty?.let { add(RECIPES.DIFFICULTY.eq(it)) }
        if (query.isNotEmpty()) {
            add(DSL.condition("{0} <% {1}", DSL.`val`(query), RECIPES.TITLE))
        }
    }

private fun ingredientVectorMatch(query: String?): Condition? = query?.let {
    DSL.condition("{0} @@ CAST({1} AS tsquery)", RECIPES.TS_INGREDIENTS, DSL.`val`(it))
}

internal fun DSLContext.ingredientMatches(filters: FilterConditions): Pair<Condition?, Condition?> {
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
