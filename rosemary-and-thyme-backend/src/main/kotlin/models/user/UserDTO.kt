package rosemary_and_thyme.models.user

import kotlinx.serialization.Serializable

/**
 * Public account information returned for an authenticated user.
 *
 * @property id user identifier serialized as a UUID string
 * @property username username used for display
 * @property email email address associated with the account
 * @property deletionScheduledFor earliest time the account can be deleted, in ISO 8601 format
 */
@Serializable
data class UserDTO(
    val id: String,
    val preferredLanguage: String?,
    val username: String,
    val email: String,
    val deletionScheduledFor: String?
)
