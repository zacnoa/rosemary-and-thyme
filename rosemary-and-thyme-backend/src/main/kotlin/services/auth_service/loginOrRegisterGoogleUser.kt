package rosemary_and_thyme.services.auth_service

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.jooq.DSLContext
import org.jooq.impl.DSL
import rosemary_and_thyme.jooq.app_auth.tables.references.OAUTH_IDENTITIES
import rosemary_and_thyme.jooq.app_auth.tables.references.USERS
import rosemary_and_thyme.models.exceptions.AuthenticationException
import rosemary_and_thyme.models.user.UserPrincipal
import rosemary_and_thyme.models.user.toUserPrincipal
import rosemary_and_thyme.services.AuthService
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.UsernameService
import java.util.UUID

private const val GOOGLE_PROVIDER = "google"
private const val USERNAME_INSERT_ATTEMPTS = 3

/** Signs in an existing Google subject or creates an account for an unused email. */
suspend fun AuthService.loginOrRegisterGoogleUser(subject: String, email: String): UserPrincipal {
    val normalizedEmail = normalizeGoogleEmail(email)

    return withContext(Dispatchers.IO) {
        Service.dsl.transactionResult { configuration ->
            val tx = DSL.using(configuration)
            tx.findGoogleUser(subject)?.let { return@transactionResult it }

            repeat(USERNAME_INSERT_ATTEMPTS) {
                val username = UsernameService.generateUsername()
                val userId = tx.insertInto(USERS)
                    .set(USERS.USERNAME, username)
                    .set(USERS.USERNAME_NORMALIZED, username)
                    .set(USERS.EMAIL, normalizedEmail)
                    .set(USERS.EMAIL_VERIFIED, true)
                    .onConflictDoNothing()
                    .returning(USERS.ID)
                    .fetchOne(USERS.ID)

                if (userId != null) {
                    tx.insertGoogleIdentity(subject, userId)
                    val user = checkNotNull(tx.findGoogleUser(subject))
                    if (user.id != userId) {
                        // A concurrent callback registered the same subject under a different email.
                        tx.deleteFrom(USERS).where(USERS.ID.eq(userId)).execute()
                    }
                    return@transactionResult user
                }

                tx.findGoogleUser(subject)?.let { return@transactionResult it }
                if (tx.fetchExists(USERS, DSL.lower(USERS.EMAIL).eq(normalizedEmail))) {
                    throw AuthenticationException("Sign in to your existing account and link Google first")
                }
            }

            error("Could not generate a unique username for Google registration")
        }
    }
}

/** Links a verified Google subject to a signed-in account after checking its verified email. */
suspend fun AuthService.linkGoogleUser(subject: String, email: String, user: UserPrincipal) {
    val normalizedEmail = normalizeGoogleEmail(email)
    withContext(Dispatchers.IO) {
        Service.dsl.transaction { configuration ->
            val tx = DSL.using(configuration)
            val account = tx.select(USERS.ID)
                .from(USERS)
                .where(USERS.ID.eq(user.id))
                .and(USERS.EMAIL_VERIFIED.eq(true))
                .and(DSL.lower(USERS.EMAIL).eq(normalizedEmail))
                .forUpdate()
                .fetchOne()
            if (account == null) {
                throw AuthenticationException("Google must match the verified email on your account")
            }

            tx.insertGoogleIdentity(subject, user.id)
            if (tx.findGoogleUser(subject)?.id != user.id) {
                throw AuthenticationException("This Google identity is already linked to another account")
            }
        }
    }
}

private fun normalizeGoogleEmail(email: String): String =
    email.trim().lowercase().takeIf { it.isNotBlank() && it.length <= 255 }
        ?: throw AuthenticationException("Google did not provide a valid email")

private fun DSLContext.findGoogleUser(subject: String): UserPrincipal? =
    select(USERS.ID, USERS.EMAIL, USERS.USERNAME, USERS.PREFERRED_LANGUAGE)
        .from(OAUTH_IDENTITIES)
        .join(USERS).on(USERS.ID.eq(OAUTH_IDENTITIES.USER_ID))
        .where(OAUTH_IDENTITIES.PROVIDER.eq(GOOGLE_PROVIDER))
        .and(OAUTH_IDENTITIES.PROVIDER_SUBJECT.eq(subject))
        .fetchOneInto(USERS)
        ?.toUserPrincipal()

private fun DSLContext.insertGoogleIdentity(subject: String, userId: UUID) {
    insertInto(OAUTH_IDENTITIES)
        .set(OAUTH_IDENTITIES.PROVIDER, GOOGLE_PROVIDER)
        .set(OAUTH_IDENTITIES.PROVIDER_SUBJECT, subject)
        .set(OAUTH_IDENTITIES.USER_ID, userId)
        .onConflict(OAUTH_IDENTITIES.PROVIDER, OAUTH_IDENTITIES.PROVIDER_SUBJECT)
        .doNothing()
        .execute()
}
