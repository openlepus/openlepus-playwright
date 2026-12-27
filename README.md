# OpenLepus Playwright

[简体中文](README.zh-CN.md) · [API guide](README.mbt.md) · [Design](docs/design.md)

Write browser tests in MoonBit and let the official Playwright runtime drive Chromium, Firefox or WebKit. The JS package exposes typed handles, structured browser cleanup, request interception and virtual time.

```moonbit
async test "reader" {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<title>Ready</title>")
  assert_eq(page.title(), "Ready")
}
```

MoonBit waits for each async call automatically. A session starts headless Chromium with an isolated context and a ready page. Deferred cleanup waits for the context and browser to close on success, failure or cancellation. The [API guide](README.mbt.md) shows how to choose another engine, locale or viewport.

See the [sequential example](examples/testing/reader_test.mbt) for an event captured before a click and consumed afterwards. After running the quick start, the local inventory in `docs/api.md` maps all 745 JS Documentation members to public methods and records native payload types. Optional assertions require `@playwright/test@1.66.0`.

This is a pre-release checkout of `openlepus/playwright`. The [quick start](examples/getting_started/README.md) runs directly from source. See [request mocking](examples/network_mocking/README.md), [virtual time](examples/virtual_clock/README.md), [screenshots](examples/screenshots/README.md) and [testing](examples/testing/README.md).

Read the [compatibility notes](docs/compatibility.md) before upgrading. See [Contributing](CONTRIBUTING.md) for the review and release process.

Use [named probes](README.mbt.md#named-page-probes) to call compiled MoonBit functions in the page, wait for conditions and measure layout without assembling scripts from test data.
