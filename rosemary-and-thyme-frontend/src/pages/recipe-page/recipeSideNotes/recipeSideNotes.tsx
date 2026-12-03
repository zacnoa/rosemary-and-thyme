import type { JSX } from "@solidjs/web"
import { recipeBodyText, sectionTitleText } from "../recipeStyles"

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

export function RecipeSideNotes(props: { text: string }) {
  const noteText = "px-2 py-3 wrap-break-word"

  return <p class={[noteText, recipeBodyText]}>{props.text}</p>
}
