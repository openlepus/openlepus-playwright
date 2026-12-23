///|
async fn main {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<title>Ready</title><button>Save</button>")
  page.get_by_text("Save").click()
  assert_eq(page.title(), "Ready")
  println(page.title())
}
