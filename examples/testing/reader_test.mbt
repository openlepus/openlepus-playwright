///|
async test "query by label" {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<label>Name<input></label>")
  let field = page.get_by_label("Name")
  field.fill("Ada")
  assert_eq(field.input_value(), "Ada")
}

///|
/// Register before clicking so a synchronous console event is retained.
async test "sequential browser actions" {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<button onclick=\"console.log('saved')\">Save</button>")
  let saved = page.next_console(timeout=5000)
  defer saved.cancel()
  page.get_by_text("Save").click()
  assert_eq(saved.wait().text(), "saved")
}
