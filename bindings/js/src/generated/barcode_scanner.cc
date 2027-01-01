// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_barcode_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_barcode_free(self); });
  return Undefined(env);
}

napi_value Js_native_barcode_get_format(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_barcode_get_format(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_barcode_get_text(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_barcode_get_text(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_barcode_get_raw_bytes_base64(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_barcode_get_raw_bytes_base64(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_barcode_get_bounds(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_barcode_get_bounds(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_barcode_scan_session_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_barcode_scan_session_free(self); });
  return Undefined(env);
}

napi_value Js_native_barcode_scan_session_get_status(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_barcode_scan_session_get_status(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_barcode_scan_session_get_error_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_barcode_scan_session_get_error_message(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_barcode_scan_session_get_barcodes(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_barcode_scan_session_get_barcodes(self); });
  Value value = Value::Array();
  if (result.barcodes) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.barcodes[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_barcode_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_barcode_scanner_is_system_scanner_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_barcode_scanner_is_system_scanner_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_barcode_scanner_is_image_detection_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_barcode_scanner_is_image_detection_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_barcode_scanner_scan_with_system_ui(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_barcode_scan_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_barcode_scanner_scan_with_system_ui(p0, +[](native_barcode_scan_session_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::BigInt(arg0)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_barcode_scanner_detect_in_image(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_image_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  unsigned int p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_barcode_scanner_detect_in_image(p0, p1, +[](native_barcode_scan_session_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::BigInt(arg0)}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_barcode_scanner_generate_barcode(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  native_barcode_format_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  native_size_t p2 = {}; NATIVEAPI_CHECK(FromJs(env, args[2], &p2, arena));
  auto result = OnMainThread([&] { return native_barcode_scanner_generate_barcode(p0, p1, p2); });
  return Value::BigInt(result).ToJs(env);
}

}  // namespace

void RegisterBarcodeScanner(napi_env env, napi_value exports) {
  Export(env, exports, "native_barcode_free", Js_native_barcode_free);
  Export(env, exports, "native_barcode_get_format", Js_native_barcode_get_format);
  Export(env, exports, "native_barcode_get_text", Js_native_barcode_get_text);
  Export(env, exports, "native_barcode_get_raw_bytes_base64", Js_native_barcode_get_raw_bytes_base64);
  Export(env, exports, "native_barcode_get_bounds", Js_native_barcode_get_bounds);
  Export(env, exports, "native_barcode_scan_session_free", Js_native_barcode_scan_session_free);
  Export(env, exports, "native_barcode_scan_session_get_status", Js_native_barcode_scan_session_get_status);
  Export(env, exports, "native_barcode_scan_session_get_error_message", Js_native_barcode_scan_session_get_error_message);
  Export(env, exports, "native_barcode_scan_session_get_barcodes", Js_native_barcode_scan_session_get_barcodes);
  Export(env, exports, "native_barcode_scanner_is_system_scanner_supported", Js_native_barcode_scanner_is_system_scanner_supported);
  Export(env, exports, "native_barcode_scanner_is_image_detection_supported", Js_native_barcode_scanner_is_image_detection_supported);
  Export(env, exports, "native_barcode_scanner_scan_with_system_ui", Js_native_barcode_scanner_scan_with_system_ui);
  Export(env, exports, "native_barcode_scanner_detect_in_image", Js_native_barcode_scanner_detect_in_image);
  Export(env, exports, "native_barcode_scanner_generate_barcode", Js_native_barcode_scanner_generate_barcode);
}

}  // namespace nativeapi_js
