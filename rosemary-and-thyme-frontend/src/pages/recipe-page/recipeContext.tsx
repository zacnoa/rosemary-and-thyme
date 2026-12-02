import { createContext, createMemo, Show, type ParentProps } from "solid-js";
import { createRecipeStore, type RecipeStore } from "./recipeStore";
import { getRecipe } from "./getRecipe";
import { HttpError } from "../shared/error-page/routeError";

export const RecipeContext = createContext<RecipeStore>()

/**
 * Loads a recipe and exposes its editable store through context.
 *
 * @param props - Recipe ID and child content.
 * @returns The recipe context provider once the recipe has loaded.
 */
export default function RecipeProvider(props: ParentProps<{ id: string }>) {
  const recipe = createMemo(() => getRecipe(props.id))

  const requireRecipe = () => {
    const loadedRecipe = recipe()
    if (loadedRecipe === null) throw new HttpError(404)
    return loadedRecipe
  }

  return (
    <Show when={requireRecipe()} keyed>
      {(loadedRecipe) => (
        <RecipeContext value={createRecipeStore(loadedRecipe)}>
          {props.children}
        </RecipeContext>
      )}
    </Show>
  )
}
