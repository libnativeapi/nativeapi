// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_audio_recorder_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_recorder_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_audio_recorder_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_audio_recorder_free(self); });
  return Undefined(env);
}

napi_value Js_native_audio_recorder_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_recorder_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_is_format_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_audio_record_format_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_audio_recorder_is_format_supported(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_start_to_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_audio_file_record_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  auto result = OnMainThread([&] { return native_audio_recorder_start_to_file(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_start_stream(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_audio_stream_record_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  auto result = OnMainThread([&] { return native_audio_recorder_start_stream(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_pause(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_recorder_pause(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_resume(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_recorder_resume(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_recorder_stop(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_cancel(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_recorder_cancel(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_get_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_recorder_get_state(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_recorder_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_recorder_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_recorder_get_duration(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_recorder_get_duration(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_recorder_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_audio_recorder_add_listener_async(self, +[](const native_audio_recorder_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_audio_recorder_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_audio_recorder_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_audio_recorder_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterAudioRecorder(napi_env env, napi_value exports) {
  Export(env, exports, "native_audio_recorder_create", Js_native_audio_recorder_create);
  Export(env, exports, "native_audio_recorder_free", Js_native_audio_recorder_free);
  Export(env, exports, "native_audio_recorder_is_supported", Js_native_audio_recorder_is_supported);
  Export(env, exports, "native_audio_recorder_is_format_supported", Js_native_audio_recorder_is_format_supported);
  Export(env, exports, "native_audio_recorder_start_to_file", Js_native_audio_recorder_start_to_file);
  Export(env, exports, "native_audio_recorder_start_stream", Js_native_audio_recorder_start_stream);
  Export(env, exports, "native_audio_recorder_pause", Js_native_audio_recorder_pause);
  Export(env, exports, "native_audio_recorder_resume", Js_native_audio_recorder_resume);
  Export(env, exports, "native_audio_recorder_stop", Js_native_audio_recorder_stop);
  Export(env, exports, "native_audio_recorder_cancel", Js_native_audio_recorder_cancel);
  Export(env, exports, "native_audio_recorder_get_state", Js_native_audio_recorder_get_state);
  Export(env, exports, "native_audio_recorder_is_active", Js_native_audio_recorder_is_active);
  Export(env, exports, "native_audio_recorder_get_duration", Js_native_audio_recorder_get_duration);
  Export(env, exports, "native_audio_recorder_add_listener", Js_native_audio_recorder_add_listener);
  Export(env, exports, "native_audio_recorder_remove_listener", Js_native_audio_recorder_remove_listener);
}

}  // namespace nativeapi_js
