import { Meta } from "@solidjs/meta"
import LandingPage from "../pages/landing-page/landingPage"
import DockProvider from "../pages/shared/dock-context/dockContext"
import DockNavigation from "../pages/shared/dock-context/dockNavigation"
import UserProvider from "../pages/shared/user-context/userContext"

export default function MainPage() {
  return (
    <UserProvider>
      <Meta name="description" content="Rosemary & Thyme is a digital notebook to write, organize, and find the recipes you make." />
      <DockProvider>
        <DockNavigation />
        <LandingPage />
      </DockProvider>
    </UserProvider>
  )
}
