///|
extern "js" fn runtime() -> @js_async.Promise[@playwright.Android] =
  #| () => import("playwright-core").then(p => p._android)

///|
/// Load the optional android runtime on demand.
pub async fn load() -> @playwright.Android {
  runtime().wait()
}
