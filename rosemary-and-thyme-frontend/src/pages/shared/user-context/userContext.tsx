import { createContext, createMemo, type Accessor, type ParentProps, type Refreshable } from "solid-js"
import { getAboutMe, type User } from "./getAboutMe"

export const UserContext = createContext<Refreshable<Accessor<User | null>>>()

/**
 * Exposes an accessor for the current user or null through context.
 *
 * @param props - Child content.
 * @returns The user context provider and its children.
 */
export default function UserProvider(props: ParentProps) {
  const user = createMemo<User | null>(() => getAboutMe())

  return <UserContext value={user}>{props.children}</UserContext>
}
