///|
async fn main {
  @playwright.with_browser(async fn(browser) {
    browser.with_page(async fn(page) {
      let clock = page.clock()
      clock.install()
      clock.pause_at(4102444800000L)
      page.set_content(
        "<title>waiting</title><script>setTimeout(()=>document.title='ready',500)</script>",
      )
      clock.run_for(499L)
      assert_eq(page.title(), "waiting")
      clock.run_for(1L)
      assert_eq(page.title(), "ready")
    })
  })
}
