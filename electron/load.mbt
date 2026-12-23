///|
extern "js" fn runtime() -> @js_async.Promise[@playwright.Electron] =
  #| () => import("playwright-core").then(p => p._electron)

///|
/// Load the optional electron runtime on demand.
pub async fn load() -> @playwright.Electron {
  runtime().wait()
}
