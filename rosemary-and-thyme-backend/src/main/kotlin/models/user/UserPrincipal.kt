package rosemary_and_thyme.models.user

import rosemary_and_thyme.jooq.app_auth.tables.records.UsersRecord
import java.time.OffsetDateTime
import java.util.UUID

const val ACCOUNT_DELETION_GRACE_DAYS = 30L

/**
 * Authenticated user identity attached to a protected Ktor call.
 *
 * @property id internal UUID of the authenticated user
 * @property username username used for display
 * @property email email address associated with the account
 * @property deletionRequestedAt timestamp of the active deletion request, if any
 */
data class UserPrincipal(
    val id: UUID,
    val username: String,
    val email: String,
    val preferredLanguage: String?,
    val deletionRequestedAt: OffsetDateTime?
) {
    /**
     * Converts this principal to its serializable response model.
     *
     * @return a [UserDTO] containing the principal's public account data
     */
    fun toDTO(): UserDTO = UserDTO(
        preferredLanguage = preferredLanguage,
        id = id.toString(),
        username = username,
        email = email,
        deletionScheduledFor = deletionRequestedAt?.plusDays(ACCOUNT_DELETION_GRACE_DAYS)?.toInstant()?.toString()
    )

}

/**
 * Converts a database user record into an authenticated application principal.
 * Required user fields are checked at the persistence boundary so callers receive a complete principal.
 *
 * @return authenticated principal represented by this record
 * @throws IllegalStateException if a required user field is missing
 */
fun UsersRecord.toUserPrincipal(): UserPrincipal =
    UserPrincipal(
        preferredLanguage = preferredLanguage,
        id = checkNotNull(id) { "User record is missing an id" },
        username = checkNotNull(username) { "User record is missing a username" },
        email = checkNotNull(email) { "User record is missing an email" },
        deletionRequestedAt = deletionRequestedAt
    )
