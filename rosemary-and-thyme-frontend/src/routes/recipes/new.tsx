import { Title } from "@solidjs/meta"
import { Errored, Loading } from "solid-js"
import NewRecipePage from "../../pages/recipe-page/newRecipePage"
import RouteError from "../../pages/shared/error-page/routeError"
import RequireUser from "../../pages/shared/user-context/requireUser"
import UserProvider from "../../pages/shared/user-context/userContext"

export default function NewRecipeRoute() {
  return (
    <>
      <Title>New recipe | Rosemary &amp; Thyme</Title>
      <Errored fallback={(error, reset) => <RouteError error={error()} reset={reset} />}>
        <Loading fallback={<main class="px-4 py-8"><p role="status">Creating your recipe…</p></main>}>
          <UserProvider>
            <RequireUser>{() => <NewRecipePage />}</RequireUser>
          </UserProvider>
        </Loading>
      </Errored>
    </>
  )
}
