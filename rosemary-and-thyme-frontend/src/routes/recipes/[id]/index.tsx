import type { StartRequestEvent } from "@solidjs/vite-plugin"
import { getRequestEvent } from "@solidjs/web"
import ErrorPage from "../../../pages/shared/error-page/errorPage"
import { useParams } from "@solidjs/router"
import RecipeProvider from "../../../pages/recipe-page/recipeContext"
import { Errored, Loading } from "solid-js"
import RouteError from "../../../pages/shared/error-page/routeError"
import UserProvider from "../../../pages/shared/user-context/userContext"
import RecipeContent from "../../../pages/recipe-page/recipeContent"

function MissingRecipe() {
  const event = getRequestEvent() as StartRequestEvent | undefined
  if (event) event.response.status = 404

  return (
    <ErrorPage status={404} title="Recipe not found">
      <a href="/recipes" class="inline-flex min-h-11 items-center underline underline-offset-4">Browse recipes</a>
    </ErrorPage>
  )
}

/** Loads the requested recipe and provides the session for the viewer. */
export default function RecipePage() {
  const params = useParams()

  return (
    <main>
      <Errored fallback={(error, reset) => (<RouteError error={error()} reset={reset} notFoundTitle="Recipe not found" />)}>
        <Loading on={params.id} fallback={<p>Loading...</p>}>
          <UserProvider>
            <RecipeProvider id={params.id ?? ""} onMissing={() => <MissingRecipe />}>
              <RecipeContent />
            </RecipeProvider>
          </UserProvider>
        </Loading>
      </Errored>
    </main>
  )
}
