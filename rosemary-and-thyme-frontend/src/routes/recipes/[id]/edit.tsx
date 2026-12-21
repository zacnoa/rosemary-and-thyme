import { useParams } from "@solidjs/router"
import { Errored, Loading, Show, useContext } from "solid-js"
import RecipeProvider, { RecipeContext } from "../../../pages/recipe-page/recipeContext"
import RecipeEdit from "../../../pages/recipe-page/recipeEdit"
import RecipeSaveDock from "../../../pages/recipe-page/recipeSaveDock"
import DockProvider from "../../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../../pages/shared/dock-context/dockNavigation"
import RouteError from "../../../pages/shared/error-page/routeError"
import RouteRedirect from "../../../pages/shared/routeRedirect"
import RequireUser from "../../../pages/shared/user-context/requireUser"
import UserProvider from "../../../pages/shared/user-context/userContext"

/** Loads the session before requesting the recipe for editing. */
export default function RecipeEditor() {
  const params = useParams()
  const viewerPath = () => `/recipes/${encodeURIComponent(params.id ?? "")}`

  return (
    <main>
      <Errored fallback={(error, reset) => <RouteError error={error()} reset={reset} notFoundTitle="Recipe is not found" />}>
        <Loading on={params.id} fallback={<p>Loading...</p>}>
          <UserProvider>
            <RequireUser>
              {user => (
                <RecipeProvider
                  id={params.id ?? ""}
                  onMissing={() => <RouteRedirect href={viewerPath()} label="Back to recipe" />}
                >
                  <RecipeEditorAccess userId={user.id} />
                </RecipeProvider>
              )}
            </RequireUser>
          </UserProvider>
        </Loading>
      </Errored>
    </main>
  )
}

function RecipeEditorAccess(props: { userId: string }) {
  const { recipe } = useContext(RecipeContext)

  return (
    <Show
      when={props.userId === recipe.userId}
      fallback={<RouteRedirect href={`/recipes/${encodeURIComponent(recipe.id)}`} label="Back to recipe" />}
    >
      <DockProvider>
        <DockNavigation />
        <RecipeSaveDock />
        <RecipeEdit />
      </DockProvider>
    </Show>
  )
}
