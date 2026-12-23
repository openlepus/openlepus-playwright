///|
/// CSS pixel dimensions for a session's first context.
pub(all) struct Viewport {
  width : Int32
  height : Int32
}

///|
/// Owns one browser, its initial isolated context and a ready page.
struct Session {
  owned_browser : Browser
  owned_context : BrowserContext
  initial_page : Page
  lock : @async.Mutex
  mut closed : Bool
}

///|
/// Launch a fresh browser. Register `defer session.close()` immediately.
pub async fn launch(
  engine~ : Engine = Chromium,
  headless~ : Bool = true,
  executable_path? : String,
  locale? : String,
  viewport? : Viewport,
  has_touch? : Bool,
) -> Session {
  let driver = engine.driver()
  let browser = driver.launch(headless~, executable_path?)
  start_session(browser, locale?, viewport?, has_touch?)
}

///|
/// Take ownership immediately. Promise waits without signals can finish after
/// cancellation, so check for cancellation before transferring ownership.
async fn start_session(
  browser : Browser,
  locale? : String,
  viewport? : Viewport,
  has_touch? : Bool,
) -> Session {
  let mut ready = false
  defer (if !ready { @async.protect_from_cancel(() => browser.close()) })
  @async.pause()
  let size = viewport.map(v => {
    BrowserNewContextOptionViewport::Record(
      BrowserNewContextOptionViewportRecord::new(width=v.width, height=v.height),
    )
  })
  let context = browser.new_context(locale?, viewport?=size, has_touch?)
  defer (if !ready { @async.protect_from_cancel(() => context.close()) })
  @async.pause()
  let page = context.new_page()
  @async.pause()
  ready = true
  {
    owned_browser: browser,
    owned_context: context,
    initial_page: page,
    lock: @async.Mutex(),
    closed: false,
  }
}

///|
/// Return the initial page without creating another one.
pub fn Session::page(self : Session) -> Page {
  self.initial_page
}

///|
/// Access the context shared by the initial page and its sibling pages.
pub fn Session::context(self : Session) -> BrowserContext {
  self.owned_context
}

///|
/// Access the browser when a test needs additional isolated contexts.
pub fn Session::browser(self : Session) -> Browser {
  self.owned_browser
}

///|
/// Flush the context before closing the browser, even on cancellation or
/// context failure. Concurrent callers wait for the same cleanup to finish.
pub async fn Session::close(self : Session) -> Unit nocancel {
  @async.protect_from_cancel(async fn() {
    self.lock.acquire()
    defer self.lock.release()
    guard !self.closed else { return }
    let result = Ok(self.owned_context.close()) catch { e => Err(e) }
    self.owned_browser.close()
    self.closed = true
    if result is Err(e) {
      raise e
    }
  })
}
