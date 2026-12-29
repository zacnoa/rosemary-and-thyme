import LanguagePicker from "../../shared/languagePicker"
import type { JSX } from "@solidjs/web"
import { For } from "solid-js"
import { editInputLayout, recipeBodyText, sectionTitleText, recipeListLayout, recipeListText } from "../styles/recipeStyles"

const editRowLayout = "flex items-start gap-x-2"

/**
 * Arranges the ingredients and recipe details with an optional custom ingredients heading.
 *
 * @param {object} props - Component props.
 * @param {JSX.Element} [props.ingredientsHeading] - Replaces the default ingredients heading.
 * @param {JSX.Element} props.ingredients - Ingredient list or editor.
 * @param {JSX.Element} props.information - Preparation details or their editor.
 */
export default function RecipeInformationLayout(props: {
  ingredientsHeading?: JSX.Element
  ingredients: JSX.Element
  information: JSX.Element
}) {
  const sectionLayout = "flex flex-col gap-y-4 sm:flex-row"
  const columnLayout = "min-w-0 sm:basis-1/2"
  const titleLayout = "px-2 pb-2 wrap-break-word border-b-3 border-orange md:border-b-4"

  return (
    <section class={sectionLayout}>
      <h2 class="sr-only">Recipe Information</h2>
      <div class={[columnLayout, "border-orange sm:border-r-2"]}>
        <div class={[titleLayout, sectionTitleText]}>
          {props.ingredientsHeading ?? <h3>What you need</h3>}
        </div>
        {props.ingredients}
      </div>
      <div class={[columnLayout, "border-orange sm:border-l-2"]}>
        <h3 class={[titleLayout, sectionTitleText]}>What awaits you</h3>
        {props.information}
      </div>
    </section>
  )
}

/**
 * Displays the recipe’s preparation time and difficulty.
 *
 * @param {object} props - Component props.
 * @param {number} props.difficulty - Difficulty rating out of five.
 * @param {string} props.cookTime - Display text for the preparation time.
 */
export function RecipeInformation(
  props: { difficulty: number, cookTime: string }
) {
  const rowLayout = "flex flex-wrap gap-x-2"

  return (
    <dl class={[recipeListLayout, recipeListText, recipeBodyText]}>
      <div class={rowLayout}>
        <dt>Preparation</dt>
        <dd>{props.cookTime}</dd>
      </div>
      <div class={rowLayout}>
        <dt>Difficulty</dt>
        <dd>{props.difficulty}/5</dd>
      </div>
    </dl>
  )
}

/**
 * Edits preparation time, portion count, and difficulty through the supplied callbacks.
 *
 * @param {object} props - Component props.
 * @param {string} props.cookTime - Current preparation time.
 * @param {number} props.portions - Current recipe portion count.
 * @param {number} props.difficulty - Current difficulty rating.
 * @param {(cookTime: string) => void} props.setCookTime - Updates the preparation time.
 * @param {(portions: number) => void} props.setPortions - Updates the recipe portion count.
 * @param {(difficulty: number) => void} props.setDifficulty - Updates the difficulty rating.
 */
export function RecipeInformationEdit(props: {
  language: string
  setLanguage: (language: string) => void
  cookTime: string
  portions: number
  difficulty: number
  setCookTime: (cookTime: string) => void
  setPortions: (portions: number) => void
  setDifficulty: (difficulty: number) => void
}) {
  return (
    <div class={[recipeListLayout, recipeListText, recipeBodyText]}>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Language</span>
        <LanguagePicker
          value={props.language}
          onChange={props.setLanguage}
          class={`${editInputLayout} min-w-0 flex-1 [&>option]:bg-background`}
        />
      </label>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Preparation</span>
        <input
          class={[editInputLayout, "flex-1"]}
          type="text"
          value={props.cookTime}
          onInput={event => props.setCookTime(event.currentTarget.value)}
        />
      </label>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Portions</span>
        <input
          class={[editInputLayout, "flex-1"]}
          type="text"
          inputmode="numeric"
          defaultValue={String(props.portions)}
          onInput={event => {
            const value = event.currentTarget.value.trim()
            const portions = Number(value)
            if (/^[+-]?\d+$/.test(value) && Number.isInteger(portions)) {
              props.setPortions(portions)
            }
          }}
          onBlur={event => { event.currentTarget.value = String(props.portions) }}
        />
      </label>
      <label class={editRowLayout}>
        <span class="min-w-0 basis-1/2 py-1">Difficulty</span>
        <select
          class={[editInputLayout, "flex-1 [&>option]:bg-background"]}
          onChange={event => props.setDifficulty(Number(event.currentTarget.value))}
        >
          <For each={[1, 2, 3, 4, 5]}>
            {difficulty => (
              <option value={difficulty} selected={props.difficulty === difficulty}>{difficulty}</option>
            )}
          </For>
        </select>
      </label>
    </div>
  )
}
