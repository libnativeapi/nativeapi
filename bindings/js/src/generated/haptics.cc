// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_haptics_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_haptics_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_haptics_is_custom_vibration_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_haptics_is_custom_vibration_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_haptics_prepare(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_haptics_prepare(); });
  return Undefined(env);
}

napi_value Js_native_haptics_impact(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_haptic_impact_style_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_haptics_impact(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_haptics_notify(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_haptic_notification_type_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_haptics_notify(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_haptics_selection_changed(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_haptics_selection_changed(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_haptics_vibrate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  long long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_haptics_vibrate(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_haptics_cancel(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_haptics_cancel(); });
  return Undefined(env);
}

}  // namespace

void RegisterHaptics(napi_env env, napi_value exports) {
  Export(env, exports, "native_haptics_is_supported", Js_native_haptics_is_supported);
  Export(env, exports, "native_haptics_is_custom_vibration_supported", Js_native_haptics_is_custom_vibration_supported);
  Export(env, exports, "native_haptics_prepare", Js_native_haptics_prepare);
  Export(env, exports, "native_haptics_impact", Js_native_haptics_impact);
  Export(env, exports, "native_haptics_notify", Js_native_haptics_notify);
  Export(env, exports, "native_haptics_selection_changed", Js_native_haptics_selection_changed);
  Export(env, exports, "native_haptics_vibrate", Js_native_haptics_vibrate);
  Export(env, exports, "native_haptics_cancel", Js_native_haptics_cancel);
}

}  // namespace nativeapi_js
