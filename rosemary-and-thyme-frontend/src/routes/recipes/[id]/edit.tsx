import { useParams } from "@solidjs/router"
import { Errored, Loading } from "solid-js"
import RouteError from "../../../pages/shared/error-page/routeError"
import UserProvider from "../../../pages/shared/user-context/userContext"
import RecipeProvider from "../../../pages/recipe-page/recipeContext"
import RecipeEdit from "../../../pages/recipe-page/recipeEdit"

/** Loads the requested recipe and session for the editor route. */
export default function RecipeEditor() {
  const params = useParams()

  return (
    <main>
      <Errored fallback={(error, reset) => (<RouteError error={error()} reset={reset} />)}>
        <Loading on={params.id} fallback={<p>Loading...</p>}>
          <UserProvider>
            <RecipeProvider id={params.id ?? ""}>
              <RecipeEdit/>
            </RecipeProvider>
          </UserProvider>
        </Loading>
      </Errored>
    </main>
  )
}
