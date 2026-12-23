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

///|
/// Register before clicking so a synchronous console event is retained.
async test "sequential browser actions" {
  let browser = @playwright.Engine::Chromium.driver().launch(headless=true)
  defer @async.protect_from_cancel(() => browser.close())
  let page = browser.new_page()
  page.set_content("<button onclick=\"console.log('saved')\">Save</button>")
  let saved = page.next_console(timeout=5000)
  defer saved.cancel()
  page.get_by_text("Save").click()
  assert_eq(saved.wait().text(), "saved")
}
