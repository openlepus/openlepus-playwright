///|
async fn main {
  @playwright.with_browser(async fn(browser) {
    browser.with_page(async fn(page) {
      page.set_content("<h1>Preview</h1>")
      let image = page.screenshot(full_page=true)
      assert_eq(image[0], b'\x89')
      println(image.length())
    })
  })
}
