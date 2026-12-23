# openlepus/playwright

Typed browser automation for the MoonBit JS target. Install `playwright-core@1.66.0` in the consuming Node.js project and install the browsers you use with its CLI. Import `"openlepus/playwright"` in the test package. Add `"moonbitlang/async"` when managing tasks or cancellation yourself.

```moonbit nocheck
///|
async test "query by label" {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<label>Name<input></label>")
  let field = page.get_by_label("Name")
  field.fill("Ada")
  assert_eq(field.input_value(), "Ada")
}
```

## Ownership

`@playwright.launch()` starts headless Chromium with a fresh context and one ready page. Register `defer session.close()` immediately. It waits for context cleanup and browser shutdown even when a test fails or is cancelled. Repeated closes are safe.

```moonbit nocheck
///|
async test "custom viewport" {
  let session = @playwright.launch(engine=Firefox, locale="fr-FR", viewport={
    width: 415,
    height: 720,
  })
  defer session.close()
  let page = session.page()
  assert_eq(page.viewport_size().unwrap().width(), 415)
}
```

`session.page()` always returns the initial page. Open another tab with `session.context().new_page()`. Use `session.browser()` for other isolated contexts. For a custom browser, pass `executable_path`, `headless` or `has_touch` to launch. The lower-level `Engine::driver` and `BrowserType::launch` remain available for manual ownership.

## Network and events

MoonBit implicitly waits at each async call. For one event, register before the action to avoid racing a fast response. A pending event removes its listener when it resolves, times out or is cancelled. The default timeout is 30 seconds. Use a positive timeout in milliseconds.

```moonbit nocheck
///|
async test "sequential browser actions" {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<button onclick=\"console.log('saved')\">Save</button>")
  let saved = page.next_console(timeout=5000)
  defer saved.cancel()
  page.get_by_text("Save").click()
  assert_eq(saved.wait().text(), "saved")
}
```

Register routes before navigating. Each asynchronous handler must call `fulfill`, `continue_` or `abort`. Supply `on_error` to collect rejected callbacks and assert the collection is empty before leaving the test. A rejected route is aborted. Dispose the returned registration asynchronously. Event listeners return a separate synchronous subscription. Dispose it before dropping captured state. A dialog listener must accept or dismiss each dialog.

## Values

Clock ticks and timestamps are milliseconds represented by Int64, limited to exact JavaScript integers. Timeouts are milliseconds. `goto` and `reload` can return None. A missing attribute returns None. `evaluate` takes trusted JavaScript and returns a JSON value. Undefined becomes JSON null. Use screenshots and response bodies as Bytes. Treat storage state, traces and screenshots as potentially sensitive.

The installed package includes generated source. Consumers do not need the generator, TypeScript or a checkout of Playwright. Look for `_full` when a simple string argument needs a union such as `page.get_by_text_full(RegExp(@playwright.Regex::new("^Ready$")))`. Additional documentation overloads use numeric suffixes. The public interface lists the exact argument types. `JsValue` carries native data. Use `JsValue::from_json` and `.json()` for JSON-compatible payloads.

## Optional packages

Import `openlepus/playwright/assertions` and install `@playwright/test@1.66.0` to use `@assertions.load().expect_page(page).to_have_title("Ready")`. Snapshot matchers require a Playwright Test context. The `openlepus/playwright/android` and `openlepus/playwright/electron` packages each expose `load()` and require the corresponding runtime environment for device or application tests.
