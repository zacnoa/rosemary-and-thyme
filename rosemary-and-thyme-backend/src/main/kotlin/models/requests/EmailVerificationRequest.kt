package rosemary_and_thyme.models.requests

import kotlinx.serialization.Serializable

@Serializable
data class ResendEmailVerificationRequest(val email: String)

@Serializable
data class ConfirmEmailVerificationRequest(val email: String, val code: String)
