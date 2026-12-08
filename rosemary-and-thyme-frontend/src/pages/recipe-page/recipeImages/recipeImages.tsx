import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import type { ImageDTO } from "../recipeStore"
import { recipeBodyText } from "../recipeStyles"

export function RecipeImageAddButton(props: {
  label: string
  addImage: (file: File) => void
}) {
  let fileInput: HTMLInputElement | undefined
  const buttonLayout = "cursor-pointer px-2 py-1"

  return (
    <>
      <input
        ref={fileInput}
        type="file"
        accept="image/*"
        hidden
        onChange={event => {
          const input = event.currentTarget
          const file = input.files?.[0]
          if (file) props.addImage(file)
          input.value = ""
        }}
      />
      <button
        type="button"
        class={[buttonLayout, recipeBodyText]}
        aria-label={props.label}
        onClick={() => fileInput?.click()}
      >
        Add image
      </button>
    </>
  )
}

const imageLayout = "block h-auto w-full"

export default function RecipeImagesLayout(props: {
  variant: "banner" | "step"
  label: string
  images: JSX.Element
}) {
  const bannerLayout =
    "flex snap-x snap-mandatory gap-3 overflow-x-auto [&>li]:w-[85%] [&>li]:shrink-0 [&>li]:snap-start [&>li:only-child]:grow sm:[&>li]:w-[60%] md:[&>li]:w-[45%]"
  const stepLayout =
    "mt-2 flex flex-wrap gap-3 [&>li]:w-full sm:[&>li]:w-48 md:[&>li]:w-56"

  return (
    <ul
      role="list"
      aria-label={props.label}
      tabindex={props.variant === "banner" ? 0 : undefined}
      class={["list-none", props.variant === "banner" ? bannerLayout : stepLayout]}
    >
      {props.images}
    </ul>
  )
}

export function RecipeImages(props: {
  images: Record<string, ImageDTO>
  imageIds: readonly string[]
}) {
  return (
    <For each={props.imageIds}>
      {id => (
        <Show when={props.images[id]?.url}>
          {src => (
            <li>
              <img class={imageLayout} src={src()} alt="" />
            </li>
          )}
        </Show>
      )}
    </For>
  )
}

export function RecipeImagesEdit(props: {
  images: Record<string, ImageDTO>
  imageIds: readonly string[]
}) {
  return (
    <For each={props.imageIds}>
      {id => (
        <Show when={props.images[id]?.previewURL ?? props.images[id]?.url}>
          {src => (
            <li>
              <img class={imageLayout} src={src()} alt="" />
            </li>
          )}
        </Show>
      )}
    </For>
  )
}
