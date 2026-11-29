import { Accessor, createContext, createMemo, Loading, ParentProps } from "solid-js";

interface User {
  id: string,
  username: string,
  email: string
}


export const UserContext = createContext<Accessor<User | null>>();


export default function UserProvider(props: ParentProps) {

  const user = createMemo<User | null>(async () => {
    const response = await fetch("/api/user/aboutme")
    if(response.status===401) return null
    if (!response.ok) {
      throw new Error('')
    }
    const body = await response.json() as User
    return body
  })

  return (
    <>
      <UserContext value={user}>
        {props.children}
      </UserContext>
    </>
  )

}
