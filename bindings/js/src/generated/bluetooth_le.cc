// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_ble_peripheral_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_ble_peripheral_free(self); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_get_identifier(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_ble_peripheral_get_identifier(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_ble_peripheral_get_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_ble_peripheral_get_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_ble_peripheral_get_rssi(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_ble_peripheral_get_rssi(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_ble_peripheral_get_connection_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_ble_peripheral_get_connection_state(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_ble_peripheral_get_mtu(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_ble_peripheral_get_mtu(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_ble_peripheral_connect(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p0));
  OnMainThread([&] { return native_ble_peripheral_connect(self, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_disconnect(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_ble_peripheral_disconnect(self); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_discover_services(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p0));
  OnMainThread([&] { return native_ble_peripheral_discover_services(self, +[](bool arg0, const native_string_list_t* arg1, native_event_delivery_t delivery, void* user_data) { if (arg1 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {Value::Bool(arg0), CopyStringList((*arg1))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_discover_characteristics(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p1));
  OnMainThread([&] { return native_ble_peripheral_discover_characteristics(self, p0, +[](bool arg0, const native_string_list_t* arg1, native_event_delivery_t delivery, void* user_data) { if (arg1 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {Value::Bool(arg0), CopyStringList((*arg1))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_read_characteristic_base64(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[3], false, &p2));
  OnMainThread([&] { return native_ble_peripheral_read_characteristic_base64(self, p0, p1, +[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_write_characteristic_base64(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p1));
  const char* p2 = {}; NATIVEAPI_CHECK(GetString(env, args[3], arena, &p2));
  bool p3 = {}; NATIVEAPI_CHECK(GetBool(env, args[4], &p3));
  Callback* p4 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[5], false, &p4));
  OnMainThread([&] { return native_ble_peripheral_write_characteristic_base64(self, p0, p1, p2, p3, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p4, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_set_characteristic_notification(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p1));
  bool p2 = {}; NATIVEAPI_CHECK(GetBool(env, args[3], &p2));
  Callback* p3 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[4], false, &p3));
  OnMainThread([&] { return native_ble_peripheral_set_characteristic_notification(self, p0, p1, p2, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p3, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_ble_peripheral_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_ble_peripheral_add_listener_async(self, +[](const native_ble_peripheral_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_ble_peripheral_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_ble_peripheral_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_ble_peripheral_remove_listener(self, id); })).ToJs(env);
}

napi_value Js_native_ble_central_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_ble_central_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_ble_central_manager_get_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_ble_central_manager_get_state(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_ble_central_manager_start_scan(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_string_list_t p0 = {}; NATIVEAPI_CHECK(GetStringList(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_ble_central_manager_start_scan(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_ble_central_manager_stop_scan(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_ble_central_manager_stop_scan(); });
  return Undefined(env);
}

napi_value Js_native_ble_central_manager_is_scanning(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_ble_central_manager_is_scanning(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_ble_central_manager_get_peripheral(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_ble_central_manager_get_peripheral(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_ble_central_manager_get_connected_peripherals(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_ble_central_manager_get_connected_peripherals(); });
  Value value = Value::Array();
  if (result.ble_peripherals) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.ble_peripherals[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_ble_peripheral_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_ble_central_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_ble_central_manager_add_listener_async(+[](const native_ble_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_ble_central_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_ble_central_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_ble_central_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterBluetoothLe(napi_env env, napi_value exports) {
  Export(env, exports, "native_ble_peripheral_free", Js_native_ble_peripheral_free);
  Export(env, exports, "native_ble_peripheral_get_identifier", Js_native_ble_peripheral_get_identifier);
  Export(env, exports, "native_ble_peripheral_get_name", Js_native_ble_peripheral_get_name);
  Export(env, exports, "native_ble_peripheral_get_rssi", Js_native_ble_peripheral_get_rssi);
  Export(env, exports, "native_ble_peripheral_get_connection_state", Js_native_ble_peripheral_get_connection_state);
  Export(env, exports, "native_ble_peripheral_get_mtu", Js_native_ble_peripheral_get_mtu);
  Export(env, exports, "native_ble_peripheral_connect", Js_native_ble_peripheral_connect);
  Export(env, exports, "native_ble_peripheral_disconnect", Js_native_ble_peripheral_disconnect);
  Export(env, exports, "native_ble_peripheral_discover_services", Js_native_ble_peripheral_discover_services);
  Export(env, exports, "native_ble_peripheral_discover_characteristics", Js_native_ble_peripheral_discover_characteristics);
  Export(env, exports, "native_ble_peripheral_read_characteristic_base64", Js_native_ble_peripheral_read_characteristic_base64);
  Export(env, exports, "native_ble_peripheral_write_characteristic_base64", Js_native_ble_peripheral_write_characteristic_base64);
  Export(env, exports, "native_ble_peripheral_set_characteristic_notification", Js_native_ble_peripheral_set_characteristic_notification);
  Export(env, exports, "native_ble_peripheral_add_listener", Js_native_ble_peripheral_add_listener);
  Export(env, exports, "native_ble_peripheral_remove_listener", Js_native_ble_peripheral_remove_listener);
  Export(env, exports, "native_ble_central_manager_is_supported", Js_native_ble_central_manager_is_supported);
  Export(env, exports, "native_ble_central_manager_get_state", Js_native_ble_central_manager_get_state);
  Export(env, exports, "native_ble_central_manager_start_scan", Js_native_ble_central_manager_start_scan);
  Export(env, exports, "native_ble_central_manager_stop_scan", Js_native_ble_central_manager_stop_scan);
  Export(env, exports, "native_ble_central_manager_is_scanning", Js_native_ble_central_manager_is_scanning);
  Export(env, exports, "native_ble_central_manager_get_peripheral", Js_native_ble_central_manager_get_peripheral);
  Export(env, exports, "native_ble_central_manager_get_connected_peripherals", Js_native_ble_central_manager_get_connected_peripherals);
  Export(env, exports, "native_ble_central_manager_add_listener", Js_native_ble_central_manager_add_listener);
  Export(env, exports, "native_ble_central_manager_remove_listener", Js_native_ble_central_manager_remove_listener);
}

}  // namespace nativeapi_js
