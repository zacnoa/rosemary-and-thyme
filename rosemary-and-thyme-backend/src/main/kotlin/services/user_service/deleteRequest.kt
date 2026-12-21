package rosemary_and_thyme.services.user_service

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.impl.DSL.coalesce
import rosemary_and_thyme.jooq.app_auth.tables.references.USERS
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.UserService
import java.time.OffsetDateTime
import java.time.ZoneOffset


/**
 * Schedules deletion and preserves the original request time on repeat submissions.
 *
 * @param user authenticated account requesting deletion
 * @return the stored deletion request timestamp
 */
suspend fun UserService.requestUserDelete(user: UserPrincipal): OffsetDateTime = withContext(Dispatchers.IO) {
    val requestedAt = USERS.DELETION_REQUESTED_AT
    val updated = Service.dsl.update(USERS)
        .set(requestedAt, coalesce(requestedAt, OffsetDateTime.now(ZoneOffset.UTC)))
        .where(USERS.ID.eq(user.id))
        .returning(requestedAt)
        .fetchOne()

    checkNotNull(updated?.deletionRequestedAt) { "Expected a deletion timestamp for the authenticated account" }
}

/**
 * Cancels a pending account-deletion request.
 *
 * @param user user whose deletion timestamp should be cleared
 * @return the number of updated rows
 * @throws IllegalStateException if exactly one account was not updated
 */
suspend fun UserService.cancelUserDelete(user:UserPrincipal) = withContext(Dispatchers.IO) {
   Service.dsl.update(USERS)
        .setNull(USERS.DELETION_REQUESTED_AT)
        .where(USERS.ID.eq(user.id))
       .execute().also{affectedRows->
           check(affectedRows==1){
               "Expected one affecter row, but updated $affectedRows"
           }
       }
}

