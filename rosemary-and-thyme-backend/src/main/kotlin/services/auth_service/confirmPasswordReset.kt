package rosemary_and_thyme.services.auth_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.app_auth.tables.references.PASSWORD_RESET_TOKENS
import rosemary_and_thyme.jooq.app_auth.tables.references.SESSIONS
import rosemary_and_thyme.jooq.app_auth.tables.references.USERS
import rosemary_and_thyme.jooq.app_auth.tables.references.EMAIL_VERIFICATION_TOKENS
import rosemary_and_thyme.services.AuthService
import rosemary_and_thyme.services.CryptoService
import rosemary_and_thyme.services.Service
import java.time.OffsetDateTime

suspend fun AuthService.confirmPasswordReset(token: String, newPassword: String) {
    if (!Regex("^[A-Za-z0-9_-]{43}$").matches(token)) {
        throw invalidResetToken()
    }
    if (newPassword.isBlank() || newPassword.length > 1024) {
        throw BadRequestException("Password must not be blank or longer than 1024 characters")
    }
    val tokenHash = CryptoService.sha256(token)

    val userId = withContext(Dispatchers.IO) {
        Service.dsl.select(PASSWORD_RESET_TOKENS.USER_ID)
            .from(PASSWORD_RESET_TOKENS)
            .where(PASSWORD_RESET_TOKENS.TOKEN_HASH.eq(tokenHash))
            .and(PASSWORD_RESET_TOKENS.EXPIRES_AT.gt(OffsetDateTime.now()))
            .fetchOne(PASSWORD_RESET_TOKENS.USER_ID)
            ?: throw invalidResetToken()
    }

    val passwordHash = CryptoService.hashPassword(newPassword)

    withContext(Dispatchers.IO) {
        val reset = Service.dsl.transactionResult { configuration ->
            val tx = DSL.using(configuration)

            // Serialize different reset tokens for the same user before touching token rows.
            tx.select(USERS.ID).from(USERS).where(USERS.ID.eq(userId))
                .forUpdate().fetchOne() ?: return@transactionResult false

            val consumed = tx.deleteFrom(PASSWORD_RESET_TOKENS)
                .where(PASSWORD_RESET_TOKENS.USER_ID.eq(userId))
                .and(PASSWORD_RESET_TOKENS.TOKEN_HASH.eq(tokenHash))
                .and(PASSWORD_RESET_TOKENS.EXPIRES_AT.gt(OffsetDateTime.now()))
                .execute()
            if (consumed != 1) return@transactionResult false

            check(
                tx.update(USERS)
                    .set(USERS.PASSWORD, passwordHash)
                    .set(USERS.EMAIL_VERIFIED, true)
                    .where(USERS.ID.eq(userId))
                    .execute() == 1
            ) { "The password could not be updated" }

            tx.deleteFrom(EMAIL_VERIFICATION_TOKENS)
                .where(EMAIL_VERIFICATION_TOKENS.USER_ID.eq(userId))
                .execute()
            tx.update(SESSIONS)
                .set(SESSIONS.REVOKED, true)
                .where(SESSIONS.USER_ID.eq(userId))
                .and(SESSIONS.REVOKED.eq(false))
                .execute()
            true
        }
        if (!reset) throw invalidResetToken()
    }
}

/** Returns the same error for all rejected reset tokens to avoid revealing token state. */
private fun invalidResetToken() = BadRequestException("The password reset token is invalid or expired")
