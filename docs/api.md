# API inventory

JS Documentation rows count upstream overloads and inherited members. See the public interface for signatures. The _full variant accepts union arguments or sits alongside a convenience adapter. TS counts matching declarations before overload selection. Asymmetric matchers live on PlaywrightAssertions.

745 generated of 745 members, including 58 events. 100 rows use JsValue directly or inside a nested type for at least one documented variant. JsFunction represents native callables. These counts measure generation, not runtime tests or TypeScript overload parity.

| Class | Kind | Member | Generated MoonBit | TS | Native payload types |
|---|---|---|---|---|---|
| APIRequest | method | newContext | APIRequest::new_context, APIRequest::new_context_full | 1 |  |
| APIRequestContext | method | addCookies | APIRequestContext::add_cookies | 1 |  |
| APIRequestContext | method | clearCookies | APIRequestContext::clear_cookies, APIRequestContext::clear_cookies_full | 1 |  |
| APIRequestContext | method | cookies | APIRequestContext::cookies, APIRequestContext::cookies_full | 1 |  |
| APIRequestContext | method | delete | APIRequestContext::delete, APIRequestContext::delete_full | 1 | Object, FormData, Serializable, URLSearchParams |
| APIRequestContext | method | dispose | APIRequestContext::dispose | 1 |  |
| APIRequestContext | method | fetch | APIRequestContext::fetch, APIRequestContext::fetch_full | 1 | Object, FormData, Serializable, URLSearchParams |
| APIRequestContext | method | get | APIRequestContext::get, APIRequestContext::get_full | 1 | Object, FormData, Serializable, URLSearchParams |
| APIRequestContext | method | head | APIRequestContext::head, APIRequestContext::head_full | 1 | Object, FormData, Serializable, URLSearchParams |
| APIRequestContext | method | patch | APIRequestContext::patch, APIRequestContext::patch_full | 1 | Object, FormData, Serializable, URLSearchParams |
| APIRequestContext | method | post | APIRequestContext::post, APIRequestContext::post_full | 1 | Object, FormData, Serializable, URLSearchParams |
| APIRequestContext | method | put | APIRequestContext::put, APIRequestContext::put_full | 1 | Object, FormData, Serializable, URLSearchParams |
| APIRequestContext | method | storageState | APIRequestContext::storage_state | 1 |  |
| APIRequestContext | property | tracing | APIRequestContext::tracing | 1 |  |
| APIResponse | method | body | APIResponse::body | 1 |  |
| APIResponse | method | dispose | APIResponse::dispose | 1 |  |
| APIResponse | method | headers | APIResponse::headers | 1 |  |
| APIResponse | method | headersArray | APIResponse::headers_array | 1 |  |
| APIResponse | method | json | APIResponse::json | 1 | Serializable |
| APIResponse | method | ok | APIResponse::ok | 1 |  |
| APIResponse | method | securityDetails | APIResponse::security_details | 1 |  |
| APIResponse | method | serverAddr | APIResponse::server_addr | 1 |  |
| APIResponse | method | status | APIResponse::status | 1 |  |
| APIResponse | method | statusText | APIResponse::status_text | 1 |  |
| APIResponse | method | text | APIResponse::text | 1 |  |
| APIResponse | method | timing | APIResponse::timing | 1 |  |
| APIResponse | method | url | APIResponse::url | 1 |  |
| APIResponseAssertions | method | toBeOK | APIResponseAssertions::to_be_ok | 1 |  |
| APIResponseAssertions | property | not | APIResponseAssertions::not | 1 |  |
| Browser | event | context | Browser::on_context, Browser::next_context | 1 |  |
| Browser | event | disconnected | Browser::on_disconnected, Browser::next_disconnected | 1 |  |
| Browser | method | bind | Browser::bind | 1 | Object |
| Browser | method | browserType | Browser::browser_type | 1 |  |
| Browser | method | close | Browser::close | 1 |  |
| Browser | method | contexts | Browser::contexts | 1 |  |
| Browser | method | isConnected | Browser::is_connected | 1 |  |
| Browser | method | newBrowserCDPSession | Browser::new_browser_cdp_session | 1 |  |
| Browser | method | newContext | Browser::new_context, Browser::new_context_full | 1 |  |
| Browser | method | newPage | Browser::new_page, Browser::new_page_full | 1 |  |
| Browser | method | removeAllListeners | Browser::remove_all_listeners | 1 |  |
| Browser | method | startTracing | Browser::start_tracing | 1 |  |
| Browser | method | stopTracing | Browser::stop_tracing | 1 |  |
| Browser | method | unbind | Browser::unbind | 1 |  |
| Browser | method | version | Browser::version | 1 |  |
| BrowserContext | event | backgroundPage | BrowserContext::on_background_page, BrowserContext::next_background_page | 1 |  |
| BrowserContext | event | close | BrowserContext::on_close, BrowserContext::next_close | 1 |  |
| BrowserContext | event | console | BrowserContext::on_console, BrowserContext::next_console | 1 |  |
| BrowserContext | event | dialog | BrowserContext::on_dialog, BrowserContext::next_dialog | 1 |  |
| BrowserContext | event | dialogClosed | BrowserContext::on_dialog_closed, BrowserContext::next_dialog_closed | 1 |  |
| BrowserContext | event | download | BrowserContext::on_download, BrowserContext::next_download | 1 |  |
| BrowserContext | event | frameAttached | BrowserContext::on_frame_attached, BrowserContext::next_frame_attached | 1 |  |
| BrowserContext | event | frameDetached | BrowserContext::on_frame_detached, BrowserContext::next_frame_detached | 1 |  |
| BrowserContext | event | frameNavigated | BrowserContext::on_frame_navigated, BrowserContext::next_frame_navigated | 1 |  |
| BrowserContext | event | page | BrowserContext::on_page, BrowserContext::next_page | 1 |  |
| BrowserContext | event | pageClose | BrowserContext::on_page_close, BrowserContext::next_page_close | 1 |  |
| BrowserContext | event | pageLoad | BrowserContext::on_page_load, BrowserContext::next_page_load | 1 |  |
| BrowserContext | event | request | BrowserContext::on_request, BrowserContext::next_request | 1 |  |
| BrowserContext | event | requestFailed | BrowserContext::on_request_failed, BrowserContext::next_request_failed | 1 |  |
| BrowserContext | event | requestFinished | BrowserContext::on_request_finished, BrowserContext::next_request_finished | 1 |  |
| BrowserContext | event | response | BrowserContext::on_response, BrowserContext::next_response | 1 |  |
| BrowserContext | event | serviceWorker | BrowserContext::on_service_worker, BrowserContext::next_service_worker | 1 |  |
| BrowserContext | event | webError | BrowserContext::on_web_error, BrowserContext::next_web_error | 1 |  |
| BrowserContext | method | addCookies | BrowserContext::add_cookies | 1 |  |
| BrowserContext | method | addInitScript | BrowserContext::add_init_script, BrowserContext::add_init_script_full | 1 | Serializable |
| BrowserContext | method | backgroundPages | BrowserContext::background_pages | 1 |  |
| BrowserContext | method | browser | BrowserContext::browser | 1 |  |
| BrowserContext | method | clearCookies | BrowserContext::clear_cookies, BrowserContext::clear_cookies_full | 1 |  |
| BrowserContext | method | clearPermissions | BrowserContext::clear_permissions | 1 |  |
| BrowserContext | method | close | BrowserContext::close | 1 |  |
| BrowserContext | method | cookies | BrowserContext::cookies, BrowserContext::cookies_full | 1 |  |
| BrowserContext | method | exposeBinding | BrowserContext::expose_binding | 1 |  |
| BrowserContext | method | exposeFunction | BrowserContext::expose_function | 1 |  |
| BrowserContext | method | grantPermissions | BrowserContext::grant_permissions | 1 |  |
| BrowserContext | method | isClosed | BrowserContext::is_closed | 1 |  |
| BrowserContext | method | newCDPSession | BrowserContext::new_cdp_session | 1 |  |
| BrowserContext | method | newPage | BrowserContext::new_page | 1 |  |
| BrowserContext | method | pages | BrowserContext::pages | 1 |  |
| BrowserContext | method | removeAllListeners | BrowserContext::remove_all_listeners | 1 |  |
| BrowserContext | method | route | BrowserContext::route, BrowserContext::route_full | 1 |  |
| BrowserContext | method | routeFromHAR | BrowserContext::route_from_har, BrowserContext::route_from_har_full | 1 |  |
| BrowserContext | method | routeWebSocket | BrowserContext::route_web_socket, BrowserContext::route_web_socket_full | 1 |  |
| BrowserContext | method | serviceWorkers | BrowserContext::service_workers | 1 |  |
| BrowserContext | method | setDefaultNavigationTimeout | BrowserContext::set_default_navigation_timeout | 1 |  |
| BrowserContext | method | setDefaultTimeout | BrowserContext::set_default_timeout | 1 |  |
| BrowserContext | method | setExtraHTTPHeaders | BrowserContext::set_extra_http_headers | 1 |  |
| BrowserContext | method | setGeolocation | BrowserContext::set_geolocation | 1 |  |
| BrowserContext | method | setHTTPCredentials | BrowserContext::set_http_credentials | 1 |  |
| BrowserContext | method | setOffline | BrowserContext::set_offline | 1 |  |
| BrowserContext | method | setStorageState | BrowserContext::set_storage_state, BrowserContext::set_storage_state_full | 1 |  |
| BrowserContext | method | storageState | BrowserContext::storage_state_full | 1 |  |
| BrowserContext | method | unroute | BrowserContext::unroute, BrowserContext::unroute_full | 1 |  |
| BrowserContext | method | unrouteAll | BrowserContext::unroute_all | 1 |  |
| BrowserContext | method | waitForEvent | BrowserContext::wait_for_event | 18 | any |
| BrowserContext | property | clock | BrowserContext::clock | 1 |  |
| BrowserContext | property | credentials | BrowserContext::credentials | 1 |  |
| BrowserContext | property | debugger | BrowserContext::debugger | 1 |  |
| BrowserContext | property | request | BrowserContext::request | 1 |  |
| BrowserContext | property | tracing | BrowserContext::tracing | 1 |  |
| BrowserServer | event | close | BrowserServer::on_close, BrowserServer::next_close | 1 |  |
| BrowserServer | method | close | BrowserServer::close | 1 |  |
| BrowserServer | method | kill | BrowserServer::kill | 1 |  |
| BrowserServer | method | process | BrowserServer::process | 1 | ChildProcess |
| BrowserServer | method | wsEndpoint | BrowserServer::ws_endpoint | 1 |  |
| BrowserType | method | connect | BrowserType::connect | 2 | Object |
| BrowserType | method | connectOverCDP | BrowserType::connect_over_cdp | 3 |  |
| BrowserType | method | executablePath | BrowserType::executable_path | 1 |  |
| BrowserType | method | launch | BrowserType::launch, BrowserType::launch_full | 1 | Object |
| BrowserType | method | launchPersistentContext | BrowserType::launch_persistent_context, BrowserType::launch_persistent_context_full | 1 | Object |
| BrowserType | method | launchServer | BrowserType::launch_server, BrowserType::launch_server_full | 1 | Object |
| BrowserType | method | name | BrowserType::name | 1 |  |
| CDPSession | event | close | CDPSession::on_close, CDPSession::next_close | 1 |  |
| CDPSession | event | event | CDPSession::on_event, CDPSession::next_event | 1 | Object |
| CDPSession | method | detach | CDPSession::detach | 1 |  |
| CDPSession | method | send | CDPSession::send | 1 | Object |
| Clock | method | fastForward | Clock::fast_forward, Clock::fast_forward_full | 1 |  |
| Clock | method | install | Clock::install, Clock::install_full | 1 | Date |
| Clock | method | pauseAt | Clock::pause_at, Clock::pause_at_full | 1 | Date |
| Clock | method | resume | Clock::resume_clock | 1 |  |
| Clock | method | runFor | Clock::run_for, Clock::run_for_full | 1 |  |
| Clock | method | setFixedTime | Clock::set_fixed_time, Clock::set_fixed_time_full | 1 | Date |
| Clock | method | setSystemTime | Clock::set_system_time, Clock::set_system_time_full | 1 | Date |
| ConsoleMessage | method | args | ConsoleMessage::args | 1 |  |
| ConsoleMessage | method | location | ConsoleMessage::location | 1 |  |
| ConsoleMessage | method | page | ConsoleMessage::page | 1 |  |
| ConsoleMessage | method | text | ConsoleMessage::text | 1 |  |
| ConsoleMessage | method | timestamp | ConsoleMessage::timestamp | 1 |  |
| ConsoleMessage | method | type | ConsoleMessage::type_ | 1 |  |
| ConsoleMessage | method | worker | ConsoleMessage::worker | 1 |  |
| Coverage | method | startCSSCoverage | Coverage::start_css_coverage | 1 |  |
| Coverage | method | startJSCoverage | Coverage::start_js_coverage | 1 |  |
| Coverage | method | stopCSSCoverage | Coverage::stop_css_coverage | 1 |  |
| Coverage | method | stopJSCoverage | Coverage::stop_js_coverage | 1 |  |
| Credentials | method | create | Credentials::create | 1 |  |
| Credentials | method | delete | Credentials::delete | 1 |  |
| Credentials | method | get | Credentials::get | 1 |  |
| Credentials | method | install | Credentials::install | 1 |  |
| Debugger | event | pausedStateChanged | Debugger::on_paused_state_changed, Debugger::next_paused_state_changed | 1 |  |
| Debugger | method | next | Debugger::next | 1 |  |
| Debugger | method | pausedDetails | Debugger::paused_details | 1 |  |
| Debugger | method | requestPause | Debugger::request_pause | 1 |  |
| Debugger | method | resume | Debugger::resume_clock | 1 |  |
| Debugger | method | runTo | Debugger::run_to | 1 |  |
| Dialog | method | accept | Dialog::accept | 1 |  |
| Dialog | method | defaultValue | Dialog::default_value | 1 |  |
| Dialog | method | dismiss | Dialog::dismiss | 1 |  |
| Dialog | method | message | Dialog::message | 1 |  |
| Dialog | method | page | Dialog::page | 1 |  |
| Dialog | method | type | Dialog::type_ | 1 |  |
| Disposable | method | dispose | Disposable::dispose | 1 |  |
| Download | method | cancel | Download::cancel | 1 |  |
| Download | method | createReadStream | Download::create_read_stream | 1 | Readable |
| Download | method | delete | Download::delete | 1 |  |
| Download | method | failure | Download::failure | 1 |  |
| Download | method | page | Download::page | 1 |  |
| Download | method | path | Download::path | 1 |  |
| Download | method | saveAs | Download::save_as | 1 |  |
| Download | method | suggestedFilename | Download::suggested_filename | 1 |  |
| Download | method | url | Download::url | 1 |  |
| ElementHandle | method | $ | ElementHandle::query_selector | 2 |  |
| ElementHandle | method | $$ | ElementHandle::query_selector_all | 2 |  |
| ElementHandle | method | $$eval | ElementHandle::eval_on_selector_all, ElementHandle::eval_on_selector_all_full | 4 | EvaluationArgument, Serializable |
| ElementHandle | method | $eval | ElementHandle::eval_on_selector, ElementHandle::eval_on_selector_full | 4 | EvaluationArgument, Serializable |
| ElementHandle | method | boundingBox | ElementHandle::bounding_box | 1 |  |
| ElementHandle | method | check | ElementHandle::check | 1 |  |
| ElementHandle | method | click | ElementHandle::click | 1 |  |
| ElementHandle | method | contentFrame | ElementHandle::content_frame | 1 |  |
| ElementHandle | method | dblclick | ElementHandle::dblclick | 1 |  |
| ElementHandle | method | dispatchEvent | ElementHandle::dispatch_event | 1 | EvaluationArgument |
| ElementHandle | method | fill | ElementHandle::fill | 1 |  |
| ElementHandle | method | focus | ElementHandle::focus | 1 |  |
| ElementHandle | method | getAttribute | ElementHandle::get_attribute | 1 |  |
| ElementHandle | method | hover | ElementHandle::hover | 1 |  |
| ElementHandle | method | innerHTML | ElementHandle::inner_html | 1 |  |
| ElementHandle | method | innerText | ElementHandle::inner_text | 1 |  |
| ElementHandle | method | inputValue | ElementHandle::input_value | 1 |  |
| ElementHandle | method | isChecked | ElementHandle::is_checked | 1 |  |
| ElementHandle | method | isDisabled | ElementHandle::is_disabled | 1 |  |
| ElementHandle | method | isEditable | ElementHandle::is_editable | 1 |  |
| ElementHandle | method | isEnabled | ElementHandle::is_enabled | 1 |  |
| ElementHandle | method | isHidden | ElementHandle::is_hidden | 1 |  |
| ElementHandle | method | isVisible | ElementHandle::is_visible | 1 |  |
| ElementHandle | method | ownerFrame | ElementHandle::owner_frame | 1 |  |
| ElementHandle | method | press | ElementHandle::press | 1 |  |
| ElementHandle | method | screenshot | ElementHandle::screenshot | 1 |  |
| ElementHandle | method | scrollIntoViewIfNeeded | ElementHandle::scroll_into_view_if_needed | 1 |  |
| ElementHandle | method | selectOption | ElementHandle::select_option, ElementHandle::select_option_full | 1 |  |
| ElementHandle | method | selectText | ElementHandle::select_text | 1 |  |
| ElementHandle | method | setChecked | ElementHandle::set_checked | 1 |  |
| ElementHandle | method | setInputFiles | ElementHandle::set_input_files, ElementHandle::set_input_files_full | 1 |  |
| ElementHandle | method | tap | ElementHandle::tap | 1 |  |
| ElementHandle | method | textContent | ElementHandle::text_content | 1 |  |
| ElementHandle | method | type | ElementHandle::type_ | 1 |  |
| ElementHandle | method | uncheck | ElementHandle::uncheck | 1 |  |
| ElementHandle | method | waitForElementState | ElementHandle::wait_for_element_state | 1 |  |
| ElementHandle | method | waitForSelector | ElementHandle::wait_for_selector | 4 |  |
| ElementHandle | method | asElement | ElementHandle::as_element | 1 |  |
| ElementHandle | method | dispose | ElementHandle::dispose | 1 |  |
| ElementHandle | method | evaluate | ElementHandle::evaluate, ElementHandle::evaluate_full | 2 | EvaluationArgument, Serializable |
| ElementHandle | method | evaluateHandle | ElementHandle::evaluate_handle, ElementHandle::evaluate_handle_full | 2 | EvaluationArgument |
| ElementHandle | method | getProperties | ElementHandle::get_properties | 1 |  |
| ElementHandle | method | getProperty | ElementHandle::get_property | 1 |  |
| ElementHandle | method | jsonValue | ElementHandle::json_value | 1 | Serializable |
| FileChooser | method | element | FileChooser::element | 1 |  |
| FileChooser | method | isMultiple | FileChooser::is_multiple | 1 |  |
| FileChooser | method | page | FileChooser::page | 1 |  |
| FileChooser | method | setFiles | FileChooser::set_files, FileChooser::set_files_full | 1 |  |
| Frame | method | $ | Frame::query_selector | 2 |  |
| Frame | method | $$ | Frame::query_selector_all | 2 |  |
| Frame | method | $$eval | Frame::eval_on_selector_all, Frame::eval_on_selector_all_full | 4 | EvaluationArgument, Serializable |
| Frame | method | $eval | Frame::eval_on_selector, Frame::eval_on_selector_full | 4 | EvaluationArgument, Serializable |
| Frame | method | addScriptTag | Frame::add_script_tag | 1 |  |
| Frame | method | addStyleTag | Frame::add_style_tag | 1 |  |
| Frame | method | check | Frame::check | 1 |  |
| Frame | method | childFrames | Frame::child_frames | 1 |  |
| Frame | method | click | Frame::click | 1 |  |
| Frame | method | content | Frame::content | 1 |  |
| Frame | method | dblclick | Frame::dblclick | 1 |  |
| Frame | method | dispatchEvent | Frame::dispatch_event | 1 | EvaluationArgument |
| Frame | method | dragAndDrop | Frame::drag_and_drop | 1 |  |
| Frame | method | evaluate | Frame::evaluate, Frame::evaluate_full | 2 | EvaluationArgument, Serializable |
| Frame | method | evaluateHandle | Frame::evaluate_handle, Frame::evaluate_handle_full | 2 | EvaluationArgument |
| Frame | method | fill | Frame::fill | 1 |  |
| Frame | method | focus | Frame::focus | 1 |  |
| Frame | method | frameElement | Frame::frame_element | 1 |  |
| Frame | method | frameLocator | Frame::frame_locator | 1 |  |
| Frame | method | getAttribute | Frame::get_attribute | 1 |  |
| Frame | method | getByAltText | Frame::get_by_alt_text, Frame::get_by_alt_text_full | 1 |  |
| Frame | method | getByLabel | Frame::get_by_label, Frame::get_by_label_full | 1 |  |
| Frame | method | getByPlaceholder | Frame::get_by_placeholder, Frame::get_by_placeholder_full | 1 |  |
| Frame | method | getByRole | Frame::get_by_role, Frame::get_by_role_full | 1 |  |
| Frame | method | getByTestId | Frame::get_by_test_id, Frame::get_by_test_id_full | 1 |  |
| Frame | method | getByText | Frame::get_by_text, Frame::get_by_text_full | 1 |  |
| Frame | method | getByTitle | Frame::get_by_title, Frame::get_by_title_full | 1 |  |
| Frame | method | goto | Frame::goto | 1 |  |
| Frame | method | hover | Frame::hover | 1 |  |
| Frame | method | innerHTML | Frame::inner_html | 1 |  |
| Frame | method | innerText | Frame::inner_text | 1 |  |
| Frame | method | inputValue | Frame::input_value | 1 |  |
| Frame | method | isChecked | Frame::is_checked | 1 |  |
| Frame | method | isDetached | Frame::is_detached | 1 |  |
| Frame | method | isDisabled | Frame::is_disabled | 1 |  |
| Frame | method | isEditable | Frame::is_editable | 1 |  |
| Frame | method | isEnabled | Frame::is_enabled | 1 |  |
| Frame | method | isHidden | Frame::is_hidden | 1 |  |
| Frame | method | isVisible | Frame::is_visible | 1 |  |
| Frame | method | locator | Frame::locator, Frame::locator_full | 1 |  |
| Frame | method | name | Frame::name | 1 |  |
| Frame | method | page | Frame::page | 1 |  |
| Frame | method | parentFrame | Frame::parent_frame | 1 |  |
| Frame | method | press | Frame::press | 1 |  |
| Frame | method | selectOption | Frame::select_option, Frame::select_option_full | 1 |  |
| Frame | method | setChecked | Frame::set_checked | 1 |  |
| Frame | method | setContent | Frame::set_content | 1 |  |
| Frame | method | setInputFiles | Frame::set_input_files, Frame::set_input_files_full | 1 |  |
| Frame | method | tap | Frame::tap | 1 |  |
| Frame | method | textContent | Frame::text_content | 1 |  |
| Frame | method | title | Frame::title | 1 |  |
| Frame | method | type | Frame::type_ | 1 |  |
| Frame | method | uncheck | Frame::uncheck | 1 |  |
| Frame | method | url | Frame::url | 1 |  |
| Frame | method | waitForFunction | Frame::wait_for_function, Frame::wait_for_function_full | 2 | EvaluationArgument |
| Frame | method | waitForLoadState | Frame::wait_for_load_state | 1 |  |
| Frame | method | waitForNavigation | Frame::wait_for_navigation, Frame::wait_for_navigation_full | 1 |  |
| Frame | method | waitForSelector | Frame::wait_for_selector | 4 |  |
| Frame | method | waitForTimeout | Frame::wait_for_timeout | 1 |  |
| Frame | method | waitForURL | Frame::wait_for_url, Frame::wait_for_url_full | 1 |  |
| Frame | property | webmcp | Frame::webmcp | 1 |  |
| FrameLocator | method | first | FrameLocator::first | 1 |  |
| FrameLocator | method | frameLocator | FrameLocator::frame_locator | 1 |  |
| FrameLocator | method | getByAltText | FrameLocator::get_by_alt_text, FrameLocator::get_by_alt_text_full | 1 |  |
| FrameLocator | method | getByLabel | FrameLocator::get_by_label, FrameLocator::get_by_label_full | 1 |  |
| FrameLocator | method | getByPlaceholder | FrameLocator::get_by_placeholder, FrameLocator::get_by_placeholder_full | 1 |  |
| FrameLocator | method | getByRole | FrameLocator::get_by_role, FrameLocator::get_by_role_full | 1 |  |
| FrameLocator | method | getByTestId | FrameLocator::get_by_test_id, FrameLocator::get_by_test_id_full | 1 |  |
| FrameLocator | method | getByText | FrameLocator::get_by_text, FrameLocator::get_by_text_full | 1 |  |
| FrameLocator | method | getByTitle | FrameLocator::get_by_title, FrameLocator::get_by_title_full | 1 |  |
| FrameLocator | method | last | FrameLocator::last | 1 |  |
| FrameLocator | method | locator | FrameLocator::locator, FrameLocator::locator_full | 1 |  |
| FrameLocator | method | nth | FrameLocator::nth | 1 |  |
| FrameLocator | method | owner | FrameLocator::owner | 1 |  |
| GenericAssertions | method | any | PlaywrightAssertions::any | 1 | AsymmetricMatcher |
| GenericAssertions | method | anything | PlaywrightAssertions::anything | 1 | AsymmetricMatcher |
| GenericAssertions | method | arrayContaining | PlaywrightAssertions::array_containing | 1 | any, AsymmetricMatcher |
| GenericAssertions | method | arrayOf | PlaywrightAssertions::array_of | 1 | AsymmetricMatcher |
| GenericAssertions | method | closeTo | PlaywrightAssertions::close_to | 1 | AsymmetricMatcher |
| GenericAssertions | method | objectContaining | PlaywrightAssertions::object_containing | 1 | Object, AsymmetricMatcher |
| GenericAssertions | method | stringContaining | PlaywrightAssertions::string_containing | 1 | AsymmetricMatcher |
| GenericAssertions | method | stringMatching | PlaywrightAssertions::string_matching, PlaywrightAssertions::string_matching_full | 1 | AsymmetricMatcher |
| GenericAssertions | method | toBe | GenericAssertions::to_be | 1 | any |
| GenericAssertions | method | toBeCloseTo | GenericAssertions::to_be_close_to | 1 |  |
| GenericAssertions | method | toBeDefined | GenericAssertions::to_be_defined | 1 |  |
| GenericAssertions | method | toBeFalsy | GenericAssertions::to_be_falsy | 1 |  |
| GenericAssertions | method | toBeGreaterThan | GenericAssertions::to_be_greater_than | 1 | bigint |
| GenericAssertions | method | toBeGreaterThanOrEqual | GenericAssertions::to_be_greater_than_or_equal | 1 | bigint |
| GenericAssertions | method | toBeInstanceOf | GenericAssertions::to_be_instance_of | 1 |  |
| GenericAssertions | method | toBeLessThan | GenericAssertions::to_be_less_than | 1 | bigint |
| GenericAssertions | method | toBeLessThanOrEqual | GenericAssertions::to_be_less_than_or_equal | 1 | bigint |
| GenericAssertions | method | toBeNaN | GenericAssertions::to_be_na_n | 1 |  |
| GenericAssertions | method | toBeNull | GenericAssertions::to_be_null | 1 |  |
| GenericAssertions | method | toBeTruthy | GenericAssertions::to_be_truthy | 1 |  |
| GenericAssertions | method | toBeUndefined | GenericAssertions::to_be_undefined | 1 |  |
| GenericAssertions | method | toContain | GenericAssertions::to_contain | 2 |  |
| GenericAssertions | method | toContain | GenericAssertions::to_contain_2 | 2 | any |
| GenericAssertions | method | toContainEqual | GenericAssertions::to_contain_equal | 1 | any |
| GenericAssertions | method | toEqual | GenericAssertions::to_equal | 1 | any |
| GenericAssertions | method | toHaveLength | GenericAssertions::to_have_length | 1 |  |
| GenericAssertions | method | toHaveProperty | GenericAssertions::to_have_property | 1 | any |
| GenericAssertions | method | toMatch | GenericAssertions::to_match, GenericAssertions::to_match_full | 1 |  |
| GenericAssertions | method | toMatchObject | GenericAssertions::to_match_object | 1 | Object, Array |
| GenericAssertions | method | toStrictEqual | GenericAssertions::to_strict_equal | 1 | any |
| GenericAssertions | method | toThrow | GenericAssertions::to_throw | 1 | any |
| GenericAssertions | method | toThrowError | GenericAssertions::to_throw_error | 1 | any |
| GenericAssertions | property | not | GenericAssertions::not | 1 |  |
| GenericAssertions | property | rejects | GenericAssertions::rejects | 1 |  |
| GenericAssertions | property | resolves | GenericAssertions::resolves | 1 |  |
| JSHandle | method | asElement | JSHandle::as_element | 1 |  |
| JSHandle | method | dispose | JSHandle::dispose | 1 |  |
| JSHandle | method | evaluate | JSHandle::evaluate, JSHandle::evaluate_full | 2 | EvaluationArgument, Serializable |
| JSHandle | method | evaluateHandle | JSHandle::evaluate_handle, JSHandle::evaluate_handle_full | 2 | EvaluationArgument |
| JSHandle | method | getProperties | JSHandle::get_properties | 1 |  |
| JSHandle | method | getProperty | JSHandle::get_property | 1 |  |
| JSHandle | method | jsonValue | JSHandle::json_value | 1 | Serializable |
| Keyboard | method | down | Keyboard::down | 1 |  |
| Keyboard | method | insertText | Keyboard::insert_text | 1 |  |
| Keyboard | method | press | Keyboard::press | 1 |  |
| Keyboard | method | type | Keyboard::type_ | 1 |  |
| Keyboard | method | up | Keyboard::up | 1 |  |
| Locator | method | all | Locator::all | 1 |  |
| Locator | method | allInnerTexts | Locator::all_inner_texts | 1 |  |
| Locator | method | allTextContents | Locator::all_text_contents | 1 |  |
| Locator | method | and | Locator::and_ | 1 |  |
| Locator | method | ariaSnapshot | Locator::aria_snapshot | 1 |  |
| Locator | method | ariaSnapshotJSON | Locator::aria_snapshot_json | 1 | Serializable |
| Locator | method | blur | Locator::blur | 1 |  |
| Locator | method | boundingBox | Locator::bounding_box | 1 |  |
| Locator | method | check | Locator::check | 1 |  |
| Locator | method | clear | Locator::clear | 1 |  |
| Locator | method | click | Locator::click | 1 |  |
| Locator | method | contentFrame | Locator::content_frame | 1 |  |
| Locator | method | count | Locator::count | 1 |  |
| Locator | method | dblclick | Locator::dblclick | 1 |  |
| Locator | method | describe | Locator::describe | 1 |  |
| Locator | method | description | Locator::description | 1 |  |
| Locator | method | dispatchEvent | Locator::dispatch_event | 1 | EvaluationArgument |
| Locator | method | dragTo | Locator::drag_to | 1 |  |
| Locator | method | drop | Locator::drop | 1 |  |
| Locator | method | elementHandle | Locator::element_handle | 1 |  |
| Locator | method | elementHandles | Locator::element_handles | 1 |  |
| Locator | method | evaluate | Locator::evaluate, Locator::evaluate_full | 1 | EvaluationArgument, Serializable |
| Locator | method | evaluateAll | Locator::evaluate_all, Locator::evaluate_all_full | 1 | EvaluationArgument, Serializable |
| Locator | method | evaluateHandle | Locator::evaluate_handle, Locator::evaluate_handle_full | 1 | EvaluationArgument |
| Locator | method | fill | Locator::fill | 1 |  |
| Locator | method | filter | Locator::filter, Locator::filter_full | 1 |  |
| Locator | method | first | Locator::first | 1 |  |
| Locator | method | focus | Locator::focus | 1 |  |
| Locator | method | frameLocator | Locator::frame_locator | 1 |  |
| Locator | method | getAttribute | Locator::get_attribute_full | 1 |  |
| Locator | method | getByAltText | Locator::get_by_alt_text, Locator::get_by_alt_text_full | 1 |  |
| Locator | method | getByLabel | Locator::get_by_label, Locator::get_by_label_full | 1 |  |
| Locator | method | getByPlaceholder | Locator::get_by_placeholder, Locator::get_by_placeholder_full | 1 |  |
| Locator | method | getByRole | Locator::get_by_role, Locator::get_by_role_full | 1 |  |
| Locator | method | getByTestId | Locator::get_by_test_id, Locator::get_by_test_id_full | 1 |  |
| Locator | method | getByText | Locator::get_by_text, Locator::get_by_text_full | 1 |  |
| Locator | method | getByTitle | Locator::get_by_title, Locator::get_by_title_full | 1 |  |
| Locator | method | hideHighlight | Locator::hide_highlight | 1 |  |
| Locator | method | highlight | Locator::highlight, Locator::highlight_full | 1 | Object |
| Locator | method | hover | Locator::hover | 1 |  |
| Locator | method | innerHTML | Locator::inner_html | 1 |  |
| Locator | method | innerText | Locator::inner_text | 1 |  |
| Locator | method | inputValue | Locator::input_value | 1 |  |
| Locator | method | isChecked | Locator::is_checked | 1 |  |
| Locator | method | isDisabled | Locator::is_disabled | 1 |  |
| Locator | method | isEditable | Locator::is_editable | 1 |  |
| Locator | method | isEnabled | Locator::is_enabled | 1 |  |
| Locator | method | isHidden | Locator::is_hidden | 1 |  |
| Locator | method | isVisible | Locator::is_visible | 1 |  |
| Locator | method | last | Locator::last | 1 |  |
| Locator | method | locator | Locator::locator, Locator::locator_full | 1 |  |
| Locator | method | normalize | Locator::normalize | 1 |  |
| Locator | method | nth | Locator::nth | 1 |  |
| Locator | method | or | Locator::or_ | 1 |  |
| Locator | method | page | Locator::page | 1 |  |
| Locator | method | press | Locator::press | 1 |  |
| Locator | method | pressSequentially | Locator::press_sequentially | 1 |  |
| Locator | method | screenshot | Locator::screenshot | 1 |  |
| Locator | method | scrollIntoViewIfNeeded | Locator::scroll_into_view_if_needed | 1 |  |
| Locator | method | selectOption | Locator::select_option, Locator::select_option_full | 1 |  |
| Locator | method | selectText | Locator::select_text | 1 |  |
| Locator | method | setChecked | Locator::set_checked | 1 |  |
| Locator | method | setInputFiles | Locator::set_input_files, Locator::set_input_files_full | 1 |  |
| Locator | method | tap | Locator::tap | 1 |  |
| Locator | method | textContent | Locator::text_content_full | 1 |  |
| Locator | method | toString | Locator::to_string | 1 |  |
| Locator | method | type | Locator::type_ | 1 |  |
| Locator | method | uncheck | Locator::uncheck | 1 |  |
| Locator | method | visible | Locator::visible | 1 |  |
| Locator | method | waitFor | Locator::wait_for | 1 |  |
| Locator | method | waitForFunction | Locator::wait_for_function, Locator::wait_for_function_full | 1 | EvaluationArgument |
| Locator | method | within | Locator::within | 1 |  |
| LocatorAssertions | method | toBeAttached | LocatorAssertions::to_be_attached | 1 |  |
| LocatorAssertions | method | toBeChecked | LocatorAssertions::to_be_checked | 1 |  |
| LocatorAssertions | method | toBeDisabled | LocatorAssertions::to_be_disabled | 1 |  |
| LocatorAssertions | method | toBeEditable | LocatorAssertions::to_be_editable | 1 |  |
| LocatorAssertions | method | toBeEmpty | LocatorAssertions::to_be_empty | 1 |  |
| LocatorAssertions | method | toBeEnabled | LocatorAssertions::to_be_enabled | 1 |  |
| LocatorAssertions | method | toBeFocused | LocatorAssertions::to_be_focused | 1 |  |
| LocatorAssertions | method | toBeHidden | LocatorAssertions::to_be_hidden | 1 |  |
| LocatorAssertions | method | toBeInViewport | LocatorAssertions::to_be_in_viewport | 1 |  |
| LocatorAssertions | method | toBeVisible | LocatorAssertions::to_be_visible | 1 |  |
| LocatorAssertions | method | toContainClass | LocatorAssertions::to_contain_class, LocatorAssertions::to_contain_class_full | 1 |  |
| LocatorAssertions | method | toContainText | LocatorAssertions::to_contain_text, LocatorAssertions::to_contain_text_full | 1 |  |
| LocatorAssertions | method | toHaveAccessibleDescription | LocatorAssertions::to_have_accessible_description, LocatorAssertions::to_have_accessible_description_full | 1 |  |
| LocatorAssertions | method | toHaveAccessibleErrorMessage | LocatorAssertions::to_have_accessible_error_message, LocatorAssertions::to_have_accessible_error_message_full | 1 |  |
| LocatorAssertions | method | toHaveAccessibleName | LocatorAssertions::to_have_accessible_name, LocatorAssertions::to_have_accessible_name_full | 1 |  |
| LocatorAssertions | method | toHaveAttribute | LocatorAssertions::to_have_attribute, LocatorAssertions::to_have_attribute_full | 2 |  |
| LocatorAssertions | method | toHaveAttribute | LocatorAssertions::to_have_attribute_2 | 2 |  |
| LocatorAssertions | method | toHaveClass | LocatorAssertions::to_have_class, LocatorAssertions::to_have_class_full | 1 |  |
| LocatorAssertions | method | toHaveCount | LocatorAssertions::to_have_count | 1 |  |
| LocatorAssertions | method | toHaveCSS | LocatorAssertions::to_have_css, LocatorAssertions::to_have_css_full | 1 |  |
| LocatorAssertions | method | toHaveId | LocatorAssertions::to_have_id, LocatorAssertions::to_have_id_full | 1 |  |
| LocatorAssertions | method | toHaveJSProperty | LocatorAssertions::to_have_js_property | 1 | any |
| LocatorAssertions | method | toHaveRole | LocatorAssertions::to_have_role | 1 |  |
| LocatorAssertions | method | toHaveScreenshot | LocatorAssertions::to_have_screenshot, LocatorAssertions::to_have_screenshot_full | 2 |  |
| LocatorAssertions | method | toHaveScreenshot | LocatorAssertions::to_have_screenshot_2, LocatorAssertions::to_have_screenshot_2_full | 2 |  |
| LocatorAssertions | method | toHaveText | LocatorAssertions::to_have_text, LocatorAssertions::to_have_text_full | 1 |  |
| LocatorAssertions | method | toHaveValue | LocatorAssertions::to_have_value, LocatorAssertions::to_have_value_full | 1 |  |
| LocatorAssertions | method | toHaveValues | LocatorAssertions::to_have_values | 1 |  |
| LocatorAssertions | method | toMatchAriaSnapshot | LocatorAssertions::to_match_aria_snapshot | 2 |  |
| LocatorAssertions | method | toMatchAriaSnapshot | LocatorAssertions::to_match_aria_snapshot_2 | 2 |  |
| LocatorAssertions | property | not | LocatorAssertions::not | 1 |  |
| Logger | method | isEnabled | Logger::is_enabled | 1 |  |
| Logger | method | log | Logger::log, Logger::log_full | 1 | Object, Error |
| Mouse | method | click | Mouse::click | 1 |  |
| Mouse | method | dblclick | Mouse::dblclick | 1 |  |
| Mouse | method | down | Mouse::down | 1 |  |
| Mouse | method | move | Mouse::move_to | 1 |  |
| Mouse | method | up | Mouse::up | 1 |  |
| Mouse | method | wheel | Mouse::wheel | 1 |  |
| Page | event | close | Page::on_close, Page::next_close | 1 |  |
| Page | event | console | Page::on_console, Page::next_console | 1 |  |
| Page | event | crash | Page::on_crash, Page::next_crash | 1 |  |
| Page | event | dialog | Page::on_dialog_sync, Page::next_dialog | 1 |  |
| Page | event | dialogClosed | Page::on_dialog_closed, Page::next_dialog_closed | 1 |  |
| Page | event | DOMContentLoaded | Page::on_dom_content_loaded, Page::next_dom_content_loaded | 1 |  |
| Page | event | download | Page::on_download, Page::next_download | 1 |  |
| Page | event | fileChooser | Page::on_file_chooser, Page::next_file_chooser | 1 |  |
| Page | event | frameAttached | Page::on_frame_attached, Page::next_frame_attached | 1 |  |
| Page | event | frameDetached | Page::on_frame_detached, Page::next_frame_detached | 1 |  |
| Page | event | frameNavigated | Page::on_frame_navigated, Page::next_frame_navigated | 1 |  |
| Page | event | load | Page::on_load, Page::next_load | 1 |  |
| Page | event | pageError | Page::on_page_error, Page::next_page_error | 1 | Error |
| Page | event | popup | Page::on_popup, Page::next_popup | 1 |  |
| Page | event | request | Page::on_request, Page::next_request | 1 |  |
| Page | event | requestFailed | Page::on_request_failed, Page::next_request_failed | 1 |  |
| Page | event | requestFinished | Page::on_request_finished, Page::next_request_finished | 1 |  |
| Page | event | response | Page::on_response, Page::next_response | 1 |  |
| Page | event | webSocket | Page::on_web_socket, Page::next_web_socket | 1 |  |
| Page | event | worker | Page::on_worker, Page::next_worker | 1 |  |
| Page | method | $ | Page::query_selector | 2 |  |
| Page | method | $$ | Page::query_selector_all | 2 |  |
| Page | method | $$eval | Page::eval_on_selector_all, Page::eval_on_selector_all_full | 4 | EvaluationArgument, Serializable |
| Page | method | $eval | Page::eval_on_selector, Page::eval_on_selector_full | 4 | EvaluationArgument, Serializable |
| Page | method | addInitScript | Page::add_init_script, Page::add_init_script_full | 1 | Serializable |
| Page | method | addLocatorHandler | Page::add_locator_handler | 1 |  |
| Page | method | addScriptTag | Page::add_script_tag | 1 |  |
| Page | method | addStyleTag | Page::add_style_tag | 1 |  |
| Page | method | ariaSnapshot | Page::aria_snapshot | 1 |  |
| Page | method | ariaSnapshotJSON | Page::aria_snapshot_json | 1 | Serializable |
| Page | method | bringToFront | Page::bring_to_front | 1 |  |
| Page | method | cancelPickLocator | Page::cancel_pick_locator | 1 |  |
| Page | method | check | Page::check | 1 |  |
| Page | method | clearConsoleMessages | Page::clear_console_messages | 1 |  |
| Page | method | clearPageErrors | Page::clear_page_errors | 1 |  |
| Page | method | click | Page::click | 1 |  |
| Page | method | close | Page::close | 1 |  |
| Page | method | consoleMessages | Page::console_messages | 1 |  |
| Page | method | content | Page::content | 1 |  |
| Page | method | context | Page::context | 1 |  |
| Page | method | dblclick | Page::dblclick | 1 |  |
| Page | method | dispatchEvent | Page::dispatch_event | 1 | EvaluationArgument |
| Page | method | dragAndDrop | Page::drag_and_drop | 1 |  |
| Page | method | emulateMedia | Page::emulate_media_full | 1 |  |
| Page | method | evaluate | Page::evaluate_full | 2 | EvaluationArgument, Serializable |
| Page | method | evaluateHandle | Page::evaluate_handle, Page::evaluate_handle_full | 2 | EvaluationArgument |
| Page | method | exposeBinding | Page::expose_binding | 1 |  |
| Page | method | exposeFunction | Page::expose_function | 1 |  |
| Page | method | fill | Page::fill | 1 |  |
| Page | method | focus | Page::focus | 1 |  |
| Page | method | frame | Page::frame, Page::frame_full | 1 |  |
| Page | method | frameLocator | Page::frame_locator | 1 |  |
| Page | method | frames | Page::frames | 1 |  |
| Page | method | getAttribute | Page::get_attribute | 1 |  |
| Page | method | getByAltText | Page::get_by_alt_text, Page::get_by_alt_text_full | 1 |  |
| Page | method | getByLabel | Page::get_by_label, Page::get_by_label_full | 1 |  |
| Page | method | getByPlaceholder | Page::get_by_placeholder, Page::get_by_placeholder_full | 1 |  |
| Page | method | getByRef | Page::get_by_ref | 1 |  |
| Page | method | getByRole | Page::get_by_role, Page::get_by_role_full | 1 |  |
| Page | method | getByTestId | Page::get_by_test_id, Page::get_by_test_id_full | 1 |  |
| Page | method | getByText | Page::get_by_text, Page::get_by_text_full | 1 |  |
| Page | method | getByTitle | Page::get_by_title, Page::get_by_title_full | 1 |  |
| Page | method | goBack | Page::go_back | 1 |  |
| Page | method | goForward | Page::go_forward | 1 |  |
| Page | method | goto | Page::goto_full | 1 |  |
| Page | method | hideHighlight | Page::hide_highlight | 1 |  |
| Page | method | hover | Page::hover | 1 |  |
| Page | method | innerHTML | Page::inner_html | 1 |  |
| Page | method | innerText | Page::inner_text | 1 |  |
| Page | method | inputValue | Page::input_value | 1 |  |
| Page | method | isChecked | Page::is_checked | 1 |  |
| Page | method | isClosed | Page::is_closed | 1 |  |
| Page | method | isDisabled | Page::is_disabled | 1 |  |
| Page | method | isEditable | Page::is_editable | 1 |  |
| Page | method | isEnabled | Page::is_enabled | 1 |  |
| Page | method | isHidden | Page::is_hidden | 1 |  |
| Page | method | isVisible | Page::is_visible | 1 |  |
| Page | method | locator | Page::locator, Page::locator_full | 1 |  |
| Page | method | mainFrame | Page::main_frame | 1 |  |
| Page | method | opener | Page::opener | 1 |  |
| Page | method | pageErrors | Page::page_errors | 1 | Error |
| Page | method | pause | Page::pause | 1 |  |
| Page | method | pdf | Page::pdf, Page::pdf_full | 1 |  |
| Page | method | pickLocator | Page::pick_locator | 1 |  |
| Page | method | press | Page::press | 1 |  |
| Page | method | reload | Page::reload_full | 1 |  |
| Page | method | removeAllListeners | Page::remove_all_listeners | 1 |  |
| Page | method | removeLocatorHandler | Page::remove_locator_handler | 1 |  |
| Page | method | requestGC | Page::request_gc | 1 |  |
| Page | method | requests | Page::requests | 1 |  |
| Page | method | route | Page::route_full | 1 |  |
| Page | method | routeFromHAR | Page::route_from_har, Page::route_from_har_full | 1 |  |
| Page | method | routeWebSocket | Page::route_web_socket, Page::route_web_socket_full | 1 |  |
| Page | method | screenshot | Page::screenshot | 1 |  |
| Page | method | selectOption | Page::select_option, Page::select_option_full | 1 |  |
| Page | method | setChecked | Page::set_checked | 1 |  |
| Page | method | setContent | Page::set_content | 1 |  |
| Page | method | setDefaultNavigationTimeout | Page::set_default_navigation_timeout | 1 |  |
| Page | method | setDefaultTimeout | Page::set_default_timeout | 1 |  |
| Page | method | setExtraHTTPHeaders | Page::set_extra_http_headers | 1 |  |
| Page | method | setInputFiles | Page::set_input_files, Page::set_input_files_full | 1 |  |
| Page | method | setViewportSize | Page::set_viewport_size_full | 1 |  |
| Page | method | tap | Page::tap | 1 |  |
| Page | method | textContent | Page::text_content | 1 |  |
| Page | method | title | Page::title | 1 |  |
| Page | method | type | Page::type_ | 1 |  |
| Page | method | uncheck | Page::uncheck | 1 |  |
| Page | method | unroute | Page::unroute, Page::unroute_full | 1 |  |
| Page | method | unrouteAll | Page::unroute_all | 1 |  |
| Page | method | url | Page::url | 1 |  |
| Page | method | video | Page::video | 1 |  |
| Page | method | viewportSize | Page::viewport_size | 1 |  |
| Page | method | waitForEvent | Page::wait_for_event | 20 | any |
| Page | method | waitForFunction | Page::wait_for_function_full | 2 | EvaluationArgument |
| Page | method | waitForLoadState | Page::wait_for_load_state | 1 |  |
| Page | method | waitForNavigation | Page::wait_for_navigation, Page::wait_for_navigation_full | 1 |  |
| Page | method | waitForRequest | Page::wait_for_request, Page::wait_for_request_full | 1 |  |
| Page | method | waitForResponse | Page::wait_for_response, Page::wait_for_response_full | 1 |  |
| Page | method | waitForSelector | Page::wait_for_selector | 4 |  |
| Page | method | waitForTimeout | Page::wait_for_timeout | 1 |  |
| Page | method | waitForURL | Page::wait_for_url, Page::wait_for_url_full | 1 |  |
| Page | method | workers | Page::workers | 1 |  |
| Page | property | clock | Page::clock | 1 |  |
| Page | property | coverage | Page::coverage | 1 |  |
| Page | property | keyboard | Page::keyboard | 1 |  |
| Page | property | localStorage | Page::local_storage | 1 |  |
| Page | property | mouse | Page::mouse | 1 |  |
| Page | property | request | Page::request | 1 |  |
| Page | property | screencast | Page::screencast | 1 |  |
| Page | property | sessionStorage | Page::session_storage | 1 |  |
| Page | property | touchscreen | Page::touchscreen | 1 |  |
| Page | property | webmcp | Page::webmcp | 1 |  |
| PageAssertions | method | toHaveScreenshot | PageAssertions::to_have_screenshot, PageAssertions::to_have_screenshot_full | 2 |  |
| PageAssertions | method | toHaveScreenshot | PageAssertions::to_have_screenshot_2, PageAssertions::to_have_screenshot_2_full | 2 |  |
| PageAssertions | method | toHaveTitle | PageAssertions::to_have_title, PageAssertions::to_have_title_full | 1 |  |
| PageAssertions | method | toHaveURL | PageAssertions::to_have_url, PageAssertions::to_have_url_full | 1 |  |
| PageAssertions | method | toMatchAriaSnapshot | PageAssertions::to_match_aria_snapshot | 2 |  |
| PageAssertions | method | toMatchAriaSnapshot | PageAssertions::to_match_aria_snapshot_2 | 2 |  |
| PageAssertions | property | not | PageAssertions::not | 1 |  |
| Playwright | property | chromium | Playwright::chromium | 1 |  |
| Playwright | property | devices | Playwright::devices | 1 | Object |
| Playwright | property | errors | Playwright::errors | 1 |  |
| Playwright | property | firefox | Playwright::firefox | 1 |  |
| Playwright | property | request | Playwright::request | 1 |  |
| Playwright | property | selectors | Playwright::selectors | 1 |  |
| Playwright | property | webkit | Playwright::webkit | 1 |  |
| PlaywrightAssertions | method | expect | PlaywrightAssertions::expect_response | 1 |  |
| PlaywrightAssertions | method | expect | PlaywrightAssertions::expect_value | 1 | any |
| PlaywrightAssertions | method | expect | PlaywrightAssertions::expect_locator | 1 |  |
| PlaywrightAssertions | method | expect | PlaywrightAssertions::expect_page | 1 |  |
| Request | method | allHeaders | Request::all_headers | 1 |  |
| Request | method | existingResponse | Request::existing_response | 1 |  |
| Request | method | failure | Request::failure | 1 |  |
| Request | method | frame | Request::frame | 1 |  |
| Request | method | headers | Request::headers | 1 |  |
| Request | method | headersArray | Request::headers_array | 1 |  |
| Request | method | headerValue | Request::header_value | 1 |  |
| Request | method | isNavigationRequest | Request::is_navigation_request | 1 |  |
| Request | method | method | Request::http_method | 1 |  |
| Request | method | postData | Request::post_data | 1 |  |
| Request | method | postDataBuffer | Request::post_data_buffer | 1 |  |
| Request | method | postDataJSON | Request::post_data_json | 1 | Serializable |
| Request | method | redirectedFrom | Request::redirected_from | 1 |  |
| Request | method | redirectedTo | Request::redirected_to | 1 |  |
| Request | method | resourceType | Request::resource_type | 1 |  |
| Request | method | response | Request::response | 1 |  |
| Request | method | serviceWorker | Request::service_worker | 1 |  |
| Request | method | sizes | Request::sizes | 1 |  |
| Request | method | timing | Request::timing | 1 |  |
| Request | method | url | Request::url | 1 |  |
| Response | method | allHeaders | Response::all_headers | 1 |  |
| Response | method | body | Response::body | 1 |  |
| Response | method | finished | Response::finished | 1 | Error |
| Response | method | frame | Response::frame | 1 |  |
| Response | method | fromServiceWorker | Response::from_service_worker | 1 |  |
| Response | method | headers | Response::headers | 1 |  |
| Response | method | headersArray | Response::headers_array | 1 |  |
| Response | method | headerValue | Response::header_value | 1 |  |
| Response | method | headerValues | Response::header_values | 1 |  |
| Response | method | httpVersion | Response::http_version | 1 |  |
| Response | method | json | Response::json | 1 | Serializable |
| Response | method | ok | Response::ok | 1 |  |
| Response | method | request | Response::request | 1 |  |
| Response | method | securityDetails | Response::security_details | 1 |  |
| Response | method | serverAddr | Response::server_addr | 1 |  |
| Response | method | status | Response::status | 1 |  |
| Response | method | statusText | Response::status_text | 1 |  |
| Response | method | text | Response::text | 1 |  |
| Response | method | url | Response::url | 1 |  |
| Route | method | abort | Route::abort | 1 |  |
| Route | method | continue | Route::continue_, Route::continue__full | 1 | Serializable |
| Route | method | fallback | Route::fallback, Route::fallback_full | 1 | Serializable |
| Route | method | fetch | Route::fetch, Route::fetch_full | 1 | Serializable |
| Route | method | fulfill | Route::fulfill_full | 1 | Serializable |
| Route | method | request | Route::request | 1 |  |
| Screencast | method | hideActions | Screencast::hide_actions | 1 |  |
| Screencast | method | hideOverlays | Screencast::hide_overlays | 1 |  |
| Screencast | method | showActions | Screencast::show_actions | 1 |  |
| Screencast | method | showChapter | Screencast::show_chapter | 1 |  |
| Screencast | method | showOverlay | Screencast::show_overlay | 1 |  |
| Screencast | method | showOverlays | Screencast::show_overlays | 1 |  |
| Screencast | method | start | Screencast::start | 1 |  |
| Screencast | method | stop | Screencast::stop | 1 |  |
| Selectors | method | register | Selectors::register, Selectors::register_full | 1 |  |
| Selectors | method | setTestIdAttribute | Selectors::set_test_id_attribute | 1 |  |
| SnapshotAssertions | method | toMatchSnapshot | SnapshotAssertions::to_match_snapshot, SnapshotAssertions::to_match_snapshot_full | 2 |  |
| SnapshotAssertions | method | toMatchSnapshot | SnapshotAssertions::to_match_snapshot_2, SnapshotAssertions::to_match_snapshot_2_full | 2 |  |
| Touchscreen | method | tap | Touchscreen::tap | 1 |  |
| Tracing | method | group | Tracing::group | 1 |  |
| Tracing | method | groupEnd | Tracing::group_end | 1 |  |
| Tracing | method | start | Tracing::start, Tracing::start_full | 1 |  |
| Tracing | method | startChunk | Tracing::start_chunk | 1 |  |
| Tracing | method | startHar | Tracing::start_har, Tracing::start_har_full | 1 |  |
| Tracing | method | stop | Tracing::stop | 1 |  |
| Tracing | method | stopChunk | Tracing::stop_chunk | 1 |  |
| Tracing | method | stopHar | Tracing::stop_har | 1 |  |
| Video | method | delete | Video::delete | 1 |  |
| Video | method | path | Video::path | 1 |  |
| Video | method | saveAs | Video::save_as | 1 |  |
| WebError | method | error | WebError::error_ | 1 | Error |
| WebError | method | location | WebError::location | 1 |  |
| WebError | method | page | WebError::page | 1 |  |
| WebMCP | method | callTool | WebMCP::call_tool | 1 | Serializable |
| WebMCP | method | tools | WebMCP::tools | 1 | Serializable |
| WebSocket | event | close | WebSocket::on_close, WebSocket::next_close | 1 |  |
| WebSocket | event | frameReceived | WebSocket::on_frame_received, WebSocket::next_frame_received | 1 |  |
| WebSocket | event | frameSent | WebSocket::on_frame_sent, WebSocket::next_frame_sent | 1 |  |
| WebSocket | event | socketError | WebSocket::on_socket_error, WebSocket::next_socket_error | 1 |  |
| WebSocket | method | isClosed | WebSocket::is_closed | 1 |  |
| WebSocket | method | url | WebSocket::url | 1 |  |
| WebSocket | method | waitForEvent | WebSocket::wait_for_event | 4 | any |
| WebSocketRoute | method | close | WebSocketRoute::close | 1 |  |
| WebSocketRoute | method | connectToServer | WebSocketRoute::connect_to_server | 1 |  |
| WebSocketRoute | method | onClose | WebSocketRoute::on_close | 1 |  |
| WebSocketRoute | method | onMessage | WebSocketRoute::on_message | 1 |  |
| WebSocketRoute | method | protocols | WebSocketRoute::protocols | 1 |  |
| WebSocketRoute | method | send | WebSocketRoute::send, WebSocketRoute::send_full | 1 |  |
| WebSocketRoute | method | url | WebSocketRoute::url | 1 |  |
| WebStorage | method | clear | WebStorage::clear | 1 |  |
| WebStorage | method | getItem | WebStorage::get_item | 1 |  |
| WebStorage | method | items | WebStorage::items | 1 |  |
| WebStorage | method | removeItem | WebStorage::remove_item | 1 |  |
| WebStorage | method | setItem | WebStorage::set_item | 1 |  |
| Worker | event | close | Worker::on_close, Worker::next_close | 1 |  |
| Worker | event | console | Worker::on_console, Worker::next_console | 1 |  |
| Worker | method | evaluate | Worker::evaluate, Worker::evaluate_full | 2 | EvaluationArgument, Serializable |
| Worker | method | evaluateHandle | Worker::evaluate_handle, Worker::evaluate_handle_full | 2 | EvaluationArgument |
| Worker | method | url | Worker::url | 1 |  |
| Worker | method | waitForEvent | Worker::wait_for_event | 2 | any |
| Electron | method | launch | Electron::launch | 1 |  |
| ElectronApplication | event | close | ElectronApplication::on_close, ElectronApplication::next_close | 1 |  |
| ElectronApplication | event | console | ElectronApplication::on_console, ElectronApplication::next_console | 1 |  |
| ElectronApplication | event | window | ElectronApplication::on_window, ElectronApplication::next_window | 1 |  |
| ElectronApplication | method | browserWindow | ElectronApplication::browser_window | 1 |  |
| ElectronApplication | method | close | ElectronApplication::close | 1 |  |
| ElectronApplication | method | context | ElectronApplication::context | 1 |  |
| ElectronApplication | method | evaluate | ElectronApplication::evaluate | 2 | EvaluationArgument, Serializable |
| ElectronApplication | method | evaluateHandle | ElectronApplication::evaluate_handle | 2 | EvaluationArgument |
| ElectronApplication | method | firstWindow | ElectronApplication::first_window | 1 |  |
| ElectronApplication | method | process | ElectronApplication::process | 1 | ChildProcess |
| ElectronApplication | method | waitForEvent | ElectronApplication::wait_for_event | 3 | any |
| ElectronApplication | method | windows | ElectronApplication::windows | 1 |  |
| Android | method | connect | Android::connect | 1 |  |
| Android | method | devices | Android::devices | 1 |  |
| Android | method | launchServer | Android::launch_server | 1 |  |
| Android | method | setDefaultTimeout | Android::set_default_timeout | 1 |  |
| AndroidDevice | event | close | AndroidDevice::on_close, AndroidDevice::next_close | 1 |  |
| AndroidDevice | event | webView | AndroidDevice::on_web_view, AndroidDevice::next_web_view | 1 |  |
| AndroidDevice | method | close | AndroidDevice::close | 1 |  |
| AndroidDevice | method | drag | AndroidDevice::drag | 1 |  |
| AndroidDevice | method | fill | AndroidDevice::fill | 1 |  |
| AndroidDevice | method | fling | AndroidDevice::fling | 1 |  |
| AndroidDevice | method | info | AndroidDevice::info | 1 |  |
| AndroidDevice | method | installApk | AndroidDevice::install_apk, AndroidDevice::install_apk_full | 1 |  |
| AndroidDevice | method | launchBrowser | AndroidDevice::launch_browser | 1 |  |
| AndroidDevice | method | longTap | AndroidDevice::long_tap | 1 |  |
| AndroidDevice | method | model | AndroidDevice::model | 1 |  |
| AndroidDevice | method | open | AndroidDevice::open | 1 |  |
| AndroidDevice | method | pinchClose | AndroidDevice::pinch_close | 1 |  |
| AndroidDevice | method | pinchOpen | AndroidDevice::pinch_open | 1 |  |
| AndroidDevice | method | press | AndroidDevice::press | 1 |  |
| AndroidDevice | method | push | AndroidDevice::push, AndroidDevice::push_full | 1 |  |
| AndroidDevice | method | screenshot | AndroidDevice::screenshot | 1 |  |
| AndroidDevice | method | scroll | AndroidDevice::scroll | 1 |  |
| AndroidDevice | method | serial | AndroidDevice::serial | 1 |  |
| AndroidDevice | method | setDefaultTimeout | AndroidDevice::set_default_timeout | 1 |  |
| AndroidDevice | method | shell | AndroidDevice::shell | 1 |  |
| AndroidDevice | method | swipe | AndroidDevice::swipe | 1 |  |
| AndroidDevice | method | tap | AndroidDevice::tap | 1 |  |
| AndroidDevice | method | wait | AndroidDevice::wait | 1 |  |
| AndroidDevice | method | waitForEvent | AndroidDevice::wait_for_event | 2 | any |
| AndroidDevice | method | webView | AndroidDevice::web_view | 1 |  |
| AndroidDevice | method | webViews | AndroidDevice::web_views | 1 |  |
| AndroidDevice | property | input | AndroidDevice::input | 1 |  |
| AndroidInput | method | drag | AndroidInput::drag | 1 |  |
| AndroidInput | method | press | AndroidInput::press | 1 |  |
| AndroidInput | method | swipe | AndroidInput::swipe | 1 |  |
| AndroidInput | method | tap | AndroidInput::tap | 1 |  |
| AndroidInput | method | type | AndroidInput::type_ | 1 |  |
| AndroidSocket | event | close | AndroidSocket::on_close, AndroidSocket::next_close | 1 |  |
| AndroidSocket | event | data | AndroidSocket::on_data, AndroidSocket::next_data | 1 |  |
| AndroidSocket | method | close | AndroidSocket::close | 1 |  |
| AndroidSocket | method | write | AndroidSocket::write | 1 |  |
| AndroidWebView | event | close | AndroidWebView::on_close, AndroidWebView::next_close | 1 |  |
| AndroidWebView | method | page | AndroidWebView::page | 1 |  |
| AndroidWebView | method | pid | AndroidWebView::pid | 1 |  |
| AndroidWebView | method | pkg | AndroidWebView::pkg | 1 |  |
