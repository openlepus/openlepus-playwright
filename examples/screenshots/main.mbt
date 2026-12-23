///|
async fn main {
  let session = @playwright.launch()
  defer session.close()
  let page = session.page()
  page.set_content("<h1>Preview</h1>")
  let image = page.screenshot(full_page=true)
  assert_eq(image[0], b'\x89')
  println(image.length())
}
