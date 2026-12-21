import { createMemo, createUniqueId, Errored, For, Loading, Show } from "solid-js"
import NotifyError from "./notification-context/notifyError"
import { getRecipeTagCatalog, type RecipeTagGroup } from "./recipeTagCatalog"

export default function RecipeTagPicker(props: {
  selected: string[]
  onChange: (selection: string[]) => void
}) {
  const titleId = createUniqueId()

  return (
    <section aria-labelledby={titleId} class="min-w-0">
      <h3 id={titleId} class="mb-1">Tags</h3>
      <RecipeTagPickerFields selected={props.selected} onChange={props.onChange} />
    </section>
  )
}

export function RecipeTagPickerFields(props: {
  selected: string[]
  onChange: (selection: string[]) => void
}) {
  const clearTagsLayout = "mt-1 min-h-11 cursor-pointer text-sm text-current underline underline-offset-2 text-shadow-none focus-visible:outline-2 focus-visible:outline-offset-2"

  return (
    <>
      <Errored fallback={(_, reset) => (
        <NotifyError message="Could not load recipe tags. Try again." retry={reset} retryLabel="Retry loading tags" />
      )}>
        <Loading fallback={<p role="status">Loading recipe tags…</p>}>
          <RecipeTagOptions selected={props.selected} onChange={props.onChange} />
        </Loading>
      </Errored>
      <Show when={props.selected.length > 0}>
        <button type="button" class={clearTagsLayout} onClick={() => props.onChange([])}>
          Clear selected tags
        </button>
      </Show>
    </>
  )
}

function RecipeTagOptions(props: {
  selected: string[]
  onChange: (selection: string[]) => void
}) {
  const catalog = createMemo(() => getRecipeTagCatalog())
  const dropdowns = createUniqueId()

  return (
    <Show when={catalog().length > 0} fallback={<p>No recipe tags are available.</p>}>
      <div class="grid gap-2">
        <For each={catalog()}>
          {(group) => (
            <RecipeTagDropdown group={group} name={dropdowns} selected={props.selected} onChange={props.onChange} />
          )}
        </For>
      </div>
      <Show when={props.selected.length >= 50}>
        <p role="status" class="mt-2 text-sm">Remove a tag before selecting another.</p>
      </Show>
    </Show>
  )
}

function RecipeTagDropdown(props: {
  group: RecipeTagGroup
  name: string
  selected: string[]
  onChange: (selection: string[]) => void
}) {
  const labelId = createUniqueId()
  const selectedCount = () => props.group.tags.filter(tag => props.selected.includes(tag.id)).length
  const summaryLayout = "flex min-h-11 cursor-pointer list-none items-center gap-2 rounded-md px-3 text-sm hover:bg-current/5 focus-visible:outline-2 focus-visible:-outline-offset-2 [&::-webkit-details-marker]:hidden"

  const tagOptionsLayout = "max-h-60 min-w-0 overflow-y-auto border-t border-current/30 px-3 py-1"
  const tagCheckboxLayout = "size-4 shrink-0 accent-current focus-visible:outline-2 focus-visible:outline-offset-2"

  return (
    <details name={props.name} class="group rounded-md border border-current/55">
      <summary class={summaryLayout}>
        <span id={labelId} class="min-w-0 flex-1 wrap-anywhere">{props.group.name}</span>
        <Show when={selectedCount() > 0}>
          <span class="shrink-0">{selectedCount()} selected</span>
        </Show>
        <svg aria-hidden="true" class="size-4 shrink-0 group-open:rotate-180" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
          <path d="m4 6 4 4 4-4" />
        </svg>
      </summary>
      <fieldset aria-labelledby={labelId} class={tagOptionsLayout}>
        <For each={props.group.tags}>
          {(tag) => (
            <label class="flex min-h-11 cursor-pointer items-center gap-2 text-sm">
              <input
                type="checkbox"
                class={tagCheckboxLayout}
                checked={props.selected.includes(tag.id)}
                disabled={props.selected.length >= 50 && !props.selected.includes(tag.id)}
                onChange={(event) => props.onChange(event.currentTarget.checked
                  ? [...props.selected, tag.id]
                  : props.selected.filter(id => id !== tag.id))}
              />
              <span class="wrap-anywhere">{tag.name}</span>
            </label>
          )}
        </For>
      </fieldset>
    </details>
  )
}
