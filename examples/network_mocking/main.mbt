///|
async fn main {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  let errors = []
  let route = page.route(
    "**/api",
    async fn(r) {
      r.fulfill(status=422, content_type="text/plain", body="invalid")
    },
    times=1,
    on_error=e => errors.push(e),
  )
  defer @async.protect_from_cancel(() => route.dispose())
  let reply = page.goto("http://127.0.0.1:31888/api").unwrap()
  assert_eq(reply.status(), 422)
  assert_eq(reply.text(), "invalid")
  assert_eq(errors, [])
}
