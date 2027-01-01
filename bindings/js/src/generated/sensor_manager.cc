// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_sensor_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_sensor_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_sensor_manager_is_sensor_available(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_sensor_type_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_sensor_manager_is_sensor_available(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_sensor_manager_start_sensor(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_sensor_type_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  native_sensor_sampling_rate_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_sensor_manager_start_sensor(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_sensor_manager_stop_sensor(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_sensor_type_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_sensor_manager_stop_sensor(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_sensor_manager_stop_all_sensors(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_sensor_manager_stop_all_sensors(); });
  return Undefined(env);
}

napi_value Js_native_sensor_manager_is_sensor_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_sensor_type_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_sensor_manager_is_sensor_active(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_sensor_manager_set_proximity_screen_off_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_sensor_manager_set_proximity_screen_off_enabled(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_sensor_manager_is_proximity_screen_off_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_sensor_manager_is_proximity_screen_off_enabled(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_sensor_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_sensor_manager_add_listener_async(+[](const native_sensor_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_sensor_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_sensor_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_sensor_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterSensorManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_sensor_manager_is_supported", Js_native_sensor_manager_is_supported);
  Export(env, exports, "native_sensor_manager_is_sensor_available", Js_native_sensor_manager_is_sensor_available);
  Export(env, exports, "native_sensor_manager_start_sensor", Js_native_sensor_manager_start_sensor);
  Export(env, exports, "native_sensor_manager_stop_sensor", Js_native_sensor_manager_stop_sensor);
  Export(env, exports, "native_sensor_manager_stop_all_sensors", Js_native_sensor_manager_stop_all_sensors);
  Export(env, exports, "native_sensor_manager_is_sensor_active", Js_native_sensor_manager_is_sensor_active);
  Export(env, exports, "native_sensor_manager_set_proximity_screen_off_enabled", Js_native_sensor_manager_set_proximity_screen_off_enabled);
  Export(env, exports, "native_sensor_manager_is_proximity_screen_off_enabled", Js_native_sensor_manager_is_proximity_screen_off_enabled);
  Export(env, exports, "native_sensor_manager_add_listener", Js_native_sensor_manager_add_listener);
  Export(env, exports, "native_sensor_manager_remove_listener", Js_native_sensor_manager_remove_listener);
}

}  // namespace nativeapi_js
