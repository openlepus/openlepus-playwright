///|
async test "named probes keep arguments as data across reloads" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine())
  defer session.close()
  let page = session.page()
  let mark = page.init_global("exampleFlag", true)
  let script = page.add_init_script(
    (
      #|globalThis.echoProbe = async (...values) => values;
      #|globalThis.matchesProbe = (el, arg) => el.textContent === arg;
      #|globalThis.attachedProbe = el => el.isConnected;
      #|globalThis.listProbe = els => els.map(el => el.textContent);
      #|globalThis.readyProbe = n => document.querySelectorAll("b").length === n;
    ),
  )
  ignore(page.goto("data:text/html,<b>one</b><b>two</b>"))
  assert_eq(page.read_global("exampleFlag"), true)
  let data : Array[Json] = [
    "');throw Error('bad')//\n中文",
    { "nested": [false, null] },
  ]
  assert_eq(page.call_probe("echoProbe", args=data), Json::array(data))
  page.wait_for_probe("readyProbe", args=[2], polling=Float(10.0), timeout=2000)
  let items = page.locator("b")
  assert_eq(
    items
    .first()
    .call_probe("matchesProbe", arg=@playwright.JsValue::from_string("one"))
    .json(),
    true,
  )
  assert_eq(items.call_probe_all("listProbe").json(), ["one", "two"])
  let timed_out = try {
    page.wait_for_probe("readyProbe", args=[3], timeout=100)
    false
  } catch {
    _ => true
  }
  assert_true(timed_out)
  let missing = try {
    ignore(page.call_probe("echoProbe()"))
    false
  } catch {
    _ => true
  }
  assert_true(missing)
  let original = items.first().element_handle()
  assert_eq(original.call_probe("attachedProbe").json(), true)
  page.set_content("<b>one</b>")
  assert_eq(original.call_probe("attachedProbe").json(), false)
  assert_eq(items.first().call_probe("attachedProbe").json(), true)
  original.dispose()
  mark.dispose()
  script.dispose()
  ignore(page.reload())
  assert_eq(page.read_global("exampleFlag"), Json::null())
}

///|
async test "document geometry and timing share a browser context" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine())
  defer session.close()
  let page = session.page()
  page.set_viewport_size(width=360, height=480)
  page.set_content(
    "<!doctype html><body style='margin:0'><div style='width:700px;height:1200px'></div></body>",
  )
  let before = page.navigation_timing()
  page.scroll_to(10, 25)
  let size = page.viewport_metrics()
  assert_eq(size.inner_width, 360)
  assert_eq(size.document_width, 700)
  assert_eq(size.body_width, Some(700))
  assert_eq(size.first_image_width, None)
  assert_eq(size.scroll_x, 10.0)
  assert_eq(size.scroll_y, 25.0)
  let after = page.navigation_timing()
  assert_eq(before.time_origin, after.time_origin)
  assert_true(after.now >= before.now)
}
