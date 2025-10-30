import asyncdispatch, httpclient, json, uri

proc short_link*(url:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    let data = %*{"longUrl": encodeUrl(url)}
    client.headers = newHttpHeaders({"Connection": "keep-alive", "content-type": "application/json","host": "tiny.owlbyte.org", "user-agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36","Origin":"https://tiny.owlbyte.org","Referer":"https://tiny.owlbyte.org/"})
    let response = await client.post("https://tiny.owlbyte.org/shorten/",body = $data)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
