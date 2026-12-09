import { Show } from "solid-js"
import { DockModule } from "../shared/dock-context/dockContext"
import DockIcon from "../shared/dock-context/dockIcon"
import { RecipeIngredients } from "./recipeInformation/recipeInformation"
import type { IngredientDTO } from "./recipeStore"

/**
 * Registers the recipe's ingredient list in the dock using the viewer's selected portions.
 *
 * @param props.portionScale - Ratio of selected portions to the recipe's base portions.
 */
export default function RecipeIngredientsDock(props: {
  ingredients: Record<string, IngredientDTO>
  ingredientsOrder: string[]
  portions: number
  portionScale: number
}) {
  return (
    <DockModule
      id="ingredients"
      label="Ingredients"
      icon={() => <DockIcon class="text-purple" path="m3 6 1.5 1.5L7 5m-4 7 1.5 1.5L7 11m-4 7 1.5 1.5L7 17M10 6h11m-11 6h11m-11 6h11" />}
      render={() => (
        <Show when={props.ingredientsOrder.length} fallback={<p>No ingredients listed for this recipe.</p>}>
          <p class="text-sm">{props.portions} {props.portions === 1 ? "portion" : "portions"}</p>
          <RecipeIngredients
            ingredients={props.ingredients}
            ingredientsOrder={props.ingredientsOrder}
            portionScale={props.portionScale}
          />
        </Show>
      )}
    />
  )
}
