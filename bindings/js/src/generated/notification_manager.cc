// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_notification_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_notification_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_initialize(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_notification_manager_initialize(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_initialize_for_app(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  native_notification_shortcut_policy_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_notification_manager_initialize_for_app(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_shutdown(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_notification_manager_shutdown(); });
  return Undefined(env);
}

napi_value Js_native_notification_manager_get_permission_status_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &p0));
  OnMainThread([&] { return native_notification_manager_get_permission_status_async(+[](const native_notification_permission_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_notification_manager_request_permission_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_notification_permission_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_notification_manager_request_permission_async(p0, +[](const native_notification_permission_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_notification_manager_register_channel(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_notification_channel_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  auto result = OnMainThread([&] { return native_notification_manager_register_channel(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_post_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_notification_request_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_notification_manager_post_async(p0, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_notification_manager_show(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  const char* p2 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p2));
  const char* p3 = {}; NATIVEAPI_CHECK(GetString(env, args[3], arena, &p3));
  auto result = OnMainThread([&] { return native_notification_manager_show(p0, p1, p2, p3); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_show_local(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  const char* p2 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p2));
  const char* p3 = {}; NATIVEAPI_CHECK(GetString(env, args[3], arena, &p3));
  bool p4 = {}; NATIVEAPI_CHECK(GetBool(env, args[4], &p4));
  native_string_list_t p5 = {}; NATIVEAPI_CHECK(GetStringList(env, args[5], arena, &p5));
  auto result = OnMainThread([&] { return native_notification_manager_show_local(p0, p1, p2, p3, p4, p5); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_remove(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_notification_manager_remove(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_remove_all(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_notification_manager_remove_all(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_notification_manager_get_last_error(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_notification_manager_get_last_error(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_notification_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_notification_manager_add_listener_async(+[](const native_notification_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_notification_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_notification_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_notification_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterNotificationManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_notification_manager_is_supported", Js_native_notification_manager_is_supported);
  Export(env, exports, "native_notification_manager_initialize", Js_native_notification_manager_initialize);
  Export(env, exports, "native_notification_manager_initialize_for_app", Js_native_notification_manager_initialize_for_app);
  Export(env, exports, "native_notification_manager_shutdown", Js_native_notification_manager_shutdown);
  Export(env, exports, "native_notification_manager_get_permission_status_async", Js_native_notification_manager_get_permission_status_async);
  Export(env, exports, "native_notification_manager_request_permission_async", Js_native_notification_manager_request_permission_async);
  Export(env, exports, "native_notification_manager_register_channel", Js_native_notification_manager_register_channel);
  Export(env, exports, "native_notification_manager_post_async", Js_native_notification_manager_post_async);
  Export(env, exports, "native_notification_manager_show", Js_native_notification_manager_show);
  Export(env, exports, "native_notification_manager_show_local", Js_native_notification_manager_show_local);
  Export(env, exports, "native_notification_manager_remove", Js_native_notification_manager_remove);
  Export(env, exports, "native_notification_manager_remove_all", Js_native_notification_manager_remove_all);
  Export(env, exports, "native_notification_manager_get_last_error", Js_native_notification_manager_get_last_error);
  Export(env, exports, "native_notification_manager_add_listener", Js_native_notification_manager_add_listener);
  Export(env, exports, "native_notification_manager_remove_listener", Js_native_notification_manager_remove_listener);
}

}  // namespace nativeapi_js
