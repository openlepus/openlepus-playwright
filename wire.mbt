///|
/// A native JS value for a genuinely dynamic Playwright payload. Use JSON for
/// serializable data. Keep object identity for handles and callbacks.
#external
pub type JsValue

///|
#external
pub type JsFunction

///|
fn[T] pack(value : T) -> JsValue = "%identity"

///|
fn[T] unpack(value : JsValue) -> T = "%identity"

///|
pub extern "js" fn JsValue::from_string(value : String) -> JsValue =
  #| s => s

///|
pub extern "js" fn JsValue::from_bytes(value : Bytes) -> JsValue =
  #| b => Buffer.from(b)

///|
pub fn JsValue::from_bigint(value : BigInt) -> JsValue {
  native_bigint(value.to_string())
}

///|
extern "js" fn native_bigint(value : String) -> JsValue =
  #| value => BigInt(value)

///|
pub extern "js" fn JsValue::date(milliseconds : Int64) -> JsValue =
  #| value => new Date(Number(value))

///|
pub extern "js" fn JsFunction::from_callback(
  cb : (FixedArray[JsValue]) -> JsValue,
) -> JsFunction =
  #| cb => (...args) => cb(args)

///|
pub fn JsFunction::from_async(
  cb : async (FixedArray[JsValue]) -> JsValue,
) -> JsFunction {
  from_async_callback(args => @js_async.Promise::from_async(() => cb(args)))
}

///|
extern "js" fn from_async_callback(
  cb : (FixedArray[JsValue]) -> @js_async.Promise[JsValue],
) -> JsFunction =
  #| cb => (...args) => cb(args)

///|
pub extern "js" fn Regex::new(pattern : String, flags~ : String = "") -> Regex =
  #| (s,f) => new RegExp(s,f)

///|
pub fn JsValue::from_json(value : Json) -> JsValue {
  parse_payload(value.stringify())
}

///|
extern "js" fn parse_payload(s : String) -> JsValue =
  #| s => JSON.parse(s)

///|
extern "js" fn stringify_payload(v : JsValue) -> String =
  #| v => JSON.stringify(v) ?? "null"

///|
pub fn JsValue::json(self : JsValue) -> Json raise {
  @json.parse(stringify_payload(self))
}

///|
pub extern "js" fn JsValue::get(self : JsValue, key : String) -> JsValue =
  #| (o,k) => o[k]

///|
pub extern "js" fn JsValue::text(self : JsValue) -> String =
  #| x => String(x)

///|
pub extern "js" fn JsValue::is_nullish(self : JsValue) -> Bool =
  #| x => x == null

///|
extern "js" fn js_null() -> JsValue =
  #| () => null

///|
pub extern "js" fn JsValue::undefined() -> JsValue =
  #| () => undefined

///|
extern "js" fn js_long(x : Int64) -> JsValue =
  #| x => {const n=Number(x); if(!Number.isSafeInteger(n))throw RangeError("unsafe Playwright integer"); return n}

///|
extern "js" fn js_bytes(x : JsValue) -> Bytes =
  #| x => new Uint8Array(x)

///|
extern "js" fn js_string(x : JsValue) -> Bool =
  #| x => typeof x==="string"

///|
fn[T] decode_optional(v : JsValue, decode : (JsValue) -> T) -> T? {
  if v.is_nullish() {
    None
  } else {
    Some(decode(v))
  }
}

///|
fn[T] decode_list(v : JsValue, decode : (JsValue) -> T) -> FixedArray[T] {
  let raw : FixedArray[JsValue] = unpack(v)
  FixedArray::makei(raw.length(), i => decode(raw[i]))
}

///|
fn[T] encode_list(v : FixedArray[T], encode : (T) -> JsValue) -> JsValue {
  pack(FixedArray::makei(v.length(), i => encode(v[i])))
}

///|
extern "js" fn Options::set(self : Options, key : String, v : JsValue) -> Unit =
  #| (obj,key,v) => {obj[key]=v}

///|
#external
priv type Arguments

///|
extern "js" fn arguments_new() -> Arguments =
  #| () => []

///|
extern "js" fn Arguments::set(
  self : Arguments,
  index : Int32,
  v : JsValue,
) -> Unit =
  #| (a,i,v) => {a[i]=v}

///|
extern "js" fn load_driver() -> @js_async.Promise[Playwright] =
  #| () => import("playwright-core")

///|
pub async fn driver() -> Playwright {
  load_driver().wait()
}

