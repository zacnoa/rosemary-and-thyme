package rosemary_and_thyme.services.s3_service

import aws.sdk.kotlin.services.s3.paginators.listObjectsV2Paginated
import kotlinx.coroutines.flow.firstOrNull
import rosemary_and_thyme.models.exceptions.RecipeImageUploadException
import rosemary_and_thyme.services.S3Service
import rosemary_and_thyme.services.Service
import java.util.UUID

/** Maximum accepted size of a recipe image in bytes. */
const val MAX_IMAGE_SIZE_BYTES = 10L * 1024 * 1024

/** Finds the requested images in R2, preserving their reported sizes. */
internal suspend fun S3Service.findUploadedRecipeImages(
    recipeId: UUID,
    userId: UUID,
    imageIds: Set<String>
): Map<String, Long> {
    if (imageIds.isEmpty()) return emptyMap()

    val prefix = recipeImageObjectKeyPrefix(userId.toString(), recipeId.toString())
    val uploaded = mutableMapOf<String, Long>()
    Service.s3Client.listObjectsV2Paginated {
        bucket = Service.s3Bucket
        this.prefix = prefix
    }.firstOrNull { page ->
        for (image in page.contents.orEmpty()) {
            val key = image.key ?: continue
            val imageId = key.removePrefix(prefix)
            if (imageId in imageIds) uploaded[imageId] = image.size ?: 0L
        }
        uploaded.size == imageIds.size
    }
    return uploaded
}

/** Verifies the existence and size of every image referenced by a recipe. */
suspend fun S3Service.verifyUploadedRecipeImages(recipeId: UUID, userId: UUID, imageIds: Set<String>) {
    val uploaded = findUploadedRecipeImages(recipeId, userId, imageIds)
    if (uploaded.size != imageIds.size) {
        throw RecipeImageUploadException("One or more expected recipe images are missing")
    }
    if (uploaded.values.any { it !in 1..MAX_IMAGE_SIZE_BYTES }) {
        throw RecipeImageUploadException("One or more recipe images have an invalid size")
    }
}
