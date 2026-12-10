import DockProvider from "../pages/shared/dock-context/dockContext"
import DockNavigation from "../pages/shared/dock-context/dockNavigation"
import UserProvider from "../pages/shared/user-context/userContext"

export default function MainPage() {

  return (
    <UserProvider>
      <DockProvider>
        <DockNavigation />
        <main>
          <p>Rosemary & Thyme</p>
          <p>by zacnoa</p>
          <a href="/recipes/20000000-0000-4000-8000-000000000099">
            Test recipe 404
          </a>
        </main>
      </DockProvider>
    </UserProvider>
  )

}
