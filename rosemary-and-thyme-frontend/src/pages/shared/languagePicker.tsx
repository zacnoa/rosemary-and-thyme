import { createMemo, Errored, For, Loading, Show } from "solid-js"
import { getLanguages } from "./languages"

export default function LanguagePicker(props: {
  value: string
  onChange: (code: string) => void
  emptyLabel?: string
  disabled?: boolean
  class: string
}) {
  const languages = createMemo(() => getLanguages())
  return (
    <Errored fallback={(_, retry) => <button type="button" onClick={() => retry()}>Retry loading languages</button>}>
      <Loading fallback={<span role="status">Loading languages…</span>}>
        <select
          class={props.class}
          disabled={props.disabled}
          onChange={event => props.onChange(event.currentTarget.value)}
        >
          <Show when={props.emptyLabel}>
            <option value="" selected={!props.value}>{props.emptyLabel}</option>
          </Show>
          <For each={languages()}>
            {language => (
              <option value={language.code} selected={props.value === language.code}>
                {language.name === language.nativeName ? language.name : `${language.name} — ${language.nativeName}`}
              </option>
            )}
          </For>
        </select>
      </Loading>
    </Errored>
  )
}
