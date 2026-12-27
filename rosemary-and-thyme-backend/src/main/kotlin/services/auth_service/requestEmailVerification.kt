package rosemary_and_thyme.services.auth_service

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.DSLContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.app_auth.tables.references.EMAIL_VERIFICATION_TOKENS
import rosemary_and_thyme.jooq.app_auth.tables.references.USERS
import rosemary_and_thyme.services.AuthService
import rosemary_and_thyme.services.CryptoService
import rosemary_and_thyme.services.Service
import java.time.OffsetDateTime
import java.util.UUID

class EmailVerificationDelivery(val email: String, val code: String)

internal fun DSLContext.issueVerificationCode(userId: UUID, email: String): EmailVerificationDelivery {
    val tokens = EMAIL_VERIFICATION_TOKENS
    val previous = select(tokens.TOKEN_HASH).from(tokens)
        .where(tokens.USER_ID.eq(userId))
        .fetchOne(tokens.TOKEN_HASH)
    var code: String
    var hash: String
    do {
        code = CryptoService.generateEmailVerificationCode()
        hash = CryptoService.sha256("$userId:$code")
    } while (hash == previous)

    val now = OffsetDateTime.now()
    insertInto(tokens)
        .set(tokens.USER_ID, userId)
        .set(tokens.TOKEN_HASH, hash)
        .set(tokens.CREATED_AT, now)
        .set(tokens.EXPIRES_AT, now.plusMinutes(5))
        .onConflict(tokens.USER_ID).doUpdate()
        .set(tokens.TOKEN_HASH, hash)
        .set(tokens.CREATED_AT, now)
        .set(tokens.EXPIRES_AT, now.plusMinutes(5))
        .execute()
    return EmailVerificationDelivery(email, code)
}

suspend fun AuthService.resendEmailVerification(email: String): EmailVerificationDelivery? {
    val normalized = email.trim().lowercase()
    if (normalized.isBlank() || normalized.length > 255 || '\u0000' in normalized) {
        throw BadRequestException("A valid email address is required")
    }
    return withContext(Dispatchers.IO) {
        Service.dsl.transactionResult { configuration ->
            val tx = DSL.using(configuration)
            val userId = tx.select(USERS.ID).from(USERS)
                .where(DSL.lower(USERS.EMAIL).eq(normalized))
                .and(USERS.EMAIL_VERIFIED.eq(false))
                .forUpdate()
                .fetchOne(USERS.ID) ?: return@transactionResult null
            tx.issueVerificationCode(userId, normalized)
        }
    }
}
