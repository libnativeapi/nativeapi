// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_accessibility_manager_enable(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_accessibility_manager_enable(); });
  return Undefined(env);
}

napi_value Js_native_accessibility_manager_is_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_accessibility_manager_is_enabled(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_accessibility_manager_open_permission_settings(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_accessibility_manager_open_permission_settings(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_accessibility_manager_is_display_preferences_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_accessibility_manager_is_display_preferences_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_accessibility_manager_get_display_preferences(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_accessibility_manager_get_display_preferences(); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_accessibility_manager_is_announcement_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_accessibility_manager_is_announcement_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_accessibility_manager_announce(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  native_accessibility_announcement_priority_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_accessibility_manager_announce(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_accessibility_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_accessibility_manager_add_listener_async(+[](const native_accessibility_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_accessibility_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_accessibility_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_accessibility_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterAccessibilityManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_accessibility_manager_enable", Js_native_accessibility_manager_enable);
  Export(env, exports, "native_accessibility_manager_is_enabled", Js_native_accessibility_manager_is_enabled);
  Export(env, exports, "native_accessibility_manager_open_permission_settings", Js_native_accessibility_manager_open_permission_settings);
  Export(env, exports, "native_accessibility_manager_is_display_preferences_supported", Js_native_accessibility_manager_is_display_preferences_supported);
  Export(env, exports, "native_accessibility_manager_get_display_preferences", Js_native_accessibility_manager_get_display_preferences);
  Export(env, exports, "native_accessibility_manager_is_announcement_supported", Js_native_accessibility_manager_is_announcement_supported);
  Export(env, exports, "native_accessibility_manager_announce", Js_native_accessibility_manager_announce);
  Export(env, exports, "native_accessibility_manager_add_listener", Js_native_accessibility_manager_add_listener);
  Export(env, exports, "native_accessibility_manager_remove_listener", Js_native_accessibility_manager_remove_listener);
}

}  // namespace nativeapi_js
