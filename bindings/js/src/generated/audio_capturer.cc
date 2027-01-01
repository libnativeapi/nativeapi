// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_audio_capturer_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_capturer_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_audio_capturer_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_audio_capturer_free(self); });
  return Undefined(env);
}

napi_value Js_native_audio_capturer_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_capturer_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_application_capture_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_capturer_is_application_capture_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_own_audio_exclusion_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_capturer_is_own_audio_exclusion_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_get_running_applications(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_audio_capturer_get_running_applications(); });
  Value value = Value::Array();
  if (result.running_applications) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.running_applications[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_running_application_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_audio_capturer_set_pcm_callback(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p0));
  auto result = OnMainThread([&] { return native_audio_capturer_set_pcm_callback(self, +[](native_bytes_view_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {CopyBytes(arg0)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_clear_pcm_callback(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_clear_pcm_callback(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  bool p1 = {}; NATIVEAPI_CHECK(GetBool(env, args[2], &p1));
  auto result = OnMainThread([&] { return native_audio_capturer_start(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_start_with_options(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_audio_capture_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  auto result = OnMainThread([&] { return native_audio_capturer_start_with_options(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_pause(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_pause(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_resume(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_resume(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_stop(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_paused(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_is_paused(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_get_sample_rate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_get_sample_rate(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_capturer_get_channel_count(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_audio_capturer_get_channel_count(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_audio_capturer_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_audio_capturer_add_listener_async(self, +[](const native_audio_capture_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_audio_capturer_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_audio_capturer_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_audio_capturer_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterAudioCapturer(napi_env env, napi_value exports) {
  Export(env, exports, "native_audio_capturer_create", Js_native_audio_capturer_create);
  Export(env, exports, "native_audio_capturer_free", Js_native_audio_capturer_free);
  Export(env, exports, "native_audio_capturer_is_supported", Js_native_audio_capturer_is_supported);
  Export(env, exports, "native_audio_capturer_is_application_capture_supported", Js_native_audio_capturer_is_application_capture_supported);
  Export(env, exports, "native_audio_capturer_is_own_audio_exclusion_supported", Js_native_audio_capturer_is_own_audio_exclusion_supported);
  Export(env, exports, "native_audio_capturer_get_running_applications", Js_native_audio_capturer_get_running_applications);
  Export(env, exports, "native_audio_capturer_set_pcm_callback", Js_native_audio_capturer_set_pcm_callback);
  Export(env, exports, "native_audio_capturer_clear_pcm_callback", Js_native_audio_capturer_clear_pcm_callback);
  Export(env, exports, "native_audio_capturer_start", Js_native_audio_capturer_start);
  Export(env, exports, "native_audio_capturer_start_with_options", Js_native_audio_capturer_start_with_options);
  Export(env, exports, "native_audio_capturer_pause", Js_native_audio_capturer_pause);
  Export(env, exports, "native_audio_capturer_resume", Js_native_audio_capturer_resume);
  Export(env, exports, "native_audio_capturer_stop", Js_native_audio_capturer_stop);
  Export(env, exports, "native_audio_capturer_is_active", Js_native_audio_capturer_is_active);
  Export(env, exports, "native_audio_capturer_is_paused", Js_native_audio_capturer_is_paused);
  Export(env, exports, "native_audio_capturer_get_sample_rate", Js_native_audio_capturer_get_sample_rate);
  Export(env, exports, "native_audio_capturer_get_channel_count", Js_native_audio_capturer_get_channel_count);
  Export(env, exports, "native_audio_capturer_add_listener", Js_native_audio_capturer_add_listener);
  Export(env, exports, "native_audio_capturer_remove_listener", Js_native_audio_capturer_remove_listener);
}

}  // namespace nativeapi_js
