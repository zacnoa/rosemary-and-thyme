package rosemary_and_thyme.services.recipe_service

import org.jooq.Field
import org.jooq.Record
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.models.responses.RecipeFeedItem

internal fun Record.toRecipeFeedItem(
    likes: Field<Int>,
    viewerLikes: Field<Int>,
    firstImageId: Field<String>
): RecipeFeedItem {
    val recipeId = checkNotNull(get(RECIPES.ID)).toString()
    val userId = checkNotNull(get(RECIPES.USER_ID)).toString()

    return RecipeFeedItem(
        recipeId = recipeId,
        userId = userId,
        username = checkNotNull(get(RECIPES.USER_NAME)),
        isPublic = get(RECIPES.IS_PRIVATE) == false,
        language = checkNotNull(get(RECIPES.LANGUAGE)),
        title = checkNotNull(get(RECIPES.TITLE)),
        likes = checkNotNull(get(likes)),
        likedByViewer = checkNotNull(get(viewerLikes)) > 0,
        description = checkNotNull(get(RECIPES.DESCRIPTION)),
        difficulty = checkNotNull(get(RECIPES.DIFFICULTY)),
        portions = checkNotNull(get(RECIPES.PORTIONS)),
        cookTime = checkNotNull(get(RECIPES.COOK_TIME)),
        createdDate = checkNotNull(get(RECIPES.CREATED_DATE)).toString(),
        timesMade = checkNotNull(get(RECIPES.TIMES_MADE)),
        imageId = get(firstImageId),
        imageUrl = null
    )
}
