package rosemary_and_thyme.services.auth_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.app_auth.tables.references.EMAIL_VERIFICATION_TOKENS
import rosemary_and_thyme.jooq.app_auth.tables.references.USERS
import rosemary_and_thyme.models.auth.UserSession
import rosemary_and_thyme.services.AuthService
import rosemary_and_thyme.services.CryptoService
import rosemary_and_thyme.services.Service
import java.time.OffsetDateTime

suspend fun AuthService.confirmEmailVerification(email: String, code: String): UserSession {
    val normalized = email.trim().lowercase()
    if (normalized.length !in 1..255 || '\u0000' in normalized || !code.matches(Regex("[0-9]{6}"))) {
        throw invalidVerificationCode()
    }
    return withContext(Dispatchers.IO) {
        Service.dsl.transactionResult { configuration ->
            val tx = DSL.using(configuration)
            val userId = tx.select(USERS.ID).from(USERS)
                .where(DSL.lower(USERS.EMAIL).eq(normalized))
                .and(USERS.EMAIL_VERIFIED.eq(false))
                .forUpdate()
                .fetchOne(USERS.ID) ?: return@transactionResult null

            val tokens = EMAIL_VERIFICATION_TOKENS
            val consumed = tx.deleteFrom(tokens)
                .where(tokens.USER_ID.eq(userId))
                .and(tokens.TOKEN_HASH.eq(CryptoService.sha256("$userId:$code")))
                .and(tokens.EXPIRES_AT.gt(OffsetDateTime.now()))
                .execute()
            if (consumed != 1) return@transactionResult null

            tx.update(USERS).set(USERS.EMAIL_VERIFIED, true).where(USERS.ID.eq(userId)).execute()
            createSession(userId, tx)
        } ?: throw invalidVerificationCode()
    }
}

private fun invalidVerificationCode() = BadRequestException("The email verification code is invalid or expired")
