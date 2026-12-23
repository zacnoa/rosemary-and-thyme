import { Title } from "@solidjs/meta"
import PrivacyPolicyPage from "../../pages/privacy-policy-page/privacyPolicyPage"
import DockProvider from "../../pages/shared/dock-context/dockContext"
import DockNavigation from "../../pages/shared/dock-context/dockNavigation"
import UserProvider from "../../pages/shared/user-context/userContext"

export default function PrivacyPolicyRoute() {
  return (
    <UserProvider>
      <Title>Privacy Policy | Rosemary &amp; Thyme</Title>
      <DockProvider>
        <DockNavigation />
        <PrivacyPolicyPage />
      </DockProvider>
    </UserProvider>
  )
}
