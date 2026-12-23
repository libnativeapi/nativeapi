// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_keyboard_monitor_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_keyboard_monitor_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_keyboard_monitor_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_keyboard_monitor_free(self); });
  return Undefined(env);
}

napi_value Js_native_keyboard_monitor_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_keyboard_monitor_start(self); });
  return Undefined(env);
}

napi_value Js_native_keyboard_monitor_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_keyboard_monitor_stop(self); });
  return Undefined(env);
}

napi_value Js_native_keyboard_monitor_is_monitoring(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_keyboard_monitor_is_monitoring(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_keyboard_monitor_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_keyboard_monitor_add_listener_async(self, +[](const native_keyboard_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_keyboard_monitor_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_keyboard_monitor_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_keyboard_monitor_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterKeyboardMonitor(napi_env env, napi_value exports) {
  Export(env, exports, "native_keyboard_monitor_create", Js_native_keyboard_monitor_create);
  Export(env, exports, "native_keyboard_monitor_free", Js_native_keyboard_monitor_free);
  Export(env, exports, "native_keyboard_monitor_start", Js_native_keyboard_monitor_start);
  Export(env, exports, "native_keyboard_monitor_stop", Js_native_keyboard_monitor_stop);
  Export(env, exports, "native_keyboard_monitor_is_monitoring", Js_native_keyboard_monitor_is_monitoring);
  Export(env, exports, "native_keyboard_monitor_add_listener", Js_native_keyboard_monitor_add_listener);
  Export(env, exports, "native_keyboard_monitor_remove_listener", Js_native_keyboard_monitor_remove_listener);
}

}  // namespace nativeapi_js
