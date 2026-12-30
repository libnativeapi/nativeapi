// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_power_monitor_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_power_monitor_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_power_monitor_get_battery_level(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_power_monitor_get_battery_level(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_power_monitor_get_battery_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_power_monitor_get_battery_state(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_power_monitor_is_power_save_mode(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_power_monitor_is_power_save_mode(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_power_monitor_get_thermal_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_power_monitor_get_thermal_state(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_power_monitor_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_power_monitor_add_listener_async(+[](const native_power_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_power_monitor_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_power_monitor_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_power_monitor_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterPowerMonitor(napi_env env, napi_value exports) {
  Export(env, exports, "native_power_monitor_is_supported", Js_native_power_monitor_is_supported);
  Export(env, exports, "native_power_monitor_get_battery_level", Js_native_power_monitor_get_battery_level);
  Export(env, exports, "native_power_monitor_get_battery_state", Js_native_power_monitor_get_battery_state);
  Export(env, exports, "native_power_monitor_is_power_save_mode", Js_native_power_monitor_is_power_save_mode);
  Export(env, exports, "native_power_monitor_get_thermal_state", Js_native_power_monitor_get_thermal_state);
  Export(env, exports, "native_power_monitor_add_listener", Js_native_power_monitor_add_listener);
  Export(env, exports, "native_power_monitor_remove_listener", Js_native_power_monitor_remove_listener);
}

}  // namespace nativeapi_js
