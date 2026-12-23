///|
async test "frames, keyboard, pointer, color scheme, and screenshot bytes" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  p.set_content(
    (
      #|<button style="position:absolute;top:0;left:0;width:100px;height:50px" onclick="document.title='mouse'">go</button>
      #|<input style="margin-top:60px"><iframe srcdoc="<p>inside</p>"></iframe>
    ),
  )
  assert_eq(p.frame_locator("iframe").locator("p").inner_text(), "inside")
  p.locator("input").focus()
  p.keyboard().insert_text("MoonBit")
  assert_eq(p.input_value("input"), "MoonBit")
  p.mouse().click(20.0, 20.0)
  assert_eq(p.title(), "mouse")
  p.emulate_media(color_scheme=Dark)
  assert_eq(
    p.evaluate("matchMedia('(prefers-color-scheme: dark)').matches"),
    true,
  )
  let png = p.screenshot()
  assert_eq(png[0], b'\x89')
  assert_eq(png[1], b'P')
}

///|
async test "touch, dialogs and console subscriptions" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), has_touch=true)
  defer session.close()
  let p = session.page()
  let log = []
  let errors = []
  let sub = p.on_console(msg => log.push(msg.text()))
  defer sub.dispose()
  let dialog = p.on_dialog(
    async fn(d) {
      log.push(d.message())
      d.accept()
    },
    on_error=e => errors.push(e),
  )
  defer dialog.dispose()
  p.set_content(
    "<button style='width:100px;height:50px' onclick=\"alert('confirm'); console.log('ok')\">go</button>",
  )
  p.touchscreen().tap(30.0, 30.0)
  let _ = p.evaluate("1")
  assert_eq(log, ["confirm", "ok"])
  assert_eq(errors, [])
}

///|
extern "js" fn temp_dir() -> String =
  #| () => require("node:fs").mkdtempSync(require("node:path").join(require("node:os").tmpdir(),"pw-files-"))

///|
extern "js" fn clean(dir : String) -> Unit =
  #| dir => require("node:fs").rmSync(dir,{recursive:true,force:true})

///|
extern "js" fn save(path : String, data : String) -> Unit =
  #| (path,data) => require("node:fs").writeFileSync(path,data)

///|
extern "js" fn read(path : String) -> String =
  #| path => require("node:fs").readFileSync(path,"utf8")

///|
async test "upload, download, trace and isolated storage" {
  let dir = temp_dir()
  defer clean(dir)
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  let trace = p.context().tracing()
  let _ = trace.start(screenshots=true, snapshots=true)
  let errors = []
  let h = p.route(
    "**/files",
    async fn(r) {
      r.fulfill(
        content_type="text/html",
        body=(
          #|<input type="file"><a download="test.txt" href="data:text/plain,example">Download</a>
        ),
      )
    },
    on_error=e => errors.push(e),
  )
  defer @async.protect_from_cancel(() => h.dispose())
  let _ = p.goto("http://127.0.0.1:31888/files")
  let _ = p.evaluate("localStorage.setItem('name','typed-value')")
  assert_true(p.context().storage_state().stringify().contains("typed-value"))
  save(dir + "/input.txt", "file content")
  p.locator("input").set_input_files(dir + "/input.txt")
  assert_eq(
    p.evaluate("document.querySelector('input').files[0].text()"),
    "file content",
  )
  let download = p.next_download(timeout=8000)
  defer download.cancel()
  p.locator("a").click()
  let file = download.wait()
  assert_eq(file.suggested_filename(), "test.txt")
  file.save_as(dir + "/out.txt")
  assert_eq(read(dir + "/out.txt"), "example")
  trace.stop(path=dir + "/trace.zip")
  assert_true(read(dir + "/trace.zip").has_prefix("PK"))
  assert_eq(errors, [])
}

///|
async test "ARIA names, typed buttons, initialization and selection" {
  browser_slots.acquire()
  defer browser_slots.release()
  let session = @playwright.launch(engine=test_engine(), locale="zh-CN")
  defer session.close()
  let p = session.page()
  let init = p.add_init_script("window.booted = true")
  defer @async.protect_from_cancel(() => init.dispose())
  let _ = p.goto("data:text/html,<title>init</title>")
  p.wait_for_function("window.booted === true", timeout=3000)
  p.set_content(
    (
      #|<button onclick="document.title='clicked'">Save</button>
      #|<input type="checkbox">
      #|<select><option>alpha</option><option>beta</option></select>
    ),
  )
  let button = p.get_by_role(Button, name="Save", exact=true)
  button.click(button=Left, click_count=1, delay=1, timeout=2000)
  assert_eq(p.title(), "clicked")
  p.check("input", timeout=3000)
  assert_true(p.is_checked("input"))
  p.uncheck("input")
  assert_false(p.locator("input").is_checked())
  assert_eq(p.select_option("select", "beta")[0], "beta")
  assert_eq(p.locator("select").select_option("alpha")[0], "alpha")
}
