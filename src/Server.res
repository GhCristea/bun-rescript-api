// Server entry point
let port: int = %raw(`parseInt(process.env.PORT ?? "3000", 10)`)

let routes: array<ApiTypes.route> = [
  {method: ApiTypes.GET, path: "/", handler: Hello.get},
  {method: ApiTypes.POST, path: "/echo", handler: Hello.echo},
  {
    method: ApiTypes.GET,
    path: "/health",
    handler: async _req =>
      ApiResponse.ok(JSON.Encode.object(Dict.fromArray([("healthy", JSON.Encode.bool(true))]))),
  },
]

let parseMethod = (m: string): ApiTypes.httpMethod =>
  switch m {
  | "GET" => ApiTypes.GET
  | "POST" => ApiTypes.POST
  | "PUT" => ApiTypes.PUT
  | "DELETE" => ApiTypes.DELETE
  | "PATCH" => ApiTypes.PATCH
  | _ => ApiTypes.GET
  }

let handleRequest = Router.handleRequest

// Top-level Bun.serve must be embedded with %%raw (not %raw). [web:150][web:140]
%%raw(`
Bun.serve({
  port,
  async fetch(bunReq) {
    const url = new URL(bunReq.url);

    let body = null;
    const ct = bunReq.headers.get("content-type") ?? "";
    if (ct.includes("application/json")) {
      try { body = await bunReq.json(); } catch(_) { body = null; }
    }

    const req = {
      method: parseMethod(bunReq.method),
      url: bunReq.url,
      pathname: url.pathname,
      params: {},
      query: Object.fromEntries(url.searchParams),
      body: body,
      headers: Object.fromEntries(bunReq.headers.entries()),
    };

    const res = await handleRequest(routes, req);

    console.log("handing", req.method, req.pathname)

    return new globalThis.Response(JSON.stringify(res.body), {
      status: res.status,
      headers: {
        "Content-Type": "application/json",
        ...res.headers,
      },
    });
  },
});
`)

Console.log("server started on " + `http://localhost:${Int.toString(port)}`)
