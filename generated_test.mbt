///|
async test "capture before the trigger, await later without a callback" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let page = session.page()
  let event = page.next_console(timeout=5000)
  defer event.cancel()
  page.set_content("<script>console.log('ready')</script>")
  let message = event.wait()
  assert_eq(message.text(), "ready")
  assert_eq(message.type_(), "log")
  let cancelled = page.next_console()
  cancelled.cancel()
  let rejected = try {
    ignore(cancelled.wait())
    false
  } catch {
    _ => true
  }
  assert_true(rejected)
  let expired = try {
    ignore(page.next_console(timeout=10).wait())
    false
  } catch {
    _ => true
  }
  assert_true(expired)
}

///|
async test "optional assertions, native regex, arrays and inherited methods" {
  let expect = @assertions.load()
  expect
  .expect_value(@playwright.JsValue::from_bigint(9007199254740993N))
  .to_be_greater_than(
    Bigint(@playwright.JsValue::from_bigint(9007199254740992N)),
  )
  expect
  .expect_value(@playwright.JsValue::from_string("ok"))
  .to_be(@playwright.JsValue::from_string("ok"))
  let failed = try {
    expect.expect_value(@playwright.JsValue::from_string("ok")).to_be_null()
    false
  } catch {
    _ => true
  }
  assert_true(failed)
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  p.set_content("<title>Inventory</title><p>Alpha</p><p>Beta</p>")
  expect.expect_page(p).to_have_title("Inventory")
  let item = p.get_by_text_full(
    RegExp(@playwright.Regex::new("^alpha$", flags="i")),
  )
  expect.expect_locator(item).to_have_text("Alpha")
  expect.expect_locator(item).not().to_have_text("Beta")
  assert_eq(p.locator("p").all().length(), 2)
  assert_eq(p.frames()[0].title(), "Inventory")
  assert_true(p.query_selector("missing") is None)
  let el = p.query_selector("p").unwrap()
  defer @async.protect_from_cancel(() => el.dispose())
  assert_eq(el.text_content(), Some("Alpha"))
  let h = p.evaluate_handle("({answer:42})")
  defer @async.protect_from_cancel(() => h.dispose())
  let value = h.get_properties().get("answer").unwrap()
  defer @async.protect_from_cancel(() => value.dispose())
  assert_eq(value.json_value().text(), "42")
}

///|
async test "nested options, cookies, intercepted headers and response payload" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), viewport={
    width: 430,
    height: 720,
  })
  defer session.close()
  let ctx = session.context()
  let url = "http://127.0.0.1:31888/report"
  ctx.add_cookies([
    @playwright.BrowserContextAddCookiesArgCookiesItem::new(
      name="a",
      value="yes",
      url~,
    ),
  ])
  assert_eq(ctx.cookies()[0].value(), "yes")
  let page = session.page()
  assert_eq(page.viewport_size().unwrap().width(), 430)
  let route = ctx.route(url, async fn(r, req) {
    r.fulfill_full(
      status=201,
      headers={ "x-original": req.http_method() },
      json=@playwright.JsValue::from_json({ "ok": true }),
    )
  })
  defer @async.protect_from_cancel(() => route.dispose())
  let response = page.goto(url).unwrap()
  assert_eq(response.headers().get("x-original"), Some("GET"))
  assert_eq(response.json().get("ok").text(), "true")
  let state = ctx.storage_state_full()
  assert_eq(state.cookies()[0].name(), "a")
}

///|
async test "optional drivers and APIRequestContext without external services" {
  let driver = @playwright.driver()
  assert_eq(driver.chromium().name(), "chromium")
  let api = driver.request().new_context()
  defer @async.protect_from_cancel(() => api.dispose())
  assert_eq(api.cookies().length(), 0)
  let android = @android.load()
  android.set_default_timeout(5000)
  ignore(@electron.load())
}

///|
async test "evaluate, async host function and multi-value selection" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  let registration = p.expose_function(
    "hostEcho",
    @playwright.JsFunction::from_async(async fn(args) {
      @async.sleep(1)
      args[0]
    }),
  )
  defer @async.protect_from_cancel(() => registration.dispose())
  assert_eq(p.evaluate_full(String("hostEcho('moon')")).text(), "moon")
  p.set_content(
    "<select multiple><option>a</option><option>b</option></select>",
  )
  let selected = p
    .locator("select")
    .select_option_full(ListOfString(["a", "b"]))
  assert_eq(selected.length(), 2)
  assert_eq(selected[1], "b")
}
