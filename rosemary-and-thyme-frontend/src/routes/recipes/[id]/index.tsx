import { useParams } from "@solidjs/router";
import RecipeProvider, { RecipeContext } from "../../../pages/recipe-page/recipeContext";
import { Errored, Loading, onCleanup, useContext } from "solid-js";
import RouteError from "../../../pages/shared/error-page/routeError";
import UserProvider from "../../../pages/shared/user-context/userContext";
import NotificationProvider from "../../../pages/shared/notification-context/notificationContext";
import RecipeContent from "../../../pages/recipe-page/recipeContent";





/** Loads the requested recipe and provides the session and notifications for the viewer. */
export default function RecipePage() {
  onCleanup(() => console.debug("RecipeViewer disposed"))


  const params = useParams()

  return (
    <main>
      <Errored fallback={(error, reset) => (<RouteError error={error()} reset={reset} />)}>
        <Loading on={params.id} fallback={<p>Loading...</p>}>
          <UserProvider>
            <RecipeProvider id={params.id ?? ""}>
              <NotificationProvider>
                <RecipeContent />
              </NotificationProvider>
            </RecipeProvider>
          </UserProvider>
        </Loading>
      </Errored>
    </main>
  )
}
