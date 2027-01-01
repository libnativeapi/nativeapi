// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_audio_player_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_player_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_audio_player_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_audio_player_free(self); });
  return Undefined(env);
}

napi_value Js_native_audio_player_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_player_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_set_source_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_audio_player_set_source_file(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_set_source_url(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_audio_player_set_source_url(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_play(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_play(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_pause(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_pause(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_stop(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_seek(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_audio_player_seek(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_set_volume(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_audio_player_set_volume(self, p0); });
  return Undefined(env);
}

napi_value Js_native_audio_player_get_volume(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_get_volume(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_player_set_playback_rate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_audio_player_set_playback_rate(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_get_playback_rate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_get_playback_rate(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_player_set_looping(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  OnMainThread([&] { return native_audio_player_set_looping(self, p0); });
  return Undefined(env);
}

napi_value Js_native_audio_player_is_looping(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_is_looping(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_get_duration(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_get_duration(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_player_get_position(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_get_position(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_player_get_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_get_state(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_player_is_playing(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_player_is_playing(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_player_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_audio_player_add_listener_async(self, +[](const native_audio_player_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_audio_player_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_audio_player_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_audio_player_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterAudioPlayer(napi_env env, napi_value exports) {
  Export(env, exports, "native_audio_player_create", Js_native_audio_player_create);
  Export(env, exports, "native_audio_player_free", Js_native_audio_player_free);
  Export(env, exports, "native_audio_player_is_supported", Js_native_audio_player_is_supported);
  Export(env, exports, "native_audio_player_set_source_file", Js_native_audio_player_set_source_file);
  Export(env, exports, "native_audio_player_set_source_url", Js_native_audio_player_set_source_url);
  Export(env, exports, "native_audio_player_play", Js_native_audio_player_play);
  Export(env, exports, "native_audio_player_pause", Js_native_audio_player_pause);
  Export(env, exports, "native_audio_player_stop", Js_native_audio_player_stop);
  Export(env, exports, "native_audio_player_seek", Js_native_audio_player_seek);
  Export(env, exports, "native_audio_player_set_volume", Js_native_audio_player_set_volume);
  Export(env, exports, "native_audio_player_get_volume", Js_native_audio_player_get_volume);
  Export(env, exports, "native_audio_player_set_playback_rate", Js_native_audio_player_set_playback_rate);
  Export(env, exports, "native_audio_player_get_playback_rate", Js_native_audio_player_get_playback_rate);
  Export(env, exports, "native_audio_player_set_looping", Js_native_audio_player_set_looping);
  Export(env, exports, "native_audio_player_is_looping", Js_native_audio_player_is_looping);
  Export(env, exports, "native_audio_player_get_duration", Js_native_audio_player_get_duration);
  Export(env, exports, "native_audio_player_get_position", Js_native_audio_player_get_position);
  Export(env, exports, "native_audio_player_get_state", Js_native_audio_player_get_state);
  Export(env, exports, "native_audio_player_is_playing", Js_native_audio_player_is_playing);
  Export(env, exports, "native_audio_player_add_listener", Js_native_audio_player_add_listener);
  Export(env, exports, "native_audio_player_remove_listener", Js_native_audio_player_remove_listener);
}

}  // namespace nativeapi_js
