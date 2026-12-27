import RecipeEdit from "./recipeEdit"
import RecipeSaveDock from "./recipeSaveDock"
import DockProvider from "../shared/dock-context/dockContext"
import DockNavigation from "../shared/dock-context/dockNavigation"

export default function RecipeEditorContent(props: { isNew?: boolean }) {
  return (
    <DockProvider>
      <DockNavigation />
      <RecipeSaveDock isNew={props.isNew} />
      <RecipeEdit />
    </DockProvider>
  )
}
