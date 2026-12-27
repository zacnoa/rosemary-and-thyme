import { useNavigate, useSearchParams } from "@solidjs/router"

export type IngredientRequirement = "required" | "optional"
export type IngredientFilter = { name: string; requirement: IngredientRequirement }

export type RecipeSearchFilters = {
  language?: string
  difficulty: string
  sort: string
  ingredients: IngredientFilter[]
  tagIds: string[]
  likedOnly?: boolean
}

export const ingredientLimit = 10
export function ingredientParameter(requirement: IngredientRequirement) {
  return requirement === "required" ? "ingredient" : "optionalIngredient"
}

function ingredientValues(value: string | string[] | undefined, requirement: IngredientRequirement): IngredientFilter[] {
  return (Array.isArray(value) ? value : value ? [value] : []).map(name => ({ name, requirement }))
}

export function ingredientKey(name: string) {
  return name.trim().replace(/\s+/g, " ").toLowerCase()
}

export const recipeSearchSorts = [
  { value: "most-liked", label: "Most liked" },
  { value: "most-made", label: "Most made" },
  { value: "most-recent", label: "Most recent" },
]

export const recipeSearchPath = "/recipes"

export function useRecipeSearch(options: { path?: () => string; onSubmit?: () => void } = {}) {
  const [params] = useSearchParams()
  const navigate = useNavigate()

  function query() {
    const value = params.q
    return (Array.isArray(value) ? value[0] : value) ?? ""
  }

  function filters(): RecipeSearchFilters {
    return {
      language: typeof params.language === "string" ? params.language : "",
      difficulty: typeof params.difficulty === "string" && params.difficulty !== "0" ? params.difficulty : "",
      likedOnly: params.likedOnly === "true",
      sort: typeof params.sort === "string" ? params.sort : "most-liked",
      tagIds: Array.isArray(params.tag) ? params.tag : params.tag ? [params.tag] : [],
      ingredients: [
        ...ingredientValues(params.ingredient, params.ingredientMatch === "any" ? "optional" : "required"),
        ...ingredientValues(params.optionalIngredient, "optional"),
      ],
    }
  }

  function submitSearch(event: SubmitEvent & { currentTarget: HTMLFormElement }) {
    event.preventDefault()
    const form = new FormData(event.currentTarget)
    const term = String(form.get("q") ?? "").trim()
    const difficulty = String(form.get("difficulty") ?? "")
    const sort = String(form.get("sort") ?? "most-liked")
    const ingredients = [
      ...ingredientValues(form.getAll("ingredient").map(String), "required"),
      ...ingredientValues(form.getAll("optionalIngredient").map(String), "optional"),
    ]
    const pending = String(form.get("ingredientInput") ?? "").trim()
    const byName = new Map(ingredients.map(ingredient => [ingredientKey(ingredient.name), ingredient]))
    if (pending) {
      const requirement = form.get("ingredientRequirement") === "optional" ? "optional" : "required"
      byName.set(ingredientKey(pending), { name: pending, requirement })
    }
    if (byName.size > ingredientLimit) {
      const input = event.currentTarget.elements.namedItem("ingredientInput")
      if (input instanceof HTMLInputElement) {
        input.setCustomValidity("You can search for up to 10 ingredients. Remove an ingredient to add another.")
        input.reportValidity()
      }
      return false
    }

    const search = new URLSearchParams()
    const language = form.get("language")
    if (language) search.set("language", String(language))
    if (term) search.set("q", term)
    if (difficulty && difficulty !== "0") search.set("difficulty", difficulty)
    if (form.get("likedOnly") === "true") search.set("likedOnly", "true")
    if (sort !== "most-liked") search.set("sort", sort)
    for (const ingredient of byName.values()) search.append(ingredientParameter(ingredient.requirement), ingredient.name)
    for (const id of new Set(form.getAll("tag").map(String))) search.append("tag", id)
    const path = options.path?.() ?? recipeSearchPath
    navigate(search.size ? `${path}?${search}` : path)
    options.onSubmit?.()
    return true
  }

  return { query, filters, submitSearch }
}
