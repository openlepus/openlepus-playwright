# OpenLepus Playwright

[English](README.md) · [API 指南](README.mbt.md) · [设计](docs/design.md)

用 MoonBit 编写浏览器测试，通过官方 Playwright 运行时驱动 Chromium、Firefox 和 WebKit。JS 后端支持类型化的浏览器操作、自动资源清理、请求拦截和虚拟时钟。

```moonbit
async test "页面标题" {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<title>就绪</title>")
  assert_eq(page.title(), "就绪")
}
```

`launch()` 默认启动无头 Chromium，创建隔离的浏览器上下文并打开一个页面。紧接着写 `defer session.close()`，即使测试失败或被取消，也会等上下文和浏览器关闭。可以用 `session.context().new_page()` 打开同一上下文中的另一个页面，用 `session.browser()` 访问浏览器。[API 指南](README.mbt.md)中有切换浏览器、语言和视口大小的示例。

`openlepus/playwright` 尚未发布。请先按[快速开始](examples/getting_started/README.md)从源码运行，再参考[网络拦截](examples/network_mocking/README.md)、[虚拟时钟](examples/virtual_clock/README.md)、[截图](examples/screenshots/README.md)和[测试](examples/testing/README.md)。

在 `async fn` 或 `async test` 中，调用异步函数会自动等待结果。[顺序调用示例](examples/testing/reader_test.mbt)展示了如何在点击前登记事件，点击后读取结果。也可以用 `on_*` 持续订阅事件。

按快速开始生成的本地接口清单 `docs/api.md` 列出全部 745 条 JS 文档成员对应的公开方法，并标明使用 JS 原生值的场景。可选断言包依赖 `@playwright/test@1.66.0`。生成数量不代表实际浏览器测试覆盖率。

升级前请查看[兼容性说明](docs/compatibility.md)。开发、评审和发布流程见[贡献指南](CONTRIBUTING.md)。

通过[具名探针](README.mbt.md#named-page-probes)调用页面中编译好的 MoonBit 函数、等待条件并测量布局。参数单独传递，无需把测试数据拼接成脚本。
