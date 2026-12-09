package rosemary_and_thyme.services.auth_service

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import rosemary_and_thyme.jooq.app_auth.tables.references.SESSIONS
import rosemary_and_thyme.services.AuthService
import rosemary_and_thyme.services.CryptoService
import rosemary_and_thyme.services.Service

/**
 * Deletes the session identified by the current request's cookie.
 *
 * @param cookie raw token of the session to end
 */
suspend fun AuthService.logoutUser(cookie: String) {
    val sessionHash = CryptoService.sha256(cookie)
    withContext(Dispatchers.IO) {
        Service.dsl.deleteFrom(SESSIONS)
            .where(SESSIONS.SESSION_HASH.eq(sessionHash))
            .execute()
    }
}
