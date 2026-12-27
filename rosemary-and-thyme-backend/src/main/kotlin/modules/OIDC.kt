package rosemary_and_thyme.modules

import io.ktor.server.application.Application
import io.ktor.server.application.install
import io.ktor.server.auth.oidc.Oidc
import io.ktor.server.response.respondRedirect
import io.ktor.server.sessions.clear
import io.ktor.server.sessions.get
import io.ktor.server.sessions.sessions
import io.ktor.server.sessions.set
import io.ktor.utils.io.ExperimentalKtorApi
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import kotlinx.serialization.Serializable
import rosemary_and_thyme.models.auth.UserSession
import rosemary_and_thyme.models.exceptions.AuthenticationException
import rosemary_and_thyme.services.CryptoService
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.auth_service.authenticateSession
import rosemary_and_thyme.services.auth_service.createSession
import rosemary_and_thyme.services.auth_service.linkGoogleUser
import rosemary_and_thyme.services.auth_service.loginOrRegisterGoogleUser

@Serializable
internal data class GoogleLinkIntent(val sessionHash: String)

/** Configures one Google OAuth provider for sign-in and explicit account linking. */
@OptIn(ExperimentalKtorApi::class)
suspend fun Application.configureOIDC() {
    val oidc = install(Oidc)
    val config = environment.config.config("google")
    val clientId = config.property("clientId").getString()
    val clientSecret = config.property("clientSecret").getString()
    val frontendUrl = environment.config.property("frontend.url").getString()

    oidc.identityProvider("google") {
        issuer = config.propertyOrNull("issuer")?.getString() ?: "https://accounts.google.com"
        oauth {
            this.clientId = clientId
            this.clientSecret = clientSecret
            scopes = listOf("openid", "email", "profile")
            disableSessions()

            onAuthenticated { token ->
                val userInfo = token.userInfo
                val email = verifiedGoogleEmail(userInfo.email, userInfo.emailVerified)
                val linkIntent = call.sessions.get<GoogleLinkIntent>()

                if (linkIntent != null) {
                    call.sessions.clear<GoogleLinkIntent>()
                    val session = call.sessions.get<UserSession>()
                        ?.takeIf { CryptoService.sha256(it.cookie) == linkIntent.sessionHash }
                        ?: throw AuthenticationException("Sign in again before linking a Google identity")
                    val user = Service.authService.authenticateSession(session.cookie)
                        ?: throw AuthenticationException("Sign in again before linking a Google identity")
                    Service.authService.linkGoogleUser(userInfo.subject, email, user)
                } else {
                    val user = Service.authService.loginOrRegisterGoogleUser(userInfo.subject, email)
                    val session = withContext(Dispatchers.IO) {
                        Service.authService.createSession(user.id)
                    }
                    call.sessions.set(session)
                }

                call.respondRedirect(frontendUrl)
            }
        }
    }
}

private fun verifiedGoogleEmail(email: String?, verified: Boolean?): String =
    email?.takeIf { verified == true }
        ?: throw AuthenticationException("Google did not provide a verified email")
