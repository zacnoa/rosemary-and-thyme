import RecipesPage from "../../pages/recipes-page/recipesPage"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../pages/shared/dock-context/dockNavigation"
import UserProvider from "../../pages/shared/user-context/userContext"

export default function RecipesRoute() {
  return (
    <UserProvider>
      <DockProvider>
        <DockNavigation />
        <RecipesPage />
      </DockProvider>
    </UserProvider>
  )
}
