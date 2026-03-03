// Example route module
// Note: directories don't create module namespaces; file name does. [web:31]

let get: ApiTypes.handler = async _req =>
  ApiResponse.ok(
    JSON.Encode.object(
      Dict.fromArray([("message", JSON.Encode.string("Hello from ReScript + Bun!"))]),
    ),
  )

let echo: ApiTypes.handler = async req => ApiResponse.ok(req.body)
