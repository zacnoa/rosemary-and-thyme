import { render } from "@solidjs/testing-library"
import { createSignal, flush } from "solid-js"
import { expect, test, vi } from "vitest"
import RecipeSearchForm from "./recipeSearchForm"

vi.mock("../languages", () => ({
  getLanguages: () => [{ code: "hr", name: "Croatian", nativeName: "hrvatski" }],
}))

test("keeps the difficulty slider in sync with the applied filter", () => {
  const [difficulty, setDifficulty] = createSignal("3")
  const warn = vi.spyOn(console, "warn")
  const view = render(() => (
    <RecipeSearchForm
      title="Search recipes"
      path="/recipes"
      query=""
      filters={{ tagIds: [], difficulty: difficulty(), sort: "most-liked", ingredients: [] }}
      onSubmit={() => true}
    />
  ))

  try {
    view.getByRole("button", { name: "Filters" }).click()
    flush()
    const slider = view.getByRole("slider") as HTMLInputElement
    expect(slider.value).toBe("3")

    slider.value = "5"
    slider.dispatchEvent(new Event("input", { bubbles: true }))
    flush()
    expect(slider.getAttribute("aria-valuetext")).toBe("5 / 5")

    setDifficulty("2")
    flush()
    expect(slider.value).toBe("2")
    expect(warn.mock.calls.flat().join(" ")).not.toContain("STRICT_READ_UNTRACKED")
  } finally {
    view.unmount()
    warn.mockRestore()
  }
})

test("adds ingredients with individual requirements and removes them from the submitted form", () => {
  const view = render(() => (
    <RecipeSearchForm
      title="Search recipes"
      path="/recipes"
      query=""
      filters={{ tagIds: [], difficulty: "", sort: "most-liked", ingredients: [{ name: "garlic", requirement: "required" }] }}
      onSubmit={() => true}
    />
  ))

  try {
    const input = view.getByRole("combobox", { name: "Ingredients" }) as HTMLInputElement
    const requirement = view.getByRole("combobox", { name: "Ingredient requirement" }) as HTMLSelectElement
    requirement.value = "optional"
    requirement.dispatchEvent(new Event("change", { bubbles: true }))
    input.value = "olive oil"
    input.dispatchEvent(new Event("input", { bubbles: true }))
    flush()
    input.dispatchEvent(new KeyboardEvent("keydown", { key: "Enter", bubbles: true }))
    flush()

    let submitted = new FormData(input.form!)
    expect(submitted.getAll("ingredient")).toEqual(["garlic"])
    expect(submitted.getAll("optionalIngredient")).toEqual(["olive oil"])
    expect(input.value).toBe("")

    view.getByRole("button", { name: "Remove olive oil" }).click()
    flush()
    submitted = new FormData(input.form!)
    expect(submitted.getAll("ingredient")).toEqual(["garlic"])
    expect(submitted.has("optionalIngredient")).toBe(false)
    expect(document.activeElement).toBe(input)
  } finally {
    view.unmount()
  }
})

test("removes a filter restored from the URL on the first pointer click", () => {
  const view = render(() => (
    <RecipeSearchForm
      title="Search recipes"
      path="/recipes"
      query=""
      filters={{
        tagIds: [],
        difficulty: "",
        sort: "most-liked",
        ingredients: [
          { name: "garlic", requirement: "required" },
          { name: "olive oil", requirement: "optional" },
        ],
      }}
      onSubmit={() => true}
    />
  ))

  try {
    const input = view.getByRole("combobox", { name: "Ingredients" }) as HTMLInputElement
    const remove = view.getByRole("button", { name: "Remove garlic" })
    remove.focus()
    remove.dispatchEvent(new MouseEvent("click", { bubbles: true, detail: 1 }))
    flush()

    expect(view.queryByRole("button", { name: "Remove garlic" })).toBeNull()
    const submitted = new FormData(input.form!)
    expect(submitted.has("ingredient")).toBe(false)
    expect(submitted.getAll("optionalIngredient")).toEqual(["olive oil"])
    expect(document.activeElement).not.toBe(input)
  } finally {
    view.unmount()
  }
})

test("closes the filter panel only when Apply succeeds", () => {
  const submit = vi.fn((event: SubmitEvent) => {
    event.preventDefault()
    return true
  })
  submit.mockImplementationOnce((event) => {
    event.preventDefault()
    return false
  })

  const view = render(() => (
    <RecipeSearchForm
      title="Search recipes"
      path="/recipes"
      query=""
      filters={{ tagIds: [], difficulty: "", sort: "most-liked", ingredients: [] }}
      onSubmit={submit}
    />
  ))

  try {
    const filters = view.getByRole("button", { name: "Filters" })
    filters.click()
    flush()
    const apply = view.getByRole("button", { name: "Apply filters" })
    apply.click()
    flush()
    expect(filters.getAttribute("aria-expanded")).toBe("true")

    view.getByRole("button", { name: "Search" }).click()
    flush()
    expect(filters.getAttribute("aria-expanded")).toBe("true")

    apply.click()
    flush()
    expect(filters.getAttribute("aria-expanded")).toBe("false")
  } finally {
    view.unmount()
  }
})

test("clears filter fields without submitting or changing the recipe name", () => {
  const submit = vi.fn(() => true)
  const view = render(() => (
    <RecipeSearchForm
      title="Search recipes"
      path="/recipes"
      query="Tomato soup"
      allowLikedFilter
      signedIn
      filters={{
        tagIds: ["starter"],
        likedOnly: true,
        difficulty: "3",
        language: "hr",
        sort: "most-made",
        ingredients: [{ name: "garlic", requirement: "required" }],
      }}
      onSubmit={submit}
    />
  ))

  try {
    const title = view.getByRole("searchbox", { name: "Recipe name" }) as HTMLInputElement
    expect(new FormData(title.form!).get("language")).toBe("hr")
    expect(new FormData(title.form!).get("likedOnly")).toBe("true")
    title.value = "Tomato and basil"
    title.dispatchEvent(new Event("input", { bubbles: true }))
    flush()
    view.getByRole("button", { name: "Clear filters" }).click()
    flush()

    const form = new FormData(title.form!)
    expect(submit).not.toHaveBeenCalled()
    expect(form.get("q")).toBe("Tomato and basil")
    expect(form.get("difficulty")).toBe("0")
    expect(form.get("language")).toBe("")
    expect(form.get("sort")).toBe("most-liked")
    expect(form.getAll("ingredient")).toEqual([])
    expect(form.getAll("tag")).toEqual([])
    expect(form.has("likedOnly")).toBe(false)
  } finally {
    view.unmount()
  }
})
