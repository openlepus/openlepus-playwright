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
