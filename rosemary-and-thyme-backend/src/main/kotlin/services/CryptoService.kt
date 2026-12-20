package rosemary_and_thyme.services

import com.auth0.jwt.algorithms.Algorithm
import com.password4j.Argon2Function
import com.password4j.types.Argon2
import org.springframework.security.crypto.password.PasswordEncoder
import org.springframework.security.crypto.password4j.Argon2Password4jPasswordEncoder
import rosemary_and_thyme.services.recipe_service.RecipeFeedSort
import java.nio.charset.StandardCharsets
import java.security.KeyFactory
import java.security.MessageDigest
import java.security.SecureRandom
import java.security.interfaces.RSAPrivateKey
import java.security.spec.PKCS8EncodedKeySpec
import java.time.OffsetDateTime
import java.util.HexFormat
import java.util.UUID
import kotlin.io.encoding.Base64

/**
 * Provides password hashing, session token generation, JWT signing, and recipe cursor encoding.
 * The RSA signing algorithm must be initialized from application configuration before issuing JWTs.
 */
object CryptoService {

    private const val MEMORY_KIB = 19 * 1024
    private const val ITERATIONS = 2
    private const val PARALLELISM = 1
    private const val HASH_LENGTH = 32
    private const val TOKEN_LENGTH_BYTES = 32
    private var jwtAlgorithmNullable: Algorithm? = null

    private val secureRandom = SecureRandom()

    private val tokenEncoder =
        Base64.UrlSafe.withPadding(Base64.PaddingOption.ABSENT)

    private val passwordEncoder: PasswordEncoder =
        Argon2Password4jPasswordEncoder(
            Argon2Function.getInstance(
                MEMORY_KIB,
                ITERATIONS,
                PARALLELISM,
                HASH_LENGTH,
                Argon2.ID
            )
        )

    /**
     * RSA SHA-256 algorithm used to sign JWTs issued for the recipe media worker.
     *
     * @throws IllegalStateException if JWT signing has not been initialized
     */
    val jwtAlgorithm: Algorithm
        get() = checkNotNull(jwtAlgorithmNullable) { "JWT signing is not initialized" }

    /**
     * Encodes a password with Argon2id and a randomly generated salt.
     *
     * @param password plaintext password to encode
     * @return an encoded password containing the algorithm parameters and salt
     */
    fun hashPassword(password: String): String =
        checkNotNull(passwordEncoder.encode(password))

    /**
     * Verifies a plaintext password against an Argon2id-encoded password.
     *
     * @param password plaintext password to verify
     * @param passwordHash previously encoded password
     * @return `true` when the password matches the encoded value
     */
    fun matchesPassword(password: String, passwordHash: String): Boolean =
        passwordEncoder.matches(password, passwordHash)

    /**
     * Computes the SHA-256 digest of a UTF-8 string.
     *
     * @param value value to hash
     * @return the digest as a lowercase hexadecimal string
     */
    fun sha256(value: String): String {
        val bytes = MessageDigest.getInstance("SHA-256")
            .digest(value.toByteArray(StandardCharsets.UTF_8))

        return HexFormat.of().formatHex(bytes)
    }

    /**
     * Generates a cryptographically secure 256-bit session token.
     *
     * @return a URL-safe Base64 token without padding
     */
    fun generateRandomToken(): String {
        val tokenBytes = ByteArray(TOKEN_LENGTH_BYTES)
        secureRandom.nextBytes(tokenBytes)
        return tokenEncoder.encode(tokenBytes)
    }

    /** Generates a six-digit email verification code, preserving leading zeros. */
    fun generateEmailVerificationCode(): String =
        secureRandom.nextInt(1_000_000).toString().padStart(6, '0')

    /** Position of a recipe in a feed, including the optional ingredient rank when used. */
    data class RecipeFeedCursor(
        val sort: RecipeFeedSort,
        val value: String,
        val recipeId: UUID,
        val optionalRank: Int? = null,
    )

    /** Encodes the position as Base64URL, preserving the existing likes cursor format. */
    fun encodeRecipeFeedCursor(sort: RecipeFeedSort, value: String, recipeId: UUID, optionalRank: Int? = null): String =
        tokenEncoder.encode(
            when {
                optionalRank != null -> "${sort.parameter}|$value|$recipeId|$optionalRank"
                sort == RecipeFeedSort.MOST_LIKED -> "$value:$recipeId"
                else -> "${sort.parameter}|$value|$recipeId"
            }.encodeToByteArray()
        )

    /** Validates the cursor format, including the value used by the selected sort. */
    fun decodeRecipeFeedCursor(token: String): RecipeFeedCursor? {
        if (token.length > 128) return null

        return runCatching {
            val position = tokenEncoder.decode(token).decodeToString()
            val parts = position.split('|')
            if (parts.size == 1) {
                val legacy = position.split(':', limit = 2)
                if (legacy.size != 2 || (legacy[0].toIntOrNull() ?: -1) < 0) return@runCatching null
                return@runCatching RecipeFeedCursor(RecipeFeedSort.MOST_LIKED, legacy[0], UUID.fromString(legacy[1]))
            }
            if (parts.size !in 3..4) return@runCatching null

            val sort = RecipeFeedSort.entries.firstOrNull { it.parameter == parts[0] } ?: return@runCatching null
            val value = parts[1]
            when (sort) {
                RecipeFeedSort.MOST_LIKED, RecipeFeedSort.MOST_MADE ->
                    if ((value.toIntOrNull() ?: -1) < 0) return@runCatching null
                RecipeFeedSort.MOST_RECENT -> OffsetDateTime.parse(value)
            }
            val optionalRank = parts.getOrNull(3)?.let {
                it.toIntOrNull()?.takeIf { rank -> rank in 0..1 } ?: return@runCatching null
            }
            RecipeFeedCursor(sort, value, UUID.fromString(parts[2]), optionalRank)
        }.getOrNull()
    }

    /**
     * Initializes JWT signing from a Base64-encoded PKCS#8 RSA private key.
     *
     * @param privateKey Base64-encoded PKCS#8 RSA private key
     * @throws IllegalStateException if JWT signing has already been initialized
     */
    fun initializeJwtAlgorithm(privateKey: String) {
        check(jwtAlgorithmNullable == null) { "JWT signing has already been initialized" }
        val decoder = Base64
        val keyFactory = KeyFactory.getInstance("RSA")

        val signingKey = keyFactory.generatePrivate(PKCS8EncodedKeySpec(decoder.decode(privateKey))) as RSAPrivateKey

        jwtAlgorithmNullable = Algorithm.RSA256(null, signingKey)
    }
}
