package rosemary_and_thyme.services.recipe_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.Condition
import org.jooq.DSLContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.jooq.public.tables.references.RECIPE_TAGS
import rosemary_and_thyme.jooq.public.tables.references.TAGS
import rosemary_and_thyme.models.exceptions.BadRecipeFormat
import rosemary_and_thyme.models.responses.RecipeTag
import rosemary_and_thyme.models.responses.RecipeTagGroup
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import java.util.UUID

private val parentTags = DSL.table(DSL.name("public", "parent_tags"))
private val parentId = DSL.field(DSL.name("parent_tags", "id"), UUID::class.java)
private val parentName = DSL.field(DSL.name("parent_tags", "name"), String::class.java)
private val tagParentId = DSL.field(DSL.name("tags", "parent_tag_id"), UUID::class.java)

/** Returns the catalog of assignable tags, grouped and sorted by display name. */
suspend fun RecipeService.getRecipeTagGroups(): List<RecipeTagGroup> = withContext(Dispatchers.IO) {
    Service.dsl.select(parentId, parentName, TAGS.ID, TAGS.NAME)
        .from(parentTags).join(TAGS).on(tagParentId.eq(parentId))
        .orderBy(parentName, TAGS.NAME, TAGS.ID)
        .fetch()
        .groupBy { it.value1() to it.value2() }
        .map { (parent, tags) ->
            RecipeTagGroup(parent.first.toString(), checkNotNull(parent.second), tags.map {
                RecipeTag(it.value3().toString(), checkNotNull(it.value4()))
            })
        }
}

/** Parses the complete selection before any tag lookup or mutation. */
fun parseRecipeTagIds(values: Collection<String>): Set<UUID> {
    if (values.size > 50) throw BadRequestException("Supply at most 50 recipe tags")
    return values.mapTo(mutableSetOf()) { value ->
        val id = runCatching { UUID.fromString(value) }.getOrNull()
        if (id == null || !id.toString().equals(value, ignoreCase = true)) {
            throw BadRequestException("Invalid recipe tag ID")
        }
        id
    }
}

/** Reads the tags in the same statement as the owning recipe and its edit version. */
fun recipeTagsSelection() = DSL.multiset(
    DSL.select(TAGS.ID, TAGS.NAME)
        .from(RECIPE_TAGS).join(TAGS).on(TAGS.ID.eq(RECIPE_TAGS.TAG_ID))
        .where(RECIPE_TAGS.RECIPE_ID.eq(RECIPES.ID))
        .orderBy(TAGS.NAME, TAGS.ID)
).convertFrom { tags -> tags.map { RecipeTag(it.value1().toString(), checkNotNull(it.value2())) } }

/** Replaces the assignments inside the caller's versioned recipe transaction. */
fun DSLContext.replaceRecipeTags(recipeId: UUID, tagIds: Set<UUID>) {
    if (tagIds.isNotEmpty()) {
        val existing = select(TAGS.ID).from(TAGS).where(TAGS.ID.`in`(tagIds)).forKeyShare().fetch()
        if (existing.size != tagIds.size) throw BadRecipeFormat("One or more recipe tags do not exist")
    }
    deleteFrom(RECIPE_TAGS).where(RECIPE_TAGS.RECIPE_ID.eq(recipeId)).execute()
    if (tagIds.isNotEmpty()) {
        val inserts = insertInto(RECIPE_TAGS, RECIPE_TAGS.RECIPE_ID, RECIPE_TAGS.TAG_ID)
        for (tagId in tagIds) inserts.values(recipeId, tagId)
        inserts.execute()
    }
}

/** A recipe must match one selected tag in each selected group. */
fun DSLContext.recipeTagCondition(tagIds: Set<UUID>): Condition {
    if (tagIds.isEmpty()) return DSL.noCondition()

    val tags = select(tagParentId, TAGS.ID).from(TAGS).where(TAGS.ID.`in`(tagIds)).fetch()
    if (tags.size != tagIds.size) return DSL.falseCondition()

    return DSL.and(tags.groupBy { it.value1() }.values.map { group ->
        DSL.exists(
            DSL.selectOne().from(RECIPE_TAGS)
                .where(RECIPE_TAGS.RECIPE_ID.eq(RECIPES.ID))
                .and(RECIPE_TAGS.TAG_ID.`in`(group.map { it.value2() }))
        )
    })
}
