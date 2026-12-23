import { createUniqueId, For } from "solid-js"
import type { JSX } from "@solidjs/web"
import type { RecipeTag } from "../shared/recipeTagCatalog"
import { sectionTitleText } from "./styles/recipeStyles"

export default function RecipeTagsLayout(props: { tags: JSX.Element }) {
  const headingId = createUniqueId()

  return (
    <section aria-labelledby={headingId}>
      <h2 id={headingId} class={[sectionTitleText, "border-b-3 border-orange pb-2 md:border-b-4"]}>Tags</h2>
      <div class="py-2">{props.tags}</div>
    </section>
  )
}

export function RecipeTags(props: { tags: RecipeTag[] }) {
  const tagLinkLayout = "inline-flex min-h-11 max-w-full items-center rounded-md border border-foreground/50 px-3 text-sm wrap-anywhere hover:underline focus-visible:outline-2 focus-visible:outline-offset-2"

  return (
    <ul class="flex flex-wrap gap-2">
      <For each={props.tags}>
        {(tag) => (
          <li class="min-w-0">
            <a
              class={tagLinkLayout}
              href={`/recipes?${new URLSearchParams({ tag: tag.id })}`}
            >{tag.name}</a>
          </li>
        )}
      </For>
    </ul>
  )
}
