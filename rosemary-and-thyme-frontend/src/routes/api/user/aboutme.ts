import { APIEvent } from "filesystem-routing/api";
import { env } from "node:process";

export async function GET({request,params}:APIEvent){
  const url=new URL('/user/aboutme',env.API_URL)
  const cookie=request.headers.get('cookie')
  return  fetch(url,{
    headers:cookie ? {cookie} : {}
  })

}
