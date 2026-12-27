///|
/// CSS pixels measured together, before a subsequent layout can intervene.
#derive(FromJson)
pub(all) struct ViewportMetrics {
  inner_width : Int32
  document_width : Int32
  body_width : Int32?
  first_image_width : Int32?
  scroll_x : Double
  scroll_y : Double
}

///|
extern "js" fn viewport_reader() -> JsFunction =
  #| () => () => ({
  #|   inner_width: innerWidth, document_width: document.documentElement.scrollWidth,
  #|   body_width: document.body?.scrollWidth,
  #|   first_image_width: document.images[0]?.naturalWidth,
  #|   scroll_x: scrollX, scroll_y: scrollY
  #| })

///|
pub async fn Page::viewport_metrics(self : Page) -> ViewportMetrics {
  @json.from_json(self.evaluate_full(Function(viewport_reader())).json())
}

///|
extern "js" fn scroll_window() -> JsFunction =
  #| () => ([x,y]) => window.scrollTo(x,y)

///|
pub async fn Page::scroll_to(self : Page, x : Int32, y : Int32) -> Unit {
  ignore(
    self.evaluate_full(
      Function(scroll_window()),
      arg=JsValue::from_json([
        Json::number(x.to_double()),
        Json::number(y.to_double()),
      ]),
    ),
  )
}

///|
extern "js" fn navigation_reader() -> JsFunction =
  #| () => () => ({time_origin: performance.timeOrigin, now: performance.now(),
  #|   next_hop_protocol: performance.getEntriesByType("navigation")[0]?.nextHopProtocol})

///|
/// Browser clock readings are in milliseconds. The navigation entry can
/// be absent on a synthetic document.
#derive(FromJson)
pub(all) struct NavigationTiming {
  time_origin : Double
  now : Double
  next_hop_protocol : String?
}

///|
pub async fn Page::navigation_timing(self : Page) -> NavigationTiming {
  @json.from_json(self.evaluate_full(Function(navigation_reader())).json())
}
