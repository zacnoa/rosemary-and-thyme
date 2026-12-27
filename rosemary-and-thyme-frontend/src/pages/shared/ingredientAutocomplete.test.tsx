import { render } from "@solidjs/testing-library"
import { createSignal, flush } from "solid-js"
import { expect, test, vi } from "vitest"
import IngredientAutocomplete from "./ingredientAutocomplete"

test("starts at three characters, cancels stale requests and accepts keyboard selection", async () => {
  const request = vi.fn(async (_url: string, _options: RequestInit) => Response.json([{ name: "rajčica" }]))
  vi.stubGlobal("fetch", request)
  const [value, setValue] = createSignal("")
  const view = render(() => (
    <IngredientAutocomplete language="hr" value={value()} class="" onInput={setValue} />
  ))
  const input = view.getByRole("combobox") as HTMLInputElement
  function type(text: string) {
    input.value = text
    input.dispatchEvent(new Event("input", { bubbles: true }))
    flush()
  }
  try {
    type("ra")
    expect(request).not.toHaveBeenCalled()
    type("raj")
    expect(request.mock.calls[0][0]).toBe("/api/ingredients?q=raj&language=hr")
    type("rajč")
    expect(request.mock.calls[0][1].signal?.aborted).toBe(true)
    type("ra")
    expect(request.mock.calls[1][1].signal?.aborted).toBe(true)
    expect(view.queryByRole("listbox")).toBeNull()
    type("raj")
    await view.findByRole("option", { name: "rajčica" })
    for (const key of ["ArrowDown", "Enter"]) {
      input.dispatchEvent(new KeyboardEvent("keydown", { key, bubbles: true }))
      flush()
    }
    expect(input.value).toBe("rajčica")
    expect(view.queryByRole("listbox")).toBeNull()
    expect(request).toHaveBeenCalledTimes(3)
  } finally {
    view.unmount()
    vi.unstubAllGlobals()
  }
})
