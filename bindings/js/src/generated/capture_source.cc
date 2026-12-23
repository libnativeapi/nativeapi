// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_capture_source_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_capture_source_free(self); });
  return Undefined(env);
}

napi_value Js_native_capture_source_from_display(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_display_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_capture_source_from_display(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_capture_source_from_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_capture_source_from_window(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_capture_source_get_type(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_capture_source_get_type(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_capture_source_get_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_capture_source_get_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

}  // namespace

void RegisterCaptureSource(napi_env env, napi_value exports) {
  Export(env, exports, "native_capture_source_free", Js_native_capture_source_free);
  Export(env, exports, "native_capture_source_from_display", Js_native_capture_source_from_display);
  Export(env, exports, "native_capture_source_from_window", Js_native_capture_source_from_window);
  Export(env, exports, "native_capture_source_get_type", Js_native_capture_source_get_type);
  Export(env, exports, "native_capture_source_get_name", Js_native_capture_source_get_name);
}

}  // namespace nativeapi_js
