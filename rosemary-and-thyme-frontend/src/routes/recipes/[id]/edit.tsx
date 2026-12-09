import { useNavigate, useParams } from "@solidjs/router"
import { isServer } from "@solidjs/web"
import { createRenderEffect, Errored, Loading, onSettled, Show, useContext } from "solid-js"
import RouteError from "../../../pages/shared/error-page/routeError"
import UserProvider, { UserContext } from "../../../pages/shared/user-context/userContext"
import RecipeProvider, { RecipeContext } from "../../../pages/recipe-page/recipeContext"
import RecipeEdit from "../../../pages/recipe-page/recipeEdit"
import RecipeSaveDock from "../../../pages/recipe-page/recipeSaveDock"
import DockProvider from "../../../pages/shared/dock-context/dockContext"
import DockHome from "../../../pages/shared/dock-context/modules/dockHome"
import DockSearch from "../../../pages/shared/dock-context/modules/dockSearch"
import DockUser from "../../../pages/shared/dock-context/modules/dockUser"
import NotificationProvider from "../../../pages/shared/notification-context/notificationContext"

/** Loads the requested recipe and session for the editor route. */
export default function RecipeEditor() {
  const params = useParams()

  return (
    <main>
      <Errored fallback={(error, reset) => (<RouteError error={error()} reset={reset} />)}>
        <Loading on={params.id} fallback={<p>Loading...</p>}>
          <UserProvider>
            <RecipeProvider
              id={params.id ?? ""}
              onMissing={() => <RecipeViewerRedirect href={`/recipes/${encodeURIComponent(params.id ?? "")}`} />}
            >
              <RecipeEditorAccess />
            </RecipeProvider>
          </UserProvider>
        </Loading>
      </Errored>
    </main>
  )
}

function RecipeEditorAccess() {
  const { recipe } = useContext(RecipeContext)
  const user = useContext(UserContext)

  return (
    <Show
      when={Boolean(user()) && user()?.id === recipe.userId}
      fallback={<RecipeViewerRedirect href={`/recipes/${encodeURIComponent(recipe.id)}`} />}
    >
      <NotificationProvider>
        <DockProvider>
          <DockHome />
          <DockSearch />
          <DockUser />
          <RecipeSaveDock />
          <RecipeEdit />
        </DockProvider>
      </NotificationProvider>
    </Show>
  )
}

function RecipeViewerRedirect(props: { href: string }) {
  const navigate = useNavigate()
  if (isServer) {
    createRenderEffect(() => props.href, (href) => navigate(href, { replace: true }))
  } else {
    onSettled(() => { navigate(props.href, { replace: true }) })
  }

  return <a href={props.href} class="inline-flex min-h-11 items-center px-4 underline underline-offset-4">Back to recipe</a>
}
