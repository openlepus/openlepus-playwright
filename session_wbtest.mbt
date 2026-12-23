///|
/// Reject at an exact ownership boundary without starting a real process.
extern "js" fn fixture(failure : String, record : (String) -> Unit) -> Browser =
  #| (failure,record) => {
  #|   const step = name => {
  #|     record(name)
  #|     if (failure === name) throw Error(name)
  #|   }
  #|   return {
  #|     async newContext() {
  #|       step("context")
  #|       return {
  #|         async newPage() { step("page"); return {} },
  #|         async close() { step("close context") }
  #|       }
  #|     },
  #|     async close() { step("close browser") }
  #|   }
  #| }

///|
async test "unwind every acquired resource after partial launch" {
  for phase in ["context", "page"] {
    let events = []
    let browser = fixture(phase, name => events.push(name))
    let failed = try {
      ignore(start_session(browser))
      false
    } catch {
      e => e.to_string().contains(phase)
    }
    assert_true(failed)
    if phase == "context" {
      assert_eq(events, ["context", "close browser"])
    } else {
      assert_eq(events, ["context", "page", "close context", "close browser"])
    }
  }
}

///|
async test "context shutdown failure still releases the browser" {
  let events = []
  let session = start_session(
    fixture("close context", name => events.push(name)),
  )
  let failed = try {
    session.close()
    false
  } catch {
    e => e.to_string().contains("close context")
  }
  assert_true(failed)
  session.close()
  assert_eq(events, ["context", "page", "close context", "close browser"])
}

///|
async test "concurrent closes wait for one cleanup" {
  let events = []
  let session = start_session(fixture("", name => events.push(name)))
  let _ = @async.all([
    async fn() { session.close() },
    async fn() { session.close() },
  ])
  assert_eq(events, ["context", "page", "close context", "close browser"])
}

///|
async test "cancellation before ownership transfer closes the new context" {
  let events = []
  let started = @async.Semaphore(1, initial_value=0)
  let browser = fixture("", name => {
    events.push(name)
    if name == "page" {
      started.release()
    }
  })
  async fn launch_page() -> Bool {
    ignore(start_session(browser))
    false
  }
  async fn cancel() -> Bool {
    started.acquire()
    true
  }
  assert_true(@async.any([cancel, launch_page]))
  assert_eq(events, ["context", "page", "close context", "close browser"])
}
