import { useParams } from "@solidjs/router";
import RecipeProvider from "../../../pages/recipe-page/recipeContext";
import { Errored, Loading, onCleanup } from "solid-js";
import RouteError from "../../../pages/shared/error-page/routeError";
import UserProvider from "../../../pages/shared/user-context/userContext";
import RecipeContent from "../../../pages/recipe-page/recipeContent";





/** Loads the requested recipe and provides the session for the viewer. */
export default function RecipePage() {
  onCleanup(() => console.debug("RecipeViewer disposed"))


  const params = useParams()

  return (
    <main>
      <Errored fallback={(error, reset) => (<RouteError error={error()} reset={reset} notFoundTitle="Recipe is not found" />)}>
        <Loading on={params.id} fallback={<p>Loading...</p>}>
          <UserProvider>
            <RecipeProvider id={params.id ?? ""}>
              <RecipeContent />
            </RecipeProvider>
          </UserProvider>
        </Loading>
      </Errored>
    </main>
  )
}
