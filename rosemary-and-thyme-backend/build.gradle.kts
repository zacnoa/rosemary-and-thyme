
plugins {
    alias(libs.plugins.kotlin.jvm)
    alias(libs.plugins.kotlin.serialization)
    alias(ktorLibs.plugins.ktor)
    alias(libs.plugins.jooq.codegen)
}

group = "rosemary_and_thyme"
version = "1.0.0-SNAPSHOT"

application {
    mainClass = "io.ktor.server.netty.EngineMain"
}

val localEnvFile = layout.projectDirectory.file(".env").asFile

tasks.named<JavaExec>("run") {
    doFirst {
        if (localEnvFile.isFile) {
            localEnvFile.useLines { lines ->
                lines.forEachIndexed { index, rawLine ->
                    val line = rawLine.trim()
                    if (line.isEmpty() || line.startsWith("#")) return@forEachIndexed

                    val separator = line.indexOf('=')
                    val key = line.substringBefore('=').trim()
                    require(separator > 0 && key.matches(Regex("[A-Za-z_][A-Za-z0-9_]*"))) {
                        "Invalid environment assignment in .env at line ${index + 1}"
                    }

                    val value = line.substring(separator + 1).trim()
                    if (key !in environment) {
                        environment(key, value.removeSurrounding("\"").removeSurrounding("'"))
                    }
                }
            }
        }
    }
}

val jooqSources = layout.buildDirectory.dir("generated-src/jooq/main")

kotlin {
    jvmToolchain(21)
    sourceSets.named("main") {
        kotlin.srcDir(jooqSources)
    }
}
dependencies {
    implementation(ktorLibs.server.config.yaml)
    
    implementation(ktorLibs.server.core)
    implementation(ktorLibs.server.netty)

    implementation(ktorLibs.server.auth)
    implementation(ktorLibs.server.sessions)
    implementation(ktorLibs.server.statusPages)
    implementation(ktorLibs.server.auth.oidc)
    runtimeOnly(ktorLibs.client.java)

    implementation(ktorLibs.server.contentNegotiation)
    implementation(ktorLibs.serialization.kotlinx.json)

    implementation(libs.spring.security.crypto)
    runtimeOnly(libs.spring.core)
    implementation(libs.password4j)
    implementation(libs.jooq)
    implementation(libs.jooq.kotlin)
    implementation(libs.logback.classic)
    implementation(libs.aws.s3)
    implementation(libs.java.jwt)
    implementation(libs.resend)

    runtimeOnly(libs.postgresql)
    jooqCodegen(libs.postgresql)

    implementation(libs.hikari) 





    testImplementation(kotlin("test"))
    testImplementation(ktorLibs.server.testHost)
}
jooq {
    configuration {
        jdbc {
            driver = "org.postgresql.Driver"

            url = System.getenv("DB_URL")
                ?: "jdbc:postgresql://localhost:5432/rosemary_and_thyme"

            user = System.getenv("DB_USER")
                ?: "user"

            password = System.getenv("DB_PASSWORD")
                ?: "password"
        }

        generator {
            name = "org.jooq.codegen.KotlinGenerator"

            database {
                name = "org.jooq.meta.postgres.PostgresDatabase"

                includes = ".*"
                excludes = "flyway_schema_history"

                schemata {
                    schema {
                        inputSchema = "public"
                    }

                    schema {
                        inputSchema = "app_auth"
                    }
                }
            }

            target {
                packageName = "rosemary_and_thyme.jooq"

                directory = jooqSources.get().asFile.path
            }
        }
    }
}
