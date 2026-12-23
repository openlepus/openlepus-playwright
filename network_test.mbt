///|
async test "one-shot interception, response order, subscription and route disposal" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  let errors = []
  let url = "http://127.0.0.1:31888/api"
  let events = []
  let sub = p.on_request(r => if r.url() == url { events.push(r.http_method()) })
  let res = p.on_response(r => {
    if r.url() == url {
      events.push(r.status().to_string())
    }
  })
  defer res.dispose()
  let base = p.route(
    url,
    async fn(r) {
      r.fulfill(status=202, body="accepted", content_type="text/plain")
    },
    on_error=e => errors.push(e),
  )
  defer @async.protect_from_cancel(() => base.dispose())
  let one = p.route(
    url,
    async fn(r) {
      r.fulfill(status=422, body="invalid", content_type="text/plain")
    },
    times=1,
    on_error=e => errors.push(e),
  )
  let first = p.goto(url).unwrap()
  assert_eq(first.status(), 422)
  assert_eq(first.text(), "invalid")
  sub.dispose()
  sub.dispose()
  let next = p.goto(url).unwrap()
  assert_eq(next.status(), 202)
  assert_eq(next.body(), b"accepted")
  one.dispose()
  assert_eq(events, ["GET", "422", "202"])
  assert_eq(errors, [])
}

///|
async test "handler failure and abort reject navigation without a hanging request" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  let errors = []
  let h = p.route(
    "**/failure",
    async fn(r) {
      if r.request().url().contains("throw") {
        fail("intentional")
      }
      r.abort()
    },
    on_error=e => errors.push(e),
  )
  defer @async.protect_from_cancel(() => h.dispose())
  for action in ["throw", "abort"] {
    let failed = try {
      let _ = p.goto(
        "http://127.0.0.1:31888/" + action + "/failure",
        timeout=4000,
      )
      false
    } catch {
      e => !e.to_string().contains("Timeout")
    }
    assert_true(failed)
  }
  assert_eq(errors.length(), 1)
  assert_true(errors[0].contains("intentional"))
}

///|
async test "trial expires at exactly fifteen seconds" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  let c = p.clock()
  c.install()
  c.pause_at(4102444800000L)
  p.set_content(
    "<title>pending</title><script>setTimeout(()=>document.title='expired',15000)</script>",
  )
  c.run_for(14999L)
  assert_eq(p.title(), "pending")
  c.run_for(1L)
  assert_eq(p.title(), "expired")
}

///|
async test "URL and response predicates" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  let errors = []
  let h = p.route_where(
    url => url.has_suffix("/probe"),
    async fn(r) { r.fulfill(status=202, content_type="text/plain", body="ok") },
    on_error=e => errors.push(e),
  )
  defer @async.protect_from_cancel(() => h.dispose())
  let url = "http://127.0.0.1:31888/probe"
  async fn observe() -> Unit {
    let response = p.wait_for_response_where(
      r => r.status() == 202,
      timeout=5000,
    )
    assert_eq(response.url(), url)
  }
  async fn navigate() -> Unit {
    @async.pause()
    ignore(p.goto(url))
  }
  ignore(@async.all([observe, navigate]))
  assert_eq(errors, [])
}
