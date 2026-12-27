import type { JSX } from "@solidjs/web";
import { createContext, createMemo, Show, type ParentProps } from "solid-js";
import type { ErrorWithStatus } from "../shared/error-page/routeError";
import { createRecipeStore, type RecipeStore } from "./recipeStore";
import { getRecipe } from "./getRecipe";

export const RecipeContext = createContext<RecipeStore>()

/**
 * Loads a recipe and exposes its editable store through context.
 *
 * @param {ParentProps<{ id: string }>} props - Provider props.
 * @param {string} props.id - ID of the recipe to load.
 * @param {() => JSX.Element} [props.onMissing] - Optional view for an unavailable recipe.
 * @param {import("@solidjs/web").JSX.Element} [props.children] - Content that consumes the recipe store.
 * @returns The recipe context provider once the recipe has loaded.
 */
export default function RecipeProvider(props: ParentProps<{ id: string; onMissing?: () => JSX.Element }>) {
  const recipe = createMemo(() => {
    const request = getRecipe(props.id)
    if (!props.onMissing) return request

    return request.catch((error: unknown) => {
      if ((error as Partial<ErrorWithStatus> | undefined)?.status === 404) return null
      throw error
    })
  }, { deferStream: true })

  return (
    <Show when={recipe()} keyed fallback={props.onMissing?.()}>
      {(loadedRecipe) => (
        <RecipeContext value={createRecipeStore(loadedRecipe)}>
          {props.children}
        </RecipeContext>
      )}
    </Show>
  )
}
