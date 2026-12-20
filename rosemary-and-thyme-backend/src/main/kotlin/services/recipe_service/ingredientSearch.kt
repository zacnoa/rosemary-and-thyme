package rosemary_and_thyme.services.recipe_service

import org.jooq.DSLContext
import org.jooq.impl.DSL

/** Determines how the ingredient names supplied by the viewer are combined. */
enum class IngredientMatchMode(val parameter: String, internal val operator: String) {
    ALL("all", " & "),
    ANY("any", " | "),
}

private const val FUZZY_MATCH_LIMIT = 3
private const val MAX_FUZZY_DISTANCE = 0.6

/**
 * Resolves all [terms] in one database call, returning one group per distinct normalized input.
 * The batch query groups duplicate normalized inputs and uses their first position to associate
 * candidates with the correct input. Exact catalog matches skip fuzzy lookup. Other groups
 * keep the original name and up to three candidates within trigram distance 0.6. Keeping the
 * original name lets a recipe match before its ingredients appear in the suggestion catalog.
 */
internal fun DSLContext.resolveIngredientGroups(terms: List<String>): Map<String, List<String>> {
    if (terms.isEmpty()) return emptyMap()

    return fetch(
        """
        WITH inputs AS (
            SELECT normalized.term, min(input.ordinal) AS input_id, array_agg(DISTINCT input.name) AS names
            FROM unnest(CAST({0} AS text[])) WITH ORDINALITY AS input(name, ordinal)
            CROSS JOIN LATERAL (SELECT public.normalize_ingredient_name(input.name) AS term) AS normalized
            WHERE normalized.term <> ''
            GROUP BY normalized.term
        )
        SELECT inputs.input_id, inputs.names, inputs.term, candidate.name AS match
        FROM inputs
        LEFT JOIN public.ingredient_suggestions AS exact ON exact.name = inputs.term
        LEFT JOIN LATERAL (
            SELECT suggestions.name, suggestions.name <-> inputs.term AS distance
            FROM public.ingredient_suggestions AS suggestions
            WHERE exact.name IS NULL
            ORDER BY suggestions.name <-> inputs.term
            LIMIT {1}
        ) AS candidate ON candidate.distance <= {2}
        ORDER BY inputs.input_id, candidate.distance, candidate.name
        """.trimIndent(),
        DSL.`val`(terms.toTypedArray()),
        DSL.`val`(FUZZY_MATCH_LIMIT),
        DSL.`val`(MAX_FUZZY_DISTANCE)
    ).groupBy { it.get("input_id", Long::class.javaObjectType) }
        .values.flatMap { rows ->
            val first = rows.first()
            val group = listOf(checkNotNull(first.get("term", String::class.java))) +
                rows.mapNotNull { it.get("match", String::class.java) }
            checkNotNull(first.get("names", Array<String>::class.java)).map { it to group }
        }.toMap()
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
