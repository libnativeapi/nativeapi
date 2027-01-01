// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_window_drag_session_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_window_drag_session_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_drag_session_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_window_drag_session_free(self); });
  return Undefined(env);
}

napi_value Js_native_window_drag_session_is_recommended_for_captured_gesture(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_window_drag_session_is_recommended_for_captured_gesture(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_drag_session_get_resize_handle_bounds(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_size_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  native_resize_edge_t p2 = {}; NATIVEAPI_CHECK(GetNumber(env, args[2], &p2));
  auto result = OnMainThread([&] { return native_window_drag_session_get_resize_handle_bounds(p0, p1, p2); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_drag_session_has_reached_drag_threshold(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_point_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  auto result = OnMainThread([&] { return native_window_drag_session_has_reached_drag_threshold(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_drag_session_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[1], &p0));
  native_point_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[2], &p1, arena));
  auto result = OnMainThread([&] { return native_window_drag_session_start(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_drag_session_cancel(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_window_drag_session_cancel(self); });
  return Undefined(env);
}

napi_value Js_native_window_drag_session_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_window_drag_session_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_drag_session_get_window_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_window_drag_session_get_window_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_drag_session_get_anchor(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_window_drag_session_get_anchor(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_drag_session_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_window_drag_session_add_listener_async(self, +[](const native_window_drag_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_window_drag_session_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_window_drag_session_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_window_drag_session_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterWindowDragSession(napi_env env, napi_value exports) {
  Export(env, exports, "native_window_drag_session_create", Js_native_window_drag_session_create);
  Export(env, exports, "native_window_drag_session_free", Js_native_window_drag_session_free);
  Export(env, exports, "native_window_drag_session_is_recommended_for_captured_gesture", Js_native_window_drag_session_is_recommended_for_captured_gesture);
  Export(env, exports, "native_window_drag_session_get_resize_handle_bounds", Js_native_window_drag_session_get_resize_handle_bounds);
  Export(env, exports, "native_window_drag_session_has_reached_drag_threshold", Js_native_window_drag_session_has_reached_drag_threshold);
  Export(env, exports, "native_window_drag_session_start", Js_native_window_drag_session_start);
  Export(env, exports, "native_window_drag_session_cancel", Js_native_window_drag_session_cancel);
  Export(env, exports, "native_window_drag_session_is_active", Js_native_window_drag_session_is_active);
  Export(env, exports, "native_window_drag_session_get_window_id", Js_native_window_drag_session_get_window_id);
  Export(env, exports, "native_window_drag_session_get_anchor", Js_native_window_drag_session_get_anchor);
  Export(env, exports, "native_window_drag_session_add_listener", Js_native_window_drag_session_add_listener);
  Export(env, exports, "native_window_drag_session_remove_listener", Js_native_window_drag_session_remove_listener);
}

}  // namespace nativeapi_js
