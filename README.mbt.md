# openlepus/playwright

Typed browser automation for the MoonBit JS target. Install `playwright-core@1.66.0` in the consuming Node.js project and install the browsers you use with its CLI. Import `"openlepus/playwright"` in the test package. Add `"moonbitlang/async"` when managing tasks or cancellation yourself.

```moonbit nocheck
///|
async test "query by label" {
  @playwright.with_browser(engine=Chromium, async fn(browser) {
    browser.with_page(async fn(page) {
      page.set_content("<label>Name<input></label>")
      let field = page.get_by_label("Name")
      field.fill("Ada")
      assert_eq(field.input_value(), "Ada")
    })
  })
}
```

## Ownership

`with_browser` closes its browser on return, error or cancellation. `Browser::with_page` creates an isolated context and closes the context and its pages. Use `Engine::driver` and `BrowserType::launch` for manual ownership. Protect asynchronous cleanup with `@async.protect_from_cancel`. Keep handle use inside its owner’s lifetime.

## Network and events

Register routes before navigating. Each asynchronous handler must call `fulfill`, `continue_` or `abort`. Supply `on_error` to collect rejected callbacks and assert the collection is empty before leaving the test. A rejected route is aborted. Dispose the returned registration asynchronously. Event listeners return a separate synchronous subscription. Dispose it before dropping captured state. A dialog listener must accept or dismiss each dialog.

## Values

Clock ticks and timestamps are milliseconds represented by Int64, limited to exact JavaScript integers. Timeouts are milliseconds. `goto` and `reload` can return None. A missing attribute returns None. `evaluate` takes trusted JavaScript and returns a JSON value. Undefined becomes JSON null. Use screenshots and response bodies as Bytes. Treat storage state, traces and screenshots as potentially sensitive.

The installed package includes generated source. Consumers do not need the generator, TypeScript or a checkout of Playwright. See the public interface for the selected overloads and options.
