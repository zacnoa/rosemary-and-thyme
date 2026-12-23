import { useLocation, useNavigate } from "@solidjs/router"
import { createContext, createSignal, type Accessor, type ParentProps } from "solid-js"
import { createRecipeDraft } from "./saveRecipe"

export const newRecipePath = "/recipes/new"

type CreationState = "idle" | "creating" | "sign-in-required" | "failed"

export const CreateRecipeContext = createContext<{
  state: Accessor<CreationState>
  start: () => void
}>()

/** Keeps the creation request alive while the dock gives way to the loading route. */
export default function CreateRecipeProvider(props: ParentProps) {
  const navigate = useNavigate()
  const location = useLocation()
  const [state, setState] = createSignal<CreationState>("idle")
  let inFlight = false

  async function start() {
    if (inFlight) return
    inFlight = true
    setState("creating")
    if (location.pathname !== newRecipePath) navigate(newRecipePath)

    try {
      const result = await createRecipeDraft()
      if (!result.ok) {
        setState(result.status === 401 ? "sign-in-required" : "failed")
        return
      }
      if (!result.value.recipeId) {
        setState("failed")
        return
      }

      if (location.pathname === newRecipePath) {
        navigate(`/recipes/${encodeURIComponent(result.value.recipeId)}/edit`, { replace: true })
      }
      setState("idle")
    } catch {
      setState("failed")
    } finally {
      inFlight = false
    }
  }

  return <CreateRecipeContext value={{ state, start }}>{props.children}</CreateRecipeContext>
}
