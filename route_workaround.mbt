///|
extenum @moonback.TypedBox += {
  RouteTemplate(String)
}

///|
let route_key : @moonback.TypedKey[String] = TypedKey(
  name="otelmoonback.route",
  box=route => RouteTemplate(route),
  unbox=value => {
    match value {
      RouteTemplate(route) => Some(route)
      _ => None
    }
  },
)

///|
/// Sets this request's full, low-cardinality route template, used for the
/// final span name, the `http.route` attribute, and duration labels.
/// Moonback does not expose the matched route, so call at the start of
/// the matched handler with the registered path. Include mount prefixes,
/// e.g. `/api/users/:id`.
pub fn set_route(req : @moonback.Request, template : String) -> Unit {
  req.ctx.set_userdata(route_key, template)
}
