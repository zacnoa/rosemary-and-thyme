import { useNavigate, useSearchParams } from "@solidjs/router"

export const recipeSearchPath = "/recipes"

export function useRecipeSearch(onSubmit?: () => void) {
  const [params] = useSearchParams()
  const navigate = useNavigate()

  function query() {
    const value = params.q
    return (Array.isArray(value) ? value[0] : value) ?? ""
  }

  function submitSearch(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const term = String(new FormData(event.currentTarget).get("q") ?? "").trim()
    const search = new URLSearchParams({ q: term })
    navigate(term ? `${recipeSearchPath}?${search}` : recipeSearchPath)
    onSubmit?.()
  }

  return { query, submitSearch }
}
