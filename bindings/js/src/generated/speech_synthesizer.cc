// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_speech_voice_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_speech_voice_free(self); });
  return Undefined(env);
}

napi_value Js_native_speech_voice_get_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_voice_get_id(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_speech_voice_get_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_voice_get_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_speech_voice_get_language(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_voice_get_language(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_speech_synthesizer_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_speech_synthesizer_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_speech_synthesizer_free(self); });
  return Undefined(env);
}

napi_value Js_native_speech_synthesizer_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_speech_synthesizer_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_speak(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  native_speech_synthesis_options_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[2], &p1, arena));
  auto result = OnMainThread([&] { return native_speech_synthesizer_speak(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_synthesizer_stop(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_pause(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_synthesizer_pause(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_resume(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_synthesizer_resume(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_is_speaking(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_synthesizer_is_speaking(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_is_paused(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_synthesizer_is_paused(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_synthesizer_get_state(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_synthesizer_get_state(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_speech_synthesizer_get_available_voices(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_synthesizer_get_available_voices(self); });
  Value value = Value::Array();
  if (result.speech_voices) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.speech_voices[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_speech_voice_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_speech_synthesizer_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_speech_synthesizer_add_listener_async(self, +[](const native_speech_synthesizer_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_speech_synthesizer_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_speech_synthesizer_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_speech_synthesizer_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterSpeechSynthesizer(napi_env env, napi_value exports) {
  Export(env, exports, "native_speech_voice_free", Js_native_speech_voice_free);
  Export(env, exports, "native_speech_voice_get_id", Js_native_speech_voice_get_id);
  Export(env, exports, "native_speech_voice_get_name", Js_native_speech_voice_get_name);
  Export(env, exports, "native_speech_voice_get_language", Js_native_speech_voice_get_language);
  Export(env, exports, "native_speech_synthesizer_create", Js_native_speech_synthesizer_create);
  Export(env, exports, "native_speech_synthesizer_free", Js_native_speech_synthesizer_free);
  Export(env, exports, "native_speech_synthesizer_is_supported", Js_native_speech_synthesizer_is_supported);
  Export(env, exports, "native_speech_synthesizer_speak", Js_native_speech_synthesizer_speak);
  Export(env, exports, "native_speech_synthesizer_stop", Js_native_speech_synthesizer_stop);
  Export(env, exports, "native_speech_synthesizer_pause", Js_native_speech_synthesizer_pause);
  Export(env, exports, "native_speech_synthesizer_resume", Js_native_speech_synthesizer_resume);
  Export(env, exports, "native_speech_synthesizer_is_speaking", Js_native_speech_synthesizer_is_speaking);
  Export(env, exports, "native_speech_synthesizer_is_paused", Js_native_speech_synthesizer_is_paused);
  Export(env, exports, "native_speech_synthesizer_get_state", Js_native_speech_synthesizer_get_state);
  Export(env, exports, "native_speech_synthesizer_get_available_voices", Js_native_speech_synthesizer_get_available_voices);
  Export(env, exports, "native_speech_synthesizer_add_listener", Js_native_speech_synthesizer_add_listener);
  Export(env, exports, "native_speech_synthesizer_remove_listener", Js_native_speech_synthesizer_remove_listener);
}

}  // namespace nativeapi_js
