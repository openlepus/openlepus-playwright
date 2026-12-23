///|
extern "js" fn runtime() -> @js_async.Promise[@playwright.PlaywrightAssertions] =
  #| () => import("@playwright/test").then(p => p.expect)

///|
/// Load the optional assertions runtime on demand.
pub async fn load() -> @playwright.PlaywrightAssertions {
  runtime().wait()
}
