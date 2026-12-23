# OpenLepus Playwright

[English](README.md) · [API 指南](README.mbt.md) · [接口覆盖](docs/api.md) · [设计](docs/design.md)

用 MoonBit 编写浏览器测试，通过官方 Playwright 运行时驱动 Chromium、Firefox 和 WebKit。JS 后端支持类型化的浏览器操作、自动资源清理、请求拦截和虚拟时钟。

```moonbit
async test "页面标题" {
  @playwright.with_browser(async fn(browser) {
    browser.with_page(async fn(page) {
      page.set_content("<title>就绪</title>")
      assert_eq(page.title(), "就绪")
    })
  })
}
```

`openlepus/playwright` 尚未发布。请先按[快速开始](examples/getting_started/README.md)从源码运行，再参考[网络拦截](examples/network_mocking/README.md)、[虚拟时钟](examples/virtual_clock/README.md)、[截图](examples/screenshots/README.md)和[测试](examples/testing/README.md)。

升级前请查看[兼容性说明](docs/compatibility.md)。开发、评审和发布流程见[贡献指南](CONTRIBUTING.md)。
