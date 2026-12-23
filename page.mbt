///|
extern "js" fn viewport(
  p : Page,
  w : Int32,
  h : Int32,
) -> @js_async.Promise[Unit] =
  #| (p,width,height) => p.setViewportSize({width,height})

///|
pub async fn Page::set_viewport_size(
  self : Page,
  width~ : Int32,
  height~ : Int32,
) -> Unit {
  viewport(self, width, height).wait()
}

///|
#external
priv type Nullable[T]

///|
extern "js" fn is_null(x : Nullable[Response]) -> Bool =
  #| x => x == null

///|
fn[T] unwrap_js(x : Nullable[T]) -> T = "%identity"

///|
fn response(x : Nullable[Response]) -> Response? {
  if is_null(x) {
    None
  } else {
    Some(unwrap_js(x))
  }
}

///|
extern "js" fn navigate(
  p : Page,
  url : String,
  opts : Options,
) -> @js_async.Promise[Nullable[Response]] =
  #| (p,url,opts) => p.goto(url,opts)

///|
extern "js" fn refresh(p : Page) -> @js_async.Promise[Nullable[Response]] =
  #| p => p.reload()

///|
pub async fn Page::goto(
  self : Page,
  url : String,
  timeout? : Int32,
) -> Response? {
  let opts = options()
  if timeout is Some(ms) {
    opts.put_int("timeout", ms)
  }
  response(navigate(self, url, opts).wait())
}

///|
pub async fn Page::reload(self : Page) -> Response? {
  response(refresh(self).wait())
}

///|
extern "js" fn string_is_null(x : Nullable[String]) -> Bool =
  #| x => x == null

///|
fn nullable_string(x : Nullable[String]) -> String? {
  if string_is_null(x) {
    None
  } else {
    Some(unwrap_js(x))
  }
}

///|
extern "js" fn attribute(
  loc : Locator,
  key : String,
) -> @js_async.Promise[Nullable[String]] =
  #| (l,key) => l.getAttribute(key)

///|
pub async fn Locator::get_attribute(self : Locator, key : String) -> String? {
  nullable_string(attribute(self, key).wait())
}

///|
extern "js" fn text_value(loc : Locator) -> @js_async.Promise[Nullable[String]] =
  #| l => l.textContent()

///|
pub async fn Locator::text_content(self : Locator) -> String? {
  nullable_string(text_value(self).wait())
}

///|
extern "js" fn eval_json(p : Page, expr : String) -> @js_async.Promise[String] =
  #| (p,expr) => p.evaluate(expr).then(value => JSON.stringify(value) ?? "null")

///|
/// Evaluate trusted page code. Undefined maps to JSON null.
pub async fn Page::evaluate(self : Page, expression : String) -> Json {
  @json.parse(eval_json(self, expression).wait())
}

///|
extern "js" fn storage(ctx : BrowserContext) -> @js_async.Promise[String] =
  #| ctx => ctx.storageState().then(value => JSON.stringify(value))

///|
/// Includes cookies. Keep the returned data out of logs and test artifacts.
pub async fn BrowserContext::storage_state(self : BrowserContext) -> Json {
  @json.parse(storage(self).wait())
}

///|
pub(all) enum ColorScheme {
  Light
  Dark
  NoPreference
}

///|
extern "js" fn media(p : Page, scheme : String) -> @js_async.Promise[Unit] =
  #| (p,colorScheme) => p.emulateMedia({colorScheme})

///|
pub async fn Page::emulate_media(
  self : Page,
  color_scheme~ : ColorScheme,
) -> Unit {
  media(
    self,
    match color_scheme {
      Light => "light"
      Dark => "dark"
      NoPreference => "no-preference"
    },
  ).wait()
}

///|
extern "js" fn wait_until(
  p : Page,
  expression : String,
  opts : Options,
) -> @js_async.Promise[Unit] =
  #| (p,expression,opts) => p.waitForFunction(expression,undefined,opts).then(handle=>handle.dispose())

///|
/// Wait until a trusted expression is truthy. Release the result handle immediately.
pub async fn Page::wait_for_function(
  self : Page,
  expression : String,
  timeout? : Int32,
) -> Unit {
  let opts = options()
  if timeout is Some(ms) {
    opts.put_int("timeout", ms)
  }
  let controller = @js_async.AbortController::new()
  opts.put_signal(controller.signal())
  wait_until(self, expression, opts).wait(abort_controller=controller)
}
