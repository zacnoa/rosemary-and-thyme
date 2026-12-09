import DockProvider from "../pages/shared/dock-context/dockContext"
import DockHome from "../pages/shared/dock-context/modules/dockHome"
import DockSearch from "../pages/shared/dock-context/modules/dockSearch"
import DockUser from "../pages/shared/dock-context/modules/dockUser"
import UserProvider from "../pages/shared/user-context/userContext"

export default function MainPage() {

  return (
    <UserProvider>
      <DockProvider>
        <DockHome />
        <DockSearch />
        <DockUser />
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
