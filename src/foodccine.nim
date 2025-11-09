import asyncdispatch, httpclient, json

const api = "https://data.foodccine.com/api/v2"
var headers = newHttpHeaders({
  "Connection": "keep-alive", 
  "Host": "data.foodccine.com",
  "Content-Type": "application/json", 
  "accept": "application/json", 
  "user-agent": "Dalvik/2.1.0 (Linux; U; Android 7.1.2; SM-G965N Build/QP1A.190711.020)"
})
var language="en"

proc set_language*(lang: string = "en") =
  language = lang

proc get_recipe_list*(page:int=1): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/recipe/?page=" & $page & "&language=" & language)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc search_req*(q:string,page:int=1): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/search/?search=" & q & "&page=" & $page & "&language=" & language)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_languages*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/language")
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_recipe_by_id*(id:int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/recipe/" & $id & "&language=" & language)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
