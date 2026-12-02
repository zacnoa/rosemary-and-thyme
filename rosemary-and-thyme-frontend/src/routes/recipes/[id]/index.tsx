import { useParams } from "@solidjs/router";
import RecipeProvider, { RecipeContext } from "../../../pages/recipe-page/recipeContext";
import { Errored, Loading, onCleanup, useContext } from "solid-js";
import RouteError from "../../../pages/shared/error-page/routeError";
import { Title } from "@solidjs/meta";
import UserProvider from "../../../pages/shared/user-context/userContext";




function RecipeContent() {
  const store = useContext(RecipeContext)

  return (
    <>
      <Title>{store.recipe.title}</Title>
      <pre>
        {store ? JSON.stringify(store.recipe, null, 2) : "RecipeContext nedostaje"}
      </pre>
    </>
  )
}
export default function RecipeViewer() {
  onCleanup(() => console.debug("RecipeViewer disposed"))


  const params = useParams()

  return (
    <>
      <Errored fallback={(error, reset) => (<RouteError error={error()} reset={reset} />)}>
        <Loading on={params.id} fallback={<p>Loading...</p>}>
          <UserProvider>
            <RecipeProvider id={params.id ?? ""}>
              <RecipeContent />
            </RecipeProvider>
          </UserProvider>
        </Loading>
      </Errored>
    </>
  )
}