///|
pub fn PlaywrightAssertions::snapshot(
  self : PlaywrightAssertions,
  data : Bytes,
) -> SnapshotAssertions {
  unpack(pack(self.expect_value(JsValue::from_bytes(data))))
}

///|
pub(all) enum SocketPayload {
  Text(String)
  Binary(Bytes)
}

///|
fn socket_payload(v : JsValue) -> SocketPayload {
  if js_string(v) {
    Text(unpack(v))
  } else {
    Binary(js_bytes(v))
  }
}

///|
extern "js" fn header_object() -> Options =
  #| () => Object.create(null)

///|
fn encode_headers(headers : Map[String, String]) -> JsValue {
  let obj = header_object()
  for key, value in headers {
    obj.set(key, pack(value))
  }
  pack(obj)
}

///|
extern "js" fn keys(v : JsValue) -> FixedArray[String] =
  #| v => Object.keys(v)

///|
fn decode_headers(v : JsValue) -> Map[String, String] {
  let m = Map([])
  for k in keys(v) {
    m[k] = unpack(v.get(k))
  }
  m
}

///|
extern "js" fn subscribe(
  page : JsValue,
  event : String,
  cb : (JsValue) -> Unit,
) -> Subscription =
  #| (page,event,cb) => { const fn = x => cb(x); page.on(event,fn); return {page,event,fn} }

///|
/// A single event captured starting at registration. Use defer to cancel if the
/// triggering action throws before wait runs.
struct PendingEvent[T] {
  promise : @js_async.Promise[JsValue]
  controller : @js_async.AbortController
  decode : (JsValue) -> T
}

///|
extern "js" fn arm(
  emitter : JsValue,
  event : String,
  timeout : Int32,
  signal : @js_async.AbortSignal,
) -> @js_async.Promise[JsValue] =
  #| (emitter,event,ms,signal) => {
  #|   const promise = new Promise((resolve,reject) => {
  #|     const cleanup = () => {
  #|       clearTimeout(timer)
  #|       emitter.off(event,receive)
  #|       signal.removeEventListener("abort",cancel)
  #|     }
  #|     const receive = value => { cleanup(); resolve(value) }
  #|     const cancel = () => { cleanup(); reject(Error("Cancelled "+event)) }
  #|     const timer = setTimeout(() => { cleanup(); reject(Error("Timeout waiting for "+event)) },ms)
  #|     signal.addEventListener("abort",cancel)
  #|     emitter.on(event,receive)
  #|   })
  #|   promise.catch(()=>{})
  #|   return promise
  #| }

///|
fn[T] pending(
  emitter : JsValue,
  event : String,
  timeout : Int32,
  decode : (JsValue) -> T,
) -> PendingEvent[T] {
  let controller = @js_async.AbortController::new()
  {
    promise: arm(emitter, event, timeout, controller.signal()),
    controller,
    decode,
  }
}

///|
pub fn[T] PendingEvent::cancel(self : PendingEvent[T]) -> Unit {
  self.controller.abort()
}

///|
pub async fn[T] PendingEvent::wait(self : PendingEvent[T]) -> T {
  (self.decode)(self.promise.wait(abort_controller=self.controller))
}

///|
#external
pub type Regex

///|
#external
pub type URLPattern

///|
pub extern "js" fn URLPattern::new(pattern : String) -> URLPattern =
  #| s => new URLPattern(s)

///|
extern "js" fn map_keys(v : JsValue) -> FixedArray[String] =
  #| m => Array.from(m.keys())

///|
extern "js" fn map_handle(v : JsValue, key : String) -> JSHandle =
  #| (m,k) => m.get(k)

///|
fn handle_map(v : JsValue) -> Map[String, JSHandle] {
  let values = Map([])
  for k in map_keys(v) {
    values[k] = map_handle(v, k)
  }
  values
}

///|
fn route_fn(f : async (Route, Request) -> Unit) -> JsValue {
  pack(fn(r : Route, req : Request) {
    @js_async.Promise::from_async(() => f(r, req))
  })
}

///|
fn websocket_fn(f : async (WebSocketRoute) -> Unit) -> JsValue {
  pack(fn(r : WebSocketRoute) { @js_async.Promise::from_async(() => f(r)) })
}

///|
fn locator_fn(f : async (Locator) -> Unit) -> JsValue {
  pack(fn(l : Locator) { @js_async.Promise::from_async(() => f(l)) })
}
