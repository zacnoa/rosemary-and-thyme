package rosemary_and_thyme

import io.ktor.client.request.get
import io.ktor.http.HttpStatusCode
import io.ktor.server.config.MapApplicationConfig
import io.ktor.server.testing.testApplication
import rosemary_and_thyme.modules.configureAuthentication
import rosemary_and_thyme.modules.configureRouting
import rosemary_and_thyme.modules.configureSession
import kotlin.test.Test
import kotlin.test.assertEquals

class ServerTest {
    @Test
    fun `test root endpoint`() = testApplication {
        environment { config = MapApplicationConfig() }
        application {
            configureSession()
            configureAuthentication()
            configureRouting()
        }

        assertEquals(HttpStatusCode.OK, client.get("/").status)
    }
}
