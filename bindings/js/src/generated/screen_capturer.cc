// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_screen_capturer_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_screen_capturer_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_screen_capturer_has_permission(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_screen_capturer_has_permission(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_screen_capturer_request_permission(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_screen_capturer_request_permission(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_screen_capturer_open_permission_settings(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_screen_capturer_open_permission_settings(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_screen_capturer_is_source_selection_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_screen_capturer_is_source_selection_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_screen_capturer_is_direct_capture_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_capture_source_type_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_screen_capturer_is_direct_capture_supported(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_screen_capturer_select_source(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_capture_source_selection_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_screen_capturer_select_source(p0, +[](bool arg0, native_capture_source_t arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::BigInt(arg1)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_screen_capturer_capture(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_capture_source_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  native_screen_capture_options_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p1, arena));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_screen_capturer_capture(p0, p1, +[](bool arg0, native_image_t arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::BigInt(arg1)}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterScreenCapturer(napi_env env, napi_value exports) {
  Export(env, exports, "native_screen_capturer_is_supported", Js_native_screen_capturer_is_supported);
  Export(env, exports, "native_screen_capturer_has_permission", Js_native_screen_capturer_has_permission);
  Export(env, exports, "native_screen_capturer_request_permission", Js_native_screen_capturer_request_permission);
  Export(env, exports, "native_screen_capturer_open_permission_settings", Js_native_screen_capturer_open_permission_settings);
  Export(env, exports, "native_screen_capturer_is_source_selection_supported", Js_native_screen_capturer_is_source_selection_supported);
  Export(env, exports, "native_screen_capturer_is_direct_capture_supported", Js_native_screen_capturer_is_direct_capture_supported);
  Export(env, exports, "native_screen_capturer_select_source", Js_native_screen_capturer_select_source);
  Export(env, exports, "native_screen_capturer_capture", Js_native_screen_capturer_capture);
}

}  // namespace nativeapi_js
