# OpenLepus Playwright

[简体中文](README.zh-CN.md) · [API guide](README.mbt.md) · [Design](docs/design.md)

Write browser tests in MoonBit and let the official Playwright runtime drive Chromium, Firefox or WebKit. The JS package exposes typed handles, structured browser cleanup, request interception and virtual time.

```moonbit
async test "reader" {
  @playwright.with_browser(async fn(browser) {
    browser.with_page(async fn(page) {
      page.set_content("<title>Ready</title>")
      assert_eq(page.title(), "Ready")
    })
  })
}
```

MoonBit waits for each async call automatically. See the [sequential example](examples/testing/reader_test.mbt) for an event captured before a click and consumed afterwards. After running the quick start, the local inventory in `docs/api.md` maps all 745 JS Documentation members to public methods and records native payload types. Optional assertions require `@playwright/test@1.66.0`.

This is a pre-release checkout of `openlepus/playwright`. The [quick start](examples/getting_started/README.md) runs directly from source. See [request mocking](examples/network_mocking/README.md), [virtual time](examples/virtual_clock/README.md), [screenshots](examples/screenshots/README.md) and [testing](examples/testing/README.md).

Read the [compatibility notes](docs/compatibility.md) before upgrading. See [Contributing](CONTRIBUTING.md) for the review and release process.
