import { createEffect, createSignal, createUniqueId, For, Show } from "solid-js"

export default function IngredientAutocomplete(props: {
  language?: string
  value: string
  class: string
  id?: string
  name?: string
  label?: string
  helpId?: string
  placeholder?: string
  ref?: (input: HTMLInputElement) => void
  onInput: (value: string) => void
  onSubmit?: (value: string) => void
}) {
  const listId = createUniqueId()
  const [editing, setEditing] = createSignal(false)
  const [items, setItems] = createSignal<string[]>([])
  const [active, setActive] = createSignal(-1)
  const listLayout = "absolute inset-x-0 top-full z-30 mt-1 rounded-md border border-foreground/30 bg-background p-1 text-foreground shadow-lg text-shadow-none"

  createEffect(
    () => ({ query: editing() ? props.value.trim() : "", language: props.language }),
    ({ query, language }) => {
      setItems([])
      setActive(-1)
      if (query.length < 3) return

      const controller = new AbortController()
      const params = new URLSearchParams({ q: query })
      if (language) params.set("language", language)
      async function load() {
        try {
          const response = await fetch(`/api/ingredients?${params}`, { signal: controller.signal })
          if (!response.ok) return
          const suggestions = await response.json() as { name: string }[]
          if (!controller.signal.aborted) setItems(suggestions.map(item => item.name))
        } catch {
          // Free text stays available when suggestions cannot be loaded.
        }
      }
      void load()
      return () => controller.abort()
    },
  )

  function select(value: string) {
    setEditing(false)
    if (props.onSubmit) props.onSubmit(value)
    else props.onInput(value)
  }

  function navigate(event: KeyboardEvent) {
    if (event.isComposing) return
    const count = items().length
    if (event.key === "Enter" && props.value.trim()) {
      event.preventDefault()
      select(items()[active()] ?? props.value.trim())
    } else if (count && (event.key === "ArrowDown" || event.key === "ArrowUp")) {
      event.preventDefault()
      const next = event.key === "ArrowDown" ? active() + 1 : active() < 0 ? count - 1 : active() - 1
      setActive((next + count) % count)
    } else if (event.key === "Escape" && editing()) {
      event.preventDefault()
      event.stopPropagation()
      setEditing(false)
    }
  }

  return (
    <div class="relative min-w-0">
      <input
        ref={input => props.ref?.(input)}
        id={props.id}
        name={props.name}
        class={props.class}
        type="text"
        role="combobox"
        autocomplete="off"
        aria-label={props.label}
        aria-describedby={props.helpId}
        aria-autocomplete="list"
        aria-expanded={items().length > 0 ? "true" : "false"}
        aria-controls={listId}
        aria-activedescendant={active() >= 0 ? `${listId}-${active()}` : undefined}
        maxlength={props.onSubmit ? 100 : 40}
        placeholder={props.placeholder}
        value={props.value}
        onInput={event => {
          event.currentTarget.setCustomValidity("")
          setEditing(true)
          props.onInput(event.currentTarget.value)
        }}
        onKeyDown={navigate}
        onBlur={() => setEditing(false)}
      />
      <Show when={items().length}>
        <ul id={listId} role="listbox" aria-label="Ingredient suggestions" class={listLayout}>
          <For each={items()}>
            {(item, index) => (
              <li
                id={`${listId}-${index()}`}
                role="option"
                aria-selected={active() === index() ? "true" : "false"}
                class="cursor-pointer rounded px-3 py-2 wrap-anywhere hover:bg-foreground/10 aria-selected:bg-foreground/15"
                onMouseDown={event => event.preventDefault()}
                onClick={() => select(item)}
              >
                {item}
              </li>
            )}
          </For>
        </ul>
      </Show>
    </div>
  )
}
