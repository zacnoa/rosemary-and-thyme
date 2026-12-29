import { accentButtonDecoration } from "../../shared/styles/buttonStyles"
import Button from "../../shared/button"
import { recipeBodyText } from "../styles/recipeStyles"

/**
 * Lets the viewer adjust the serving count, with a minimum of one portion.
 *
 * @param {object} props - Component props.
 * @param {number} props.portions - Currently selected number of portions.
 * @param {(portions: number) => void} props.setPortions - Receives the next portion count.
 */
export function RecipePortionSelector(props: {
  portions: number
  setPortions: (portions: number) => void
}) {
  const portionButtonStateLayout = "disabled:cursor-default disabled:opacity-50"

  return (
    <div role="group" aria-label="Portions" class={["flex items-center gap-x-2", recipeBodyText]}>
      <Button
        square
        decoration={accentButtonDecoration}
        class={portionButtonStateLayout}
        aria-label="Decrease portions"
        disabled={props.portions <= 1}
        onClick={() => props.setPortions(props.portions - 1)}
      >
        −
      </Button>
      <output aria-label="Selected portions">{props.portions}</output>
      <span aria-hidden="true">portions</span>
      <Button
        square
        decoration={accentButtonDecoration}
        class={portionButtonStateLayout}
        aria-label="Increase portions"
        onClick={() => props.setPortions(props.portions + 1)}
      >
        +
      </Button>
    </div>
  )
}
