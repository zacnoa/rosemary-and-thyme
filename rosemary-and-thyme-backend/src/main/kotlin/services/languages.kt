package rosemary_and_thyme.services

import io.ktor.server.plugins.BadRequestException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import kotlinx.serialization.Serializable
import rosemary_and_thyme.jooq.app_auth.tables.references.USERS
import rosemary_and_thyme.jooq.public.tables.references.LANGUAGES
import java.util.UUID

@Serializable
data class Language(val code: String, val name: String, val nativeName: String)

@Serializable
data class LanguagePreference(val language: String?)

suspend fun languages(): List<Language> = withContext(Dispatchers.IO) {
    Service.dsl.select(LANGUAGES.CODE, LANGUAGES.NAME, LANGUAGES.NATIVE_NAME)
        .from(LANGUAGES)
        .orderBy(LANGUAGES.NAME)
        .fetch { Language(checkNotNull(it.value1()), checkNotNull(it.value2()), checkNotNull(it.value3())) }
}

suspend fun requireLanguage(code: String) {
    val valid = code.matches(Regex("[a-z]{2,3}")) && withContext(Dispatchers.IO) {
        Service.dsl.fetchExists(LANGUAGES, LANGUAGES.CODE.eq(code))
    }
    if (!valid) throw BadRequestException("Unsupported language")
}

suspend fun UserService.updateLanguage(userId: UUID, code: String?) {
    if (code != null) requireLanguage(code)
    withContext(Dispatchers.IO) {
        Service.dsl.update(USERS)
            .set(USERS.PREFERRED_LANGUAGE, code)
            .where(USERS.ID.eq(userId))
            .execute()
    }
}
