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

## Named page probes

Use `page.install_probe(path)` before navigation to register a compiled browser script. Keep its disposable until page cleanup or dispose it to stop installation on future documents. Each frame receives its own globals. `page.init_global(name, value)` registers JSON data in the same way. Playwright does not specify ordering between initialization scripts.

`page.call_probe(name, args=[...])` invokes one trusted global property as a function. `page.read_global(name)` reads a property. Both await promises and return JSON, mapping undefined to null. Names are literal keys. Pass data separately, including quotes and newlines. Use `page.wait_for_probe(name, args=[...], timeout=5000)` with a repeatable predicate. It releases the result handle. Cancelling a wait does not undo actions that page code already performed.

`locator.call_probe(name, arg=value)` passes the matched element followed by a JsValue. `call_probe_all` passes the entire matching array in document order. Use `ElementHandle::call_probe` to inspect the original node after a DOM update. The result is a JsValue. Keep element-specific rules in the browser script.

`page.viewport_metrics()` samples CSS widths, scroll position and the first image's natural width in one turn. `page.scroll_to(x, y)` uses CSS pixels. `page.navigation_timing()` returns the page clock, document time origin and optional negotiated protocol.
