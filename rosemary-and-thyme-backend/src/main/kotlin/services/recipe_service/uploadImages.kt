package rosemary_and_thyme.services.recipe_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.public.tables.references.RECIPES
import rosemary_and_thyme.models.exceptions.ResourceNotFoundException
import rosemary_and_thyme.models.responses.ImageUploadResponse
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.RecipeService
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.s3_service.PresignedOperation
import rosemary_and_thyme.services.s3_service.findUploadedRecipeImages
import rosemary_and_thyme.services.s3_service.getPresignedUrl
import rosemary_and_thyme.services.s3_service.recipeImageObjectKey
import java.util.UUID

private const val MAX_RECIPE_IMAGES = 20

/**
 * Creates direct-upload grants for images that do not already exist in R2.
 * The supplied image IDs represent the complete image set intended for the recipe.
 * The image limit applies to retained and newly added images after the requested deletions.
 *
 * @param recipeId recipe whose images are being prepared
 * @param userPrincipal authenticated owner of the recipe
 * @param imageIds complete set of client-generated image identifiers
 * @param imageSizes exact file sizes in bytes for images not yet in R2
 * @return presigned PUT grants for image identifiers whose R2 objects do not exist
 * @throws BadRequestException if the final image set exceeds the limit, the IDs are invalid,
 * or an upload size is missing or invalid
 * @throws ResourceNotFoundException if the recipe belongs to another user
 */
suspend fun RecipeService.uploadImages(
    recipeId: UUID,
    userPrincipal: UserPrincipal,
    imageIds: Set<String>,
    imageSizes: Map<String, Long>
): Set<ImageUploadResponse> {
    if (imageIds.size > MAX_RECIPE_IMAGES) {
        throw BadRequestException("Only $MAX_RECIPE_IMAGES images are allowed per recipe")
    }
    if (imageIds.any { imageId -> runCatching { UUID.fromString(imageId) }.isFailure }) {
        throw BadRequestException("Every image id must be a valid UUID")
    }

    withContext(Dispatchers.IO) {
        val owner = Service.dsl.select(RECIPES.USER_ID)
            .from(RECIPES)
            .where(RECIPES.ID.eq(recipeId))
            .fetchOne(RECIPES.USER_ID)
        if (owner != null && owner != userPrincipal.id) {
            throw ResourceNotFoundException("Recipe with that id does not exist")
        }
        Service.dsl.requireActiveRecipeImageIds(userPrincipal.id, recipeId, imageIds)
    }

    val uploaded = Service.s3Service.findUploadedRecipeImages(recipeId, userPrincipal.id, imageIds)
    val missingImageIds = imageIds - uploaded.keys

    val grants = missingImageIds.mapTo(mutableSetOf()) { imageId ->
        val sizeBytes = imageSizes[imageId]
            ?: throw BadRequestException("Upload size is required for image $imageId")

        val objectKey = Service.s3Service.recipeImageObjectKey(
            userId = userPrincipal.id.toString(),
            recipeId = recipeId.toString(),
            imageId = imageId
        )

        ImageUploadResponse(
            imageId = imageId,
            uploadUrl = Service.s3Service.getPresignedUrl(
                operation = PresignedOperation.PUT,
                objectKey = objectKey,
                sizeBytes = sizeBytes
            ),
            headers = mapOf(
                "Content-Type" to "image/png",
                "If-None-Match" to "*"
            )
        )
    }

    withContext(Dispatchers.IO) {
        Service.dsl.transaction { configuration ->
            DSL.using(configuration).trackRecipeUploads(userPrincipal.id, recipeId, imageIds)
        }
    }
    return grants
}
