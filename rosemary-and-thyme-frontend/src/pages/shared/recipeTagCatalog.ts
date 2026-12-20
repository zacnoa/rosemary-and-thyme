import { env } from "node:process"

export type RecipeTag = { id: string; name: string }
export type RecipeTagGroup = { id: string; name: string; tags: RecipeTag[] }

const catalogTtlMs = 24 * 60 * 60 * 1000
let cachedCatalog: { groups: RecipeTagGroup[]; expiresAt: number } | undefined
let pendingCatalog: Promise<RecipeTagGroup[]> | undefined

export async function getRecipeTagCatalog(): Promise<RecipeTagGroup[]> {
  "use server"

  if (cachedCatalog && Date.now() < cachedCatalog.expiresAt) return cachedCatalog.groups
  pendingCatalog ??= fetchRecipeTagCatalog()
    .then(groups => {
      cachedCatalog = { groups, expiresAt: Date.now() + catalogTtlMs }
      return groups
    })
    .finally(() => { pendingCatalog = undefined })
  return pendingCatalog
}

async function fetchRecipeTagCatalog(): Promise<RecipeTagGroup[]> {
  const response = await fetch(new URL("/recipe/tags", env.API_URL), {
    signal: AbortSignal.timeout(10_000),
  })
  if (!response.ok) throw new Error("Could not load recipe tags.")
  return response.json()
}
