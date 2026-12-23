///|
let browser_slots : @async.Semaphore = @async.Semaphore(2)

///|
fn test_engine() -> @playwright.Engine {
  match @env.get_env_var("PW_ENGINE") {
    Some("firefox") => Firefox
    Some("webkit") => WebKit
    Some("chromium") | None => Chromium
    _ => abort("Unknown PW_ENGINE")
  }
}

///|
async test "navigation, nullable attributes, locale and form controls" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  p.set_viewport_size(width=320, height=740)
  let _ = p.goto("data:text/html,<title>Test</title>")
  assert_eq(p.title(), "Test")
  let _ = p.reload()
  p.set_content(
    "<label>名字<input></label><button onclick=\"document.title=innerWidth+'x'+innerHeight+document.querySelector('input').value\">保存</button>",
  )
  let field = p.get_by_label("名字")
  field.fill("中文 input")
  assert_eq(field.input_value(), "中文 input")
  assert_eq(field.get_attribute("missing"), None)
  let button = p.get_by_text("保存", exact=true)
  assert_eq(button.count(), 1)
  assert_eq(button.text_content(), Some("保存"))
  button.click(timeout=3000)
  assert_eq(p.title(), "320x740中文 input")
}

///|
async fn click_error(l : @playwright.Locator) -> String {
  try {
    l.click(timeout=250)
    ""
  } catch {
    e => e.to_string()
  }
}

///|
async test "actionability, strictness and delayed enablement" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  p.set_content(
    "<button hidden>hidden</button><button disabled>disabled</button>",
  )
  assert_true(click_error(p.locator("#absent")).contains("Timeout"))
  assert_true(click_error(p.locator("button").first()).contains("Timeout"))
  assert_true(click_error(p.locator("button").last()).contains("Timeout"))
  assert_true(click_error(p.locator("button")).contains("strict mode"))
  p.set_content(
    "<button disabled onclick=\"document.title='clicked'\">go</button><script>setTimeout(()=>document.querySelector('button').disabled=false,150)</script>",
  )
  p.locator("button").click(timeout=3000)
  assert_eq(p.title(), "clicked")
}

///|
async test "session owns the ready page, additional pages and browser" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(
    engine=test_engine(),
    headless=true,
    locale="fr-FR",
    viewport={ width: 415, height: 720, },
  )
  defer session.close()
  let page = session.page()
  page.set_content("<title>owned</title>")
  assert_eq(session.page().title(), "owned")
  assert_eq(page.evaluate("navigator.language"), "fr-FR")
  assert_eq(page.viewport_size().unwrap().width(), 415)
  let sibling = session.context().new_page()
  assert_eq(session.context().pages().length(), 2)
  session.close()
  assert_true(page.is_closed())
  assert_true(sibling.is_closed())
  assert_false(session.browser().is_connected())
  session.close()
}

///|
async test "defer releases the session on a test error" {
  browser_slots.acquire()
  defer browser_slots.release()
  let mut observed : @playwright.Browser? = None
  let failed = try {
    let session = @playwright.launch(engine=test_engine())
    defer session.close()
    observed = Some(session.browser())
    fail("intentional failure")
  } catch {
    e => e.to_string().contains("intentional failure")
  }
  assert_true(failed)
  assert_false(observed.unwrap().is_connected())
}

///|
async test "cancelled action still awaits session cleanup" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine())
  async fn action() -> Bool {
    defer session.close()
    session.page().locator("#never").click(timeout=15000)
    false
  }
  async fn cancel_after_start() -> Bool {
    @async.pause()
    true
  }
  assert_true(@async.any([action, cancel_after_start]))
  assert_true(session.page().is_closed())
  assert_false(session.browser().is_connected())
}
