package rosemary_and_thyme.modules

import io.ktor.server.application.Application
import io.ktor.server.application.log
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import org.jooq.exception.DataAccessException
import rosemary_and_thyme.services.Service
import rosemary_and_thyme.services.cron_service.deleteRemovedRecipeImages
import rosemary_and_thyme.services.cron_service.deleteRequestedUsers
import kotlin.time.Duration.Companion.days
import kotlin.time.Duration.Companion.minutes

/** Refreshes ingredient vectors, deletes accounts and processes queued R2 cleanup while the application is running. */
fun Application.configureCron() {
    launch(Dispatchers.IO) {
        while (isActive) {
            try {
                Service.cronService.deleteRequestedUsers()
            } catch (error: DataAccessException) {
                log.error("Scheduled account deletion failed", error)
            }
            try {
                val changed = Service.dsl.fetchValue("select public.refresh_recipe_ingredients()")
                log.info("Refreshed {} recipe ingredient vectors", changed)
            } catch (error: DataAccessException) {
                log.error("Scheduled ingredient refresh failed", error)
            }
            delay(1.days)
        }
    }

    launch(Dispatchers.IO) {
        while (isActive) {
            try {
                Service.cronService.deleteRemovedRecipeImages()
            } catch (error: CancellationException) {
                throw error
            } catch (error: Exception) {
                log.error("Scheduled recipe image cleanup failed", error)
            }
            delay(1.minutes)
        }
    }
}
