///|
async fn main {
  @playwright.with_browser(async fn(browser) {
    browser.with_page(async fn(page) {
      let errors = []
      let route = page.route(
        "**/api",
        async fn(r) {
          r.fulfill(status=422, content_type="text/plain", body="invalid")
        },
        times=1,
        on_error=e => errors.push(e),
      )
      let reply = page.goto("http://127.0.0.1:31888/api").unwrap()
      assert_eq(reply.status(), 422)
      assert_eq(reply.text(), "invalid")
      route.dispose()
      assert_eq(errors, [])
    })
  })
}
