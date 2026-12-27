package rosemary_and_thyme.services.recipe_service

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import kotlinx.serialization.Serializable
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import org.jooq.DSLContext
import org.jooq.impl.DSL

/** Determines how the ingredient names supplied by the viewer are combined. */
enum class IngredientMatchMode(val parameter: String, internal val operator: String) {
    ALL("all", " & "),
    ANY("any", " | "),
}

@Serializable
data class IngredientSuggestion(val name: String)

/** Rank exact and prefix matches before approximate spelling matches. */
suspend fun RecipeService.suggestIngredients(query: String, language: String, limit: Int) =
    withContext(Dispatchers.IO) {
        Service.dsl.fetch(
            """
            WITH input AS (SELECT public.normalize_ingredient_name({0}) AS term)
            SELECT name FROM input
            CROSS JOIN LATERAL (
                SELECT name, name <-> term AS distance FROM public.ingredients
                WHERE language = {1} AND length(term) >= 3 AND starts_with(name, term)
                UNION
                (SELECT name, name <-> term AS distance FROM public.ingredients
                 WHERE language = {1} AND length(term) >= 4 AND length(name) >= 4
                 ORDER BY distance, name LIMIT {2})
            ) candidates
            WHERE starts_with(name, term) OR distance <= 0.6
            ORDER BY name = term DESC, starts_with(name, term) DESC, distance, name
            LIMIT {2}
            """.trimIndent(),
            DSL.`val`(query), DSL.`val`(language), DSL.`val`(limit)
        ).map { IngredientSuggestion(checkNotNull(it.get("name", String::class.java))) }
    }

/** Keep free text searchable. Only unknown names need a nearest-neighbour lookup. */
internal fun DSLContext.resolveIngredientGroups(terms: List<String>, language: String?): Map<String, List<String>> {
    if (terms.isEmpty()) return emptyMap()
    return fetch(
        """
        WITH inputs AS (
            SELECT DISTINCT raw, public.normalize_ingredient_name(raw) AS term
            FROM unnest(CAST({0} AS text[])) AS names(raw)
        )
        SELECT raw, term, CASE WHEN length(term) >= 4 AND NOT EXISTS (
            SELECT FROM public.ingredients WHERE name = term AND ({1}::text IS NULL OR language = {1})
        ) THEN (
            SELECT name FROM public.ingredients
            WHERE ({1}::text IS NULL OR language = {1}) AND length(name) >= 4
              AND name <-> term <= 0.6
            ORDER BY name <-> term, name LIMIT 1
        ) END AS candidate
        FROM inputs WHERE term <> ''
        """.trimIndent(),
        DSL.`val`(terms.toTypedArray()), DSL.`val`(language, String::class.java)
    ).associate { row ->
        checkNotNull(row.get("raw", String::class.java)) to listOfNotNull(
            row.get("term", String::class.java), row.get("candidate", String::class.java)
        )
    }
}

/**
 * Builds a PostgreSQL tsquery string from [groups] of equivalent full ingredient names.
 * Quotes each full name as one lexeme, including names with spaces or tsquery operators.
 * Names within each group use OR. [mode] determines how different input groups are combined.
 * Returns null for an empty filter. Bind the result as a SQL parameter cast to tsquery.
 */
internal fun buildIngredientTsQuery(groups: List<List<String>>, mode: IngredientMatchMode): String? {
    if (groups.isEmpty()) return null

    return groups.joinToString(mode.operator) { group ->
        require(group.isNotEmpty()) { "Each ingredient group requires a name" }
        val lexemes = group.distinct().map { name ->
            require(name.isNotBlank()) { "Ingredient names must be non-blank" }
            val escaped = name.replace("\\", "\\\\").replace("'", "''")
            "'$escaped'"
        }
        if (lexemes.size == 1) lexemes.single() else lexemes.joinToString(" | ", "(", ")")
    }
}
