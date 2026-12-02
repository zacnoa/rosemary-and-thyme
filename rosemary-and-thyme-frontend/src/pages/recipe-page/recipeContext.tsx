import { createContext, createMemo, Show, type ParentProps } from "solid-js";
import { createRecipeStore, type RecipeStore } from "./recipeStore";
import { getRecipe } from "./getRecipe";

export const RecipeContext = createContext<RecipeStore>()

/**
 * Loads a recipe and exposes its editable store through context.
 *
 * @param props - Recipe ID and child content.
 * @returns The recipe context provider once the recipe has loaded.
 */
export default function RecipeProvider(props: ParentProps<{ id: string }>) {
  const recipe = createMemo(() => getRecipe(props.id))

  return (
    <Show when={recipe()} keyed>
      {(loadedRecipe) => (
        <RecipeContext value={createRecipeStore(loadedRecipe)}>
          {props.children}
        </RecipeContext>
      )}
    </Show>
  )
}
