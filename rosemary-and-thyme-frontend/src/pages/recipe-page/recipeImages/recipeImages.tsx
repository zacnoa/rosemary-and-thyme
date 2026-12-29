import Button from "../../shared/button"
import AddImageIcon from "../../../icons/AddImageIcon"
import type { JSX } from "@solidjs/web"
import { For, Show } from "solid-js"
import type { ImageDTO } from "../recipeTypes"
import { recipeBodyText, deleteButtonDecoration } from "../styles/recipeStyles"

/**
 * Opens the image picker and passes the selected file to the caller.
 *
 * @param {object} props - Component props.
 * @param {string} props.label - Accessible name that identifies the image destination.
 * @param {(file: File) => void} props.addImage - Receives the selected image file.
 */
export function RecipeImageAddButton(props: {
  label: string
  addImage: (file: File) => void
}) {
  let fileInput: HTMLInputElement | undefined
  const imageButtonDecoration = "border-foreground/50 bg-background hover:bg-foreground/10"
  const imageButtonLayout = `mt-3 ${recipeBodyText}`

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
      <Button
        class={imageButtonLayout}
        decoration={imageButtonDecoration}
        aria-label={props.label}
        onClick={() => fileInput?.click()}
      >
        <AddImageIcon />
        Add image
      </Button>
    </>
  )
}

const imageLayout = "block h-auto w-full"

/**
 * Lays out banner photos in a horizontal gallery or step photos in a wrapping list.
 *
 * @param {object} props - Component props.
 * @param {"banner" | "step"} props.variant - Selects the banner gallery or the step photo list.
 * @param {string} props.label - Accessible name for the photo list.
 * @param {JSX.Element} props.images - Image list items to render.
 */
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

/**
 * Renders published images in the supplied order, with a compact mobile layout for banner images.
 *
 * @param {object} props - Component props.
 * @param {Record<string, ImageDTO>} props.images - Image records keyed by ID.
 * @param {readonly string[]} props.imageIds - IDs in display order.
 * @param {boolean} [props.banner] - Enables the compact mobile banner dimensions.
 */
export function RecipeImages(props: {
  images: Record<string, ImageDTO>
  imageIds: readonly string[]
  banner?: boolean
}) {
  return (
    <For each={props.imageIds}>
      {id => (
        <Show when={props.images[id]?.url}>
          {src => (
            <li>
              <img
                class={[imageLayout, props.banner && "max-sm:h-44 max-sm:object-cover"]}
                src={src()}
                alt=""
              />
            </li>
          )}
        </Show>
      )}
    </For>
  )
}

/**
 * Renders editable image previews, preferring local files, and exposes a remove action for each image.
 *
 * @param {object} props - Component props.
 * @param {Record<string, ImageDTO>} props.images - Image records and preview URLs keyed by ID.
 * @param {readonly string[]} props.imageIds - IDs in display order.
 * @param {(id: string) => void} props.removeImage - Removes the selected image by ID.
 */
export function RecipeImagesEdit(props: {
  images: Record<string, ImageDTO>
  imageIds: readonly string[]
  removeImage: (id: string) => void
}) {
  return (
    <For each={props.imageIds}>
      {(id, index) => (
        <Show when={props.images[id]?.previewURL ?? props.images[id]?.url}>
          {src => (
            <li class="relative min-h-16">
              <img class={imageLayout} src={src()} alt="" />
              <Button
                square
                class="absolute top-2 right-2"
                decoration={deleteButtonDecoration}
                aria-label={`Remove image ${index() + 1}`}
                onClick={() => props.removeImage(id)}
              >
                ×
              </Button>
            </li>
          )}
        </Show>
      )}
    </For>
  )
}
