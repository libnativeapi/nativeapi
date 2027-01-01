// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_timer_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_timer_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_timer_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_timer_free(self); });
  return Undefined(env);
}

napi_value Js_native_timer_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_timer_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_timer_get_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_timer_get_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_timer_set_interval(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_timer_set_interval(self, p0); });
  return Undefined(env);
}

napi_value Js_native_timer_get_interval(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_timer_get_interval(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_timer_set_repeating(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_timer_set_repeating(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_timer_is_repeating(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_timer_is_repeating(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_timer_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_timer_start(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_timer_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_timer_stop(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_timer_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_timer_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_timer_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_timer_add_listener_async(self, +[](const native_timer_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_timer_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_timer_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_timer_remove_listener(self, id); })).ToJs(env);
}

napi_value Js_native_frame_clock_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_frame_clock_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_frame_clock_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_frame_clock_free(self); });
  return Undefined(env);
}

napi_value Js_native_frame_clock_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_frame_clock_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_frame_clock_get_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_frame_clock_get_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_frame_clock_set_frame_rate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_frame_clock_set_frame_rate(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_frame_clock_get_frame_rate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_frame_clock_get_frame_rate(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_frame_clock_get_interval(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_frame_clock_get_interval(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_frame_clock_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_frame_clock_start(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_frame_clock_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_frame_clock_stop(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_frame_clock_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_frame_clock_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_frame_clock_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_frame_clock_add_listener_async(self, +[](const native_frame_clock_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_frame_clock_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_frame_clock_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_frame_clock_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterTimer(napi_env env, napi_value exports) {
  Export(env, exports, "native_timer_create", Js_native_timer_create);
  Export(env, exports, "native_timer_free", Js_native_timer_free);
  Export(env, exports, "native_timer_is_supported", Js_native_timer_is_supported);
  Export(env, exports, "native_timer_get_id", Js_native_timer_get_id);
  Export(env, exports, "native_timer_set_interval", Js_native_timer_set_interval);
  Export(env, exports, "native_timer_get_interval", Js_native_timer_get_interval);
  Export(env, exports, "native_timer_set_repeating", Js_native_timer_set_repeating);
  Export(env, exports, "native_timer_is_repeating", Js_native_timer_is_repeating);
  Export(env, exports, "native_timer_start", Js_native_timer_start);
  Export(env, exports, "native_timer_stop", Js_native_timer_stop);
  Export(env, exports, "native_timer_is_active", Js_native_timer_is_active);
  Export(env, exports, "native_timer_add_listener", Js_native_timer_add_listener);
  Export(env, exports, "native_timer_remove_listener", Js_native_timer_remove_listener);
  Export(env, exports, "native_frame_clock_create", Js_native_frame_clock_create);
  Export(env, exports, "native_frame_clock_free", Js_native_frame_clock_free);
  Export(env, exports, "native_frame_clock_is_supported", Js_native_frame_clock_is_supported);
  Export(env, exports, "native_frame_clock_get_id", Js_native_frame_clock_get_id);
  Export(env, exports, "native_frame_clock_set_frame_rate", Js_native_frame_clock_set_frame_rate);
  Export(env, exports, "native_frame_clock_get_frame_rate", Js_native_frame_clock_get_frame_rate);
  Export(env, exports, "native_frame_clock_get_interval", Js_native_frame_clock_get_interval);
  Export(env, exports, "native_frame_clock_start", Js_native_frame_clock_start);
  Export(env, exports, "native_frame_clock_stop", Js_native_frame_clock_stop);
  Export(env, exports, "native_frame_clock_is_active", Js_native_frame_clock_is_active);
  Export(env, exports, "native_frame_clock_add_listener", Js_native_frame_clock_add_listener);
  Export(env, exports, "native_frame_clock_remove_listener", Js_native_frame_clock_remove_listener);
}

}  // namespace nativeapi_js
