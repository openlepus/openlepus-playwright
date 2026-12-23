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
