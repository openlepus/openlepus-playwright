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
async fn on_page(run : async (@playwright.Page) -> Unit) -> Unit {
  browser_slots.acquire()
  defer browser_slots.release()
  @playwright.with_browser(engine=test_engine(), async fn(b) {
    b.with_page(run, locale="zh-CN")
  })
}

///|
async test "navigation, nullable attributes, locale and form controls" {
  on_page(async fn(p) {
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
  })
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
  on_page(async fn(p) {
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
  })
}

///|
async test "failure closes browser and cancellation closes the page" {
  browser_slots.acquire()
  defer browser_slots.release()
  let mut observed : @playwright.Browser? = None
  let failed = try {
    @playwright.with_browser(engine=test_engine(), async fn(b) {
      observed = Some(b)
      let mut page : @playwright.Page? = None
      let result = @async.with_timeout_opt(1200, async fn() {
        b.with_page(async fn(p) {
          page = Some(p)
          p.locator("#never").click(timeout=15000)
        })
      })
      guard result is None else { fail("did not cancel") }
      guard page is Some(p) && p.is_closed() else { fail("page still open") }
      fail("intentional failure")
    })
    false
  } catch {
    e => e.to_string().contains("intentional failure")
  }
  assert_true(failed)
  assert_false(observed.unwrap().is_connected())
}
