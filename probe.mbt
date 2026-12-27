///|
/// Playwright serializes each function into the page. Keep it closed over
/// no driver state and pass names and arguments as data.
extern "js" fn invoke_probe() -> JsFunction =
  #| () => ([name, args]) => globalThis[name](...args)

///|
extern "js" fn read_property() -> JsFunction =
  #| () => name => globalThis[name]

///|
extern "js" fn invoke_element_probe() -> JsFunction =
  #| () => (element, [name, arg]) => globalThis[name](element, arg)

///|
extern "js" fn element_args(name : String, arg : JsValue) -> JsValue =
  #| (name,arg) => [name,arg]

///|
fn probe_args(name : String, args : Array[Json]) -> JsValue {
  JsValue::from_json([Json::string(name), Json::array(args)])
}

///|
/// Install a compiled browser script on future navigations. The caller owns
/// the registration until disposal or page close.
pub async fn Page::install_probe(self : Page, path : String) -> Disposable {
  self.add_init_script_full(
    Record(PageAddInitScriptArgScriptRecord::new(path~)),
  )
}

///|
/// Read one trusted global property, awaiting promise values.
pub async fn Page::read_global(self : Page, name : String) -> Json {
  self
  .evaluate_full(Function(read_property()), arg=JsValue::from_string(name))
  .json()
}

///|
/// Invoke a trusted global function with JSON arguments. The name is a
/// single property key. Promise results are awaited and undefined maps to null.
pub async fn Page::call_probe(
  self : Page,
  name : String,
  args~ : Array[Json] = [],
) -> Json {
  self
  .evaluate_full(Function(invoke_probe()), arg=probe_args(name, args))
  .json()
}

///|
/// Poll a side-effect-free page function until truthy. Pass polling for
/// interval sampling when animation frames are suspended.
pub async fn Page::wait_for_probe(
  self : Page,
  name : String,
  args~ : Array[Json] = [],
  polling? : PageWaitForFunctionOptionPolling,
  timeout? : Int32,
) -> Unit {
  let handle = self.wait_for_function_full(
    Function(invoke_probe()),
    arg=probe_args(name, args),
    polling?,
    timeout?,
  )
  @async.protect_from_cancel(() => handle.dispose())
}

///|
/// Pass the resolved element and an optional argument to a named page function.
pub async fn Locator::call_probe(
  self : Locator,
  name : String,
  arg~ : JsValue = JsValue::undefined(),
  timeout? : Int32,
) -> JsValue {
  self.evaluate_full(
    Function(invoke_element_probe()),
    arg=element_args(name, arg),
    timeout?,
  )
}

///|
/// Pass all matches in document order in a single browser turn.
pub async fn Locator::call_probe_all(
  self : Locator,
  name : String,
  arg~ : JsValue = JsValue::undefined(),
) -> JsValue {
  self.evaluate_all_full(
    Function(invoke_element_probe()),
    arg=element_args(name, arg),
  )
}

///|
extern "js" fn initialize_property() -> JsFunction =
  #| () => ([name,value]) => { Object.defineProperty(globalThis,name,{value,writable:true,configurable:true}) }

///|
/// Set one test-owned global on subsequent documents before page scripts run.
pub async fn Page::init_global(
  self : Page,
  name : String,
  value : Json,
) -> Disposable {
  self.add_init_script_full(
    Function(initialize_property()),
    arg=JsValue::from_json([Json::string(name), value]),
  )
}

///|
/// Inspect the original node even if a re-render replaced it. A locator
/// would resolve again and could hide the replacement.
pub async fn ElementHandle::call_probe(
  self : ElementHandle,
  name : String,
  arg~ : JsValue = JsValue::undefined(),
) -> JsValue {
  self.evaluate_full(
    Function(invoke_element_probe()),
    arg=element_args(name, arg),
  )
}
