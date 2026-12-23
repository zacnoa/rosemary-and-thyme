import type { JSX } from "@solidjs/web"
import { editFieldLayout, recipeBodyText, sectionTitleText } from "../styles/recipeStyles"

/**
 * Provides the shared additional notes heading and content slot.
 *
 * @param {object} props - Component props.
 * @param {JSX.Element} props.notes - Notes text or notes editor.
 */
export default function RecipeSideNotesLayout(props: {
  notes: JSX.Element
}) {
  const title = "pb-2"
  const bottomBorder = "border-b-3 border-orange md:border-b-4"

  return (
    <section>
      <h2 class={[title, sectionTitleText, bottomBorder]}>Additional Notes</h2>
      {props.notes}
    </section>
  )
}

/**
 * Displays the recipe’s additional notes in the viewer.
 *
 * @param {object} props - Component props.
 * @param {string} props.text - Additional notes to display.
 */
export function RecipeSideNotes(props: { text: string }) {
  const noteText = "px-2 py-3 wrap-break-word"

  return <p class={[noteText, recipeBodyText]}>{props.text}</p>
}

/**
 * Edits the additional notes in an auto-sizing textarea.
 *
 * @param {object} props - Component props.
 * @param {string} props.text - Current additional notes.
 * @param {(text: string) => void} props.setSideNote - Receives the edited notes when the field changes.
 */
export function RecipeSideNotesEdit(props: { text: string; setSideNote: (text: string) => void }) {
  return (
    <label class="block py-2">
      <span class="sr-only">Additional Notes</span>
      <textarea
        class={[editFieldLayout, recipeBodyText]}
        rows={3}
        value={props.text}
        onInput={event => props.setSideNote(event.currentTarget.value)}
      />
    </label>
  )
}
