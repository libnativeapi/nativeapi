// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_media_session_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_media_session_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_session_set_metadata(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_now_playing_metadata_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  OnMainThread([&] { return native_media_session_set_metadata(p0); });
  return Undefined(env);
}

napi_value Js_native_media_session_set_playback_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_media_playback_state_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  OnMainThread([&] { return native_media_session_set_playback_state(p0); });
  return Undefined(env);
}

napi_value Js_native_media_session_get_playback_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_media_session_get_playback_state(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_media_session_set_command_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_media_remote_command_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  bool p1 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p1));
  OnMainThread([&] { return native_media_session_set_command_enabled(p0, p1); });
  return Undefined(env);
}

napi_value Js_native_media_session_is_command_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_media_remote_command_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_media_session_is_command_enabled(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_session_set_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_media_session_set_active(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_session_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_media_session_is_active(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_session_clear(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_media_session_clear(); });
  return Undefined(env);
}

napi_value Js_native_media_session_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_media_session_add_listener_async(+[](const native_media_session_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_media_session_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_media_session_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_media_session_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterMediaSession(napi_env env, napi_value exports) {
  Export(env, exports, "native_media_session_is_supported", Js_native_media_session_is_supported);
  Export(env, exports, "native_media_session_set_metadata", Js_native_media_session_set_metadata);
  Export(env, exports, "native_media_session_set_playback_state", Js_native_media_session_set_playback_state);
  Export(env, exports, "native_media_session_get_playback_state", Js_native_media_session_get_playback_state);
  Export(env, exports, "native_media_session_set_command_enabled", Js_native_media_session_set_command_enabled);
  Export(env, exports, "native_media_session_is_command_enabled", Js_native_media_session_is_command_enabled);
  Export(env, exports, "native_media_session_set_active", Js_native_media_session_set_active);
  Export(env, exports, "native_media_session_is_active", Js_native_media_session_is_active);
  Export(env, exports, "native_media_session_clear", Js_native_media_session_clear);
  Export(env, exports, "native_media_session_add_listener", Js_native_media_session_add_listener);
  Export(env, exports, "native_media_session_remove_listener", Js_native_media_session_remove_listener);
}

}  // namespace nativeapi_js
