///|
async fn main {
  @playwright.with_browser(async fn(browser) {
    browser.with_page(async fn(page) {
      page.set_content("<title>Ready</title><button>Save</button>")
      page.get_by_text("Save").click()
      assert_eq(page.title(), "Ready")
      println(page.title())
    })
  })
}
