import { Match, Switch, useContext } from "solid-js"
import Button from "../shared/button"
import { accentButtonDecoration } from "../shared/styles/buttonStyles"
import { CreateRecipeContext } from "./createRecipeContext"

export default function NewRecipePage() {
  const { state, start } = useContext(CreateRecipeContext)
  const pageLayout = "mx-auto w-full max-w-2xl space-y-3 px-4 py-8 sm:px-6 sm:py-12"
  const linkLayout = "inline-flex min-h-11 items-center underline underline-offset-4"

  return (
    <main class={pageLayout}>
      <h1 class="text-3xl font-semibold">New recipe</h1>
      <Switch fallback={<Button decoration={accentButtonDecoration} onClick={start}>Create recipe</Button>}>
        <Match when={state() === "creating"}>
          <p role="status">Creating your recipe…</p>
        </Match>
        <Match when={state() === "sign-in-required"}>
          <p role="alert">Sign in to create a recipe.</p>
          <a href="/auth" class={linkLayout}>Sign in</a>
        </Match>
        <Match when={state() === "failed"}>
          <p role="alert">Couldn’t create a recipe. Try again.</p>
          <Button decoration={accentButtonDecoration} onClick={start}>Try again</Button>
        </Match>
      </Switch>
      <a href="/recipes" class={linkLayout}>Back to recipes</a>
    </main>
  )
}
