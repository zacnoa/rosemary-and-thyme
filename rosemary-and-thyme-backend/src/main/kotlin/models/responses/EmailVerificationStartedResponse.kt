package rosemary_and_thyme.models.responses

import kotlinx.serialization.Serializable

@Serializable
data class EmailVerificationStartedResponse(val emailSent: Boolean)
