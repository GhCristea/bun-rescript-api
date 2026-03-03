// Response builder helpers

let make = (
  ~status: int=200,
  ~headers: dict<string>=Dict.make(),
  body: JSON.t,
): ApiTypes.response => {
  {status, body, headers}
}

let json = (~status: int=200, body: JSON.t) => make(~status, body)

let ok = (data: JSON.t) => json(data)
let created = (data: JSON.t) => json(~status=201, data)
let noContent = () => make(~status=204, JSON.Encode.null)

let errorObj = message =>
  JSON.Encode.object(Dict.fromArray([("error", JSON.Encode.string(message))]))

let notFound = (~message="Not found", ()) => json(~status=404, errorObj(message))
let badRequest = (~message="Bad request", ()) => json(~status=400, errorObj(message))
let internalError = (~message="Internal server error", ()) => json(~status=500, errorObj(message))
