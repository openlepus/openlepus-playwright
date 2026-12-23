///|
/// A listener belongs to one page. Dispose removes only this registration.
#external
pub type Subscription

///|
pub extern "js" fn Subscription::dispose(self : Subscription) -> Unit =
  #| token => { token.page.off(token.event, token.fn) }

///|
extern "js" fn listen_request(p : Page, cb : (Request) -> Unit) -> Subscription =
  #| (page,cb) => {const fn = r => cb(r); page.on("request",fn); return {page,event:"request",fn}}

///|
pub fn Page::on_request(
  self : Page,
  callback : (Request) -> Unit,
) -> Subscription {
  listen_request(self, callback)
}

///|
pub extern "js" fn Page::on_response(
  self : Page,
  callback : (Response) -> Unit,
) -> Subscription =
  #| (page,cb) => {const fn = r => cb(r); page.on("response",fn); return {page,event:"response",fn}}

///|
pub extern "js" fn Page::on_console(
  self : Page,
  callback : (ConsoleMessage) -> Unit,
) -> Subscription =
  #| (page,cb) => {const fn = r => cb(r); page.on("console",fn); return {page,event:"console",fn}}

///|
pub extern "js" fn Page::on_page_error(
  self : Page,
  callback : (String) -> Unit,
) -> Subscription =
  #| (page,cb) => {const fn = err => cb(String(err)); page.on("pageerror",fn); return {page,event:"pageerror",fn}}

///|
pub extern "js" fn Page::on_download(
  self : Page,
  callback : (Download) -> Unit,
) -> Subscription =
  #| (page,cb) => {const fn = d => cb(d); page.on("download",fn); return {page,event:"download",fn}}

///|
extern "js" fn listen_dialog(
  page : Page,
  cb : (Dialog) -> @js_async.Promise[Unit],
  error : (String) -> Unit,
) -> Subscription =
  #| (page,cb,error) => {
  #|   const fn = d => cb(d).catch(async e => {
  #|     await d.dismiss().catch(()=>{})
  #|     error(String(e))
  #|   })
  #|   page.on("dialog",fn)
  #|   return {page,event:"dialog",fn}
  #| }

///|
/// Accept or dismiss every dialog. On rejection we try dismissal and report the failure.
pub fn Page::on_dialog(
  self : Page,
  cb : async (Dialog) -> Unit,
  on_error~ : (String) -> Unit,
) -> Subscription {
  listen_dialog(self, d => @js_async.Promise::from_async(() => cb(d)), on_error)
}

///|
extern "js" fn download(
  p : Page,
  opts : Options,
) -> @js_async.Promise[Download] =
  #| (p,opts) => p.waitForEvent("download",opts)

///|
/// Start waiting before triggering the download.
pub async fn Page::wait_for_download(self : Page, timeout? : Int32) -> Download {
  let opts = options()
  if timeout is Some(ms) {
    opts.put_int("timeout", ms)
  }
  download(self, opts).wait()
}

///|
extern "js" fn intercept(
  page : Page,
  pattern : UrlMatcher,
  cb : (Route) -> @js_async.Promise[Unit],
  opts : Options,
  error : (String) -> Unit,
) -> @js_async.Promise[Disposable] =
  #| (page,pattern,cb,opts,error) => page.route(pattern,async route=>{
  #|   try { await cb(route) }
  #|   catch(e) {
  #|     error(String(e))
  #|     await route.abort().catch(()=>{})
  #|   }
  #| },opts)

///|
/// The handler must fulfill, continue or abort the request. A rejected handler
/// reports its error and aborts the outstanding request to avoid a hung client.
pub async fn Page::route(
  self : Page,
  pattern : String,
  handler : async (Route) -> Unit,
  times? : Int32,
  on_error~ : (String) -> Unit,
) -> Disposable {
  let opts = options()
  if times is Some(n) {
    guard n > 0 else { fail("times must be positive") }
    opts.put_int("times", n)
  }
  intercept(
    self,
    glob(pattern),
    r => @js_async.Promise::from_async(() => handler(r)),
    opts,
    on_error,
  ).wait()
}

///|
extern "js" fn fulfill_raw(
  route : Route,
  opts : Options,
) -> @js_async.Promise[Unit] =
  #| (r,o) => r.fulfill(o)

///|
pub async fn Route::fulfill(
  self : Route,
  status~ : Int32 = 200,
  body~ : String = "",
  content_type? : String,
) -> Unit {
  let opts = options()
  opts.put_int("status", status)
  opts.put_string("body", body)
  if content_type is Some(t) {
    opts.put_string("contentType", t)
  }
  fulfill_raw(self, opts).wait()
}

///|
#external
priv type UrlMatcher

///|
fn glob(s : String) -> UrlMatcher = "%identity"

///|
extern "js" fn predicate(f : (String) -> Bool) -> UrlMatcher =
  #| f => url => f(url.href)

///|
/// Match the absolute URL using a MoonBit predicate.
pub async fn Page::route_where(
  self : Page,
  matches : (String) -> Bool,
  handler : async (Route) -> Unit,
  on_error~ : (String) -> Unit,
) -> Disposable {
  intercept(
    self,
    predicate(matches),
    r => @js_async.Promise::from_async(() => handler(r)),
    options(),
    on_error,
  ).wait()
}

///|
extern "js" fn wait_response(
  p : Page,
  matches : (Response) -> Bool,
  opts : Options,
) -> @js_async.Promise[Response] =
  #| (p,f,o) => p.waitForResponse(f,o)

///|
pub async fn Page::wait_for_response_where(
  self : Page,
  matches : (Response) -> Bool,
  timeout? : Int32,
) -> Response {
  let opts = options()
  if timeout is Some(ms) {
    opts.put_int("timeout", ms)
  }
  let controller = @js_async.AbortController::new()
  opts.put_signal(controller.signal())
  wait_response(self, matches, opts).wait(abort_controller=controller)
}
