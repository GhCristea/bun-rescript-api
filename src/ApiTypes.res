// Shared types for the API

type httpMethod = GET | POST | PUT | DELETE | PATCH

type request = {
  method: httpMethod,
  url: string,
  pathname: string,
  params: dict<string>,
  query: dict<string>,
  body: JSON.t,
  headers: dict<string>,
}

type response = {
  status: int,
  body: JSON.t,
  headers: dict<string>,
}

type handler = request => promise<response>

type route = {
  method: httpMethod,
  path: string,
  handler: handler,
}
