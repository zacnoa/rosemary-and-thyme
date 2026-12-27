import { useNavigate } from "@solidjs/router"
import { createUniqueId, onCleanup, useContext } from "solid-js"
import Button from "../shared/button"
import { DockModule } from "../shared/dock-context/dockContext"
import DockIcon from "../shared/dock-context/dockIcon"
import { dockButtonDecoration } from "../shared/dock-context/styles/dockStyles"
import { NotificationContext } from "../shared/notification-context/notificationContext"
import { UserContext } from "../shared/user-context/userContext"
import { RecipeContext } from "./recipeContext"

/** Displays save status and reports the result of saving the current recipe. */
export default function RecipeSaveDock(props: { isNew?: boolean }) {
  const { recipe, changed, saving, save, setIsPrivate } = useContext(RecipeContext)
  const navigate = useNavigate()
  let active = true
  onCleanup(() => { active = false })
  const { notify } = useContext(NotificationContext)
  const user = useContext(UserContext)
  const visibilityHelpId = createUniqueId()
  const visibilitySelectLayout = "min-h-11 w-full rounded-md border border-background/45 bg-foreground2 px-3 text-background focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-background disabled:opacity-60"
  const saveButtonDecoration = `${dockButtonDecoration} border-background/45 disabled:cursor-default disabled:opacity-60`
  const canSave = () => user()?.id === recipe.userId

  function reportErrors(errors: string[]) {
    notify({
      message: ["Fix these issues before saving:", ...errors.map(error => `• ${error}`)].join("\n"),
      severity: "error",
    })
  }

  function reportFailure(status: number, detail?: string) {
    if (status === 400 && detail) {
      reportErrors(detail.split("\n").filter(Boolean))
      return
    }

    const message = status === 401
      ? "Sign in again to save this recipe."
      : status === 409
        ? detail ?? "The recipe could not be saved because its version or images changed."
        : status === 403 || status === 404
          ? "This recipe is unavailable or you don’t have permission to save it."
          : "Couldn’t save the recipe. Your changes are still here. Try again."
    notify({ message, severity: "error" })
  }

  async function saveChanges() {
    if (!canSave() || saving() || !changed()) return

    const dismissPending = notify({ message: "Saving recipe…", severity: "info", pending: true })
    try {
      const result = await save()
      if (!active) return
      switch (result?.kind) {
        case "validation":
          reportErrors(result.errors)
          break
        case "failure":
          reportFailure(result.status, result.detail)
          break
        case "saved":
          notify({ message: "Recipe saved.", severity: "info", miliseconds: 3000 })
          if (props.isNew && !changed()) navigate(`/recipes/${recipe.id}/edit`, { replace: true })
          break
      }
    } catch {
      reportFailure(500)
    } finally {
      dismissPending()
    }
  }

  return (
    <DockModule
      id="save-recipe"
      label="Save recipe"
      icon={() => <DockIcon class="text-green" path="M5 3h12l4 4v13a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V5a2 2 0 0 1 2-2Zm2 0v6h10V3M7 21v-8h10v8" />}
      render={() => (
        <div class="space-y-3">
          <p role="status" class="text-sm">
            {!canSave()
              ? "Only the recipe owner can save changes."
              : changed()
                ? "You have unsaved changes."
                : "All changes are saved."}
          </p>
          <label class="grid gap-1">
            Visibility
            <select
              class={visibilitySelectLayout}
              aria-describedby={visibilityHelpId}
              disabled={!canSave() || saving()}
              onChange={event => setIsPrivate(event.currentTarget.value === "private")}
            >
              <option value="public" selected={!recipe.isPrivate}>Public</option>
              <option value="private" selected={recipe.isPrivate}>Private</option>
            </select>
          </label>
          <p id={visibilityHelpId} class="text-sm">
            {recipe.isPrivate ? "Only you can open this recipe." : "Anyone can find and open the published recipe."}
          </p>
          <Button
            decoration={saveButtonDecoration}
            disabled={!canSave() || !changed() || saving()}
            onClick={() => void saveChanges()}
          >
            {saving() ? "Saving…" : "Save changes"}
          </Button>
        </div>
      )}
    />
  )
}
