// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_device_info_get_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_name(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_device_info_get_model(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_model(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_device_info_get_manufacturer(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_manufacturer(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_device_info_get_os_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_os_name(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_device_info_get_os_version(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_os_version(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_device_info_get_os_api_level(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_os_api_level(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_device_info_get_form_factor(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_form_factor(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_device_info_get_desktop_environment(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_desktop_environment(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_device_info_resolve_desktop_environment(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_string_list_t p0 = {}; NATIVEAPI_CHECK(GetStringList(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  auto result = OnMainThread([&] { return native_device_info_resolve_desktop_environment(p0, p1); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_device_info_is_touch_input_detection_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_is_touch_input_detection_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_device_info_has_touch_input(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_has_touch_input(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_device_info_get_kernel_version(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_kernel_version(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_device_info_get_architecture(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_device_info_get_architecture(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

}  // namespace

void RegisterDeviceInfo(napi_env env, napi_value exports) {
  Export(env, exports, "native_device_info_get_name", Js_native_device_info_get_name);
  Export(env, exports, "native_device_info_get_model", Js_native_device_info_get_model);
  Export(env, exports, "native_device_info_get_manufacturer", Js_native_device_info_get_manufacturer);
  Export(env, exports, "native_device_info_get_os_name", Js_native_device_info_get_os_name);
  Export(env, exports, "native_device_info_get_os_version", Js_native_device_info_get_os_version);
  Export(env, exports, "native_device_info_get_os_api_level", Js_native_device_info_get_os_api_level);
  Export(env, exports, "native_device_info_get_form_factor", Js_native_device_info_get_form_factor);
  Export(env, exports, "native_device_info_get_desktop_environment", Js_native_device_info_get_desktop_environment);
  Export(env, exports, "native_device_info_resolve_desktop_environment", Js_native_device_info_resolve_desktop_environment);
  Export(env, exports, "native_device_info_is_touch_input_detection_supported", Js_native_device_info_is_touch_input_detection_supported);
  Export(env, exports, "native_device_info_has_touch_input", Js_native_device_info_has_touch_input);
  Export(env, exports, "native_device_info_get_kernel_version", Js_native_device_info_get_kernel_version);
  Export(env, exports, "native_device_info_get_architecture", Js_native_device_info_get_architecture);
}

}  // namespace nativeapi_js
