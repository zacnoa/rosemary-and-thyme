import http from "node:http"
import https from "node:https"
import { generateKeyPairSync, sign, randomUUID } from "node:crypto"
import { readFileSync } from "node:fs"
import { buffer } from "node:stream/consumers"

const objects = new Map()
const mail = []
const codes = new Map()
const issuer = "https://127.0.0.1:4821"
const { privateKey, publicKey } = generateKeyPairSync("rsa", { modulusLength: 2048 })
const key = { ...publicKey.export({ format: "jwk" }), kid: "local", use: "sig", alg: "RS256" }
let email = "google@example.com"
let failDelete = false
let failedDeletes = 0

function idToken(profile) {
  const now = Math.floor(Date.now() / 1000)
  const encode = data => Buffer.from(JSON.stringify(data)).toString("base64url")
  const header = encode({ alg: key.alg, kid: key.kid, typ: "JWT" })
  const payload = encode({ iss: issuer, aud: "test", iat: now, exp: now + 300, ...profile })
  const input = header + "." + payload
  return input + "." + sign("sha256", Buffer.from(input), privateKey).toString("base64url")
}

async function serve(req, res) {
  const { pathname, searchParams } = new URL(req.url, issuer)
  const body = await buffer(req)
  function reply(status, data = "", type = "text/plain") {
    res.writeHead(status, { "Content-Type": type })
    res.end(data)
  }
  const json = data => reply(200, JSON.stringify(data), "application/json")
  const xml = data => reply(200, data, "application/xml")
  res.setHeader("Access-Control-Allow-Origin", req.headers.origin === "https://127.0.0.1:4822" ? req.headers.origin : "http://127.0.0.1:4819")
  res.setHeader("Access-Control-Allow-Headers", "Content-Type, If-None-Match")
  res.setHeader("Access-Control-Allow-Methods", "GET, PUT, OPTIONS")
  if (req.method === "OPTIONS") return reply(204)
  if (pathname === "/state") return json({ mail, keys: [...objects.keys()], failedDeletes })
  if (pathname === "/control" && req.method === "POST") {
    const settings = JSON.parse(body)
    email = settings.email ?? email
    failDelete = settings.failDelete ?? failDelete
    return reply(204)
  }

  if (pathname === "/emails") {
    mail.push(JSON.parse(body))
    return json({ id: randomUUID() })
  }

  if (pathname === "/.well-known/openid-configuration") return json({
    issuer, authorization_endpoint: issuer + "/authorize", token_endpoint: issuer + "/token",
    userinfo_endpoint: issuer + "/userinfo", jwks_uri: issuer + "/keys",
    response_types_supported: ["code"], subject_types_supported: ["public"],
    id_token_signing_alg_values_supported: ["RS256"], code_challenge_methods_supported: ["S256"],
    token_endpoint_auth_methods_supported: ["client_secret_basic", "client_secret_post"],
  })
  if (pathname === "/keys") return json({ keys: [key] })
  if (pathname === "/authorize") {
    const url = new URL(searchParams.get("redirect_uri"))
    if (url.origin !== "http://127.0.0.1:4818") return reply(400)
    const code = randomUUID()
    codes.set(code, { email, sub: email, email_verified: true, nonce: searchParams.get("nonce") })
    url.searchParams.set("code", code)
    url.searchParams.set("state", searchParams.get("state"))
    res.setHeader("Location", url.href)
    return reply(302)
  }
  if (pathname === "/token") {
    const code = new URLSearchParams(body.toString()).get("code")
    const profile = codes.get(code)
    if (!profile) return reply(400)
    codes.delete(code)
    return json({ access_token: "local", token_type: "Bearer", expires_in: 300, id_token: idToken(profile) })
  }
  if (pathname === "/userinfo") return json({ email, sub: email, email_verified: true })

  // Only implement S3 operations used by this application.
  const path = decodeURIComponent(pathname).replace(/^\/test\/?/, "")
  if (searchParams.has("list-type")) {
    const prefix = searchParams.get("prefix") ?? ""
    const entries = [...objects].filter(([k]) => k.startsWith(prefix))
    return xml('<ListBucketResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/"><IsTruncated>false</IsTruncated>' +
      entries.map(([k, data]) => `<Contents><Key>${k}</Key><Size>${data.length}</Size></Contents>`).join("") +
      "</ListBucketResult>")
  }
  if (req.method === "PUT" && path.startsWith("users/")) {
    if (!searchParams.has("X-Amz-Signature") || req.headers["if-none-match"] !== "*" ||
      req.headers["content-type"] !== "image/png") return reply(400)
    if (objects.has(path)) return reply(412)
    objects.set(path, body)
    return reply(200)
  }
  if (searchParams.has("delete")) {
    const keys = [...body.toString().matchAll(/<Key>([^<]+)<\/Key>/g)].map(match => match[1])
    if (failDelete) failedDeletes++
    const errors = failDelete ? keys.map(k => `<Error><Key>${k}</Key><Code>InternalError</Code></Error>`).join("") : ""
    if (!failDelete) for (const k of keys) objects.delete(k)
    return xml(`<DeleteResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">${errors}</DeleteResult>`)
  }
  if (pathname.startsWith("/recipe-images/") && searchParams.has("token")) {
    const [, , user, recipe, id] = pathname.split("/")
    const data = objects.get(`users/${user}/recipes/${recipe}/images/${id}`)
    if (data) return reply(200, data, "image/png")
    if (id?.startsWith("50000000-")) return reply(200, Buffer.from("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=", "base64"), "image/png")
  }
  console.error("Unhandled local request", req.method, pathname)
  reply(404)
}

const tls = { key: readFileSync(process.argv[2] + "/key.pem"), cert: readFileSync(process.argv[2] + "/cert.pem") }
https.createServer(tls, serve).listen(4821, "127.0.0.1")
http.createServer(serve).listen(4820, "127.0.0.1")
