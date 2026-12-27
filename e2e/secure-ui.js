// WebKit requires TLS for the application's Secure session cookie on loopback.
import http from "node:http"
import https from "node:https"
import { readFileSync } from "node:fs"

https.createServer({
  key: readFileSync(process.argv[2] + "/key.pem"),
  cert: readFileSync(process.argv[2] + "/cert.pem"),
}, (req, res) => {
  const headers = { ...req.headers, host: "127.0.0.1:4819" }
  if (headers.origin === "https://127.0.0.1:4822") headers.origin = "http://127.0.0.1:4819"
  const upstream = http.request({
    hostname: "127.0.0.1", port: 4819, path: req.url, method: req.method, headers,
  }, response => {
    res.writeHead(response.statusCode, response.headers)
    response.pipe(res)
  })
  upstream.on("error", () => res.writeHead(502).end())
  req.pipe(upstream)
}).listen(4822, "127.0.0.1")
