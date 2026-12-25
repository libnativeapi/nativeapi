// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_network_monitor_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_network_monitor_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_network_monitor_get_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_network_monitor_get_state(); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_network_monitor_get_active_transports(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_network_monitor_get_active_transports(); });
  Value value = Value::Array();
  if (result.values) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::Number(static_cast<double>(result.values[i])));
    }
  }
  native_network_transport_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_network_monitor_is_online(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_network_monitor_is_online(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_network_monitor_is_metered(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_network_monitor_is_metered(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_network_monitor_is_constrained(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_network_monitor_is_constrained(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_network_monitor_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_network_monitor_add_listener_async(+[](const native_network_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_network_monitor_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_network_monitor_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_network_monitor_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterNetworkMonitor(napi_env env, napi_value exports) {
  Export(env, exports, "native_network_monitor_is_supported", Js_native_network_monitor_is_supported);
  Export(env, exports, "native_network_monitor_get_state", Js_native_network_monitor_get_state);
  Export(env, exports, "native_network_monitor_get_active_transports", Js_native_network_monitor_get_active_transports);
  Export(env, exports, "native_network_monitor_is_online", Js_native_network_monitor_is_online);
  Export(env, exports, "native_network_monitor_is_metered", Js_native_network_monitor_is_metered);
  Export(env, exports, "native_network_monitor_is_constrained", Js_native_network_monitor_is_constrained);
  Export(env, exports, "native_network_monitor_add_listener", Js_native_network_monitor_add_listener);
  Export(env, exports, "native_network_monitor_remove_listener", Js_native_network_monitor_remove_listener);
}

}  // namespace nativeapi_js
