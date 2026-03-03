// Minimal router — matches method + exact path

let matchRoute = (
  routes: array<ApiTypes.route>,
  method: ApiTypes.httpMethod,
  pathname: string,
): option<ApiTypes.handler> =>
  routes
  ->Belt.Array.getBy(r => r.method == method && r.path == pathname)
  ->Belt.Option.map(r => r.handler)

let handleRequest = async (
  routes: array<ApiTypes.route>,
  req: ApiTypes.request,
): ApiTypes.response =>
  switch matchRoute(routes, req.method, req.pathname) {
  | Some(handler) =>
    try {
      await handler(req)
    } catch {
    | _ => ApiResponse.internalError()
    }
  | None => ApiResponse.notFound()
  }
