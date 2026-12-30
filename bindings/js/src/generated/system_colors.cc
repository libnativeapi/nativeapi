// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_system_colors_snapshot_get_color(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_system_colors_snapshot_t self = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &self, arena));
  native_system_color_role_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = native_system_colors_snapshot_get_color(self, p0);
  Value value = ToValue(result);
  native_system_color_entry_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_colors_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_system_colors_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_is_backend_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_system_color_backend_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_system_colors_is_backend_supported(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_is_per_window_appearance_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_system_color_backend_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_system_colors_is_per_window_appearance_supported(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_get_system_snapshot(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_system_color_backend_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_system_colors_get_system_snapshot(p0); });
  Value value = ToValue(result);
  native_system_colors_snapshot_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_colors_get_window_snapshot(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  native_system_color_backend_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_system_colors_get_window_snapshot(p0, p1); });
  Value value = ToValue(result);
  native_system_colors_snapshot_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_colors_get_system_color(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_system_color_role_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  native_system_color_backend_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_system_colors_get_system_color(p0, p1); });
  Value value = ToValue(result);
  native_system_color_entry_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_colors_get_window_color(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  native_system_color_role_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  native_system_color_backend_t p2 = {}; NATIVEAPI_CHECK(GetNumber(env, args[2], &p2));
  auto result = OnMainThread([&] { return native_system_colors_get_window_color(p0, p1, p2); });
  Value value = ToValue(result);
  native_system_color_entry_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_colors_observe_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  native_system_color_backend_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_system_colors_observe_window(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_unobserve_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_system_colors_unobserve_window(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_is_observing_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_system_colors_is_observing_window(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_refresh(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_system_colors_refresh(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_refresh_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  native_system_color_backend_t p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_system_colors_refresh_window(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_colors_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_system_colors_add_listener_async(+[](const native_system_colors_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_system_colors_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_system_colors_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_system_colors_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterSystemColors(napi_env env, napi_value exports) {
  Export(env, exports, "native_system_colors_snapshot_get_color", Js_native_system_colors_snapshot_get_color);
  Export(env, exports, "native_system_colors_is_supported", Js_native_system_colors_is_supported);
  Export(env, exports, "native_system_colors_is_backend_supported", Js_native_system_colors_is_backend_supported);
  Export(env, exports, "native_system_colors_is_per_window_appearance_supported", Js_native_system_colors_is_per_window_appearance_supported);
  Export(env, exports, "native_system_colors_get_system_snapshot", Js_native_system_colors_get_system_snapshot);
  Export(env, exports, "native_system_colors_get_window_snapshot", Js_native_system_colors_get_window_snapshot);
  Export(env, exports, "native_system_colors_get_system_color", Js_native_system_colors_get_system_color);
  Export(env, exports, "native_system_colors_get_window_color", Js_native_system_colors_get_window_color);
  Export(env, exports, "native_system_colors_observe_window", Js_native_system_colors_observe_window);
  Export(env, exports, "native_system_colors_unobserve_window", Js_native_system_colors_unobserve_window);
  Export(env, exports, "native_system_colors_is_observing_window", Js_native_system_colors_is_observing_window);
  Export(env, exports, "native_system_colors_refresh", Js_native_system_colors_refresh);
  Export(env, exports, "native_system_colors_refresh_window", Js_native_system_colors_refresh_window);
  Export(env, exports, "native_system_colors_add_listener", Js_native_system_colors_add_listener);
  Export(env, exports, "native_system_colors_remove_listener", Js_native_system_colors_remove_listener);
}

}  // namespace nativeapi_js
