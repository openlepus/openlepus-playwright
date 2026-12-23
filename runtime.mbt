///|
#external
priv type Options

///|
extern "js" fn options() -> Options =
  #| () => ({})

///|
extern "js" fn Options::put_string(
  self : Options,
  key : String,
  value : String,
) -> Unit =
  #| (o,k,v) => {o[k]=v}

///|
extern "js" fn Options::put_int(
  self : Options,
  key : String,
  value : Int32,
) -> Unit =
  #| (o,k,v) => {o[k]=v}

///|
extern "js" fn Options::put_bool(
  self : Options,
  key : String,
  value : Bool,
) -> Unit =
  #| (o,k,v) => {o[k]=v}

///|
extern "js" fn Options::put_signal(
  self : Options,
  signal : @js_async.AbortSignal,
) -> Unit =
  #| (o,s) => {o.signal=s}

///|
pub(all) enum Engine {
  Chromium
  Firefox
  WebKit
}

///|
extern "js" fn engine(name : String) -> @js_async.Promise[BrowserType] =
  #| name => import("playwright-core").then(pw => pw[name])

///|
/// Load the official driver installed by the consuming Node.js project.
pub async fn Engine::driver(self : Engine) -> BrowserType {
  engine(
    match self {
      Chromium => "chromium"
      Firefox => "firefox"
      WebKit => "webkit"
    },
  ).wait()
}

///|
/// Close the browser on normal return, error or cancellation.
pub async fn[T] with_browser(
  run : async (Browser) -> T,
  engine~ : Engine = Chromium,
  headless~ : Bool = true,
  executable_path? : String,
) -> T {
  let b = engine.driver().launch(headless~, executable_path?)
  defer @async.protect_from_cancel(() => b.close())
  run(b)
}

///|
pub async fn[T] Browser::with_page(
  self : Browser,
  run : async (Page) -> T,
  locale? : String,
) -> T {
  let context = self.new_context(locale?)
  defer @async.protect_from_cancel(() => context.close())
  run(context.new_page())
}
