// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_speech_recognizer_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_speech_recognizer_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_speech_recognizer_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_speech_recognizer_free(self); });
  return Undefined(env);
}

napi_value Js_native_speech_recognizer_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_speech_recognizer_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_recognizer_get_authorization_status(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_recognizer_get_authorization_status(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_speech_recognizer_request_authorization(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p0));
  OnMainThread([&] { return native_speech_recognizer_request_authorization(self, +[](const native_speech_authorization_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_speech_recognizer_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_speech_recognition_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  auto result = OnMainThread([&] { return native_speech_recognizer_start(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_recognizer_stop(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_speech_recognizer_stop(self); });
  return Undefined(env);
}

napi_value Js_native_speech_recognizer_cancel(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_speech_recognizer_cancel(self); });
  return Undefined(env);
}

napi_value Js_native_speech_recognizer_is_listening(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_recognizer_is_listening(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_speech_recognizer_get_transcript(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_recognizer_get_transcript(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_speech_recognizer_get_audio_level(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_speech_recognizer_get_audio_level(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_speech_recognizer_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_speech_recognizer_add_listener_async(self, +[](const native_speech_recognizer_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_speech_recognizer_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_speech_recognizer_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_speech_recognizer_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterSpeechRecognizer(napi_env env, napi_value exports) {
  Export(env, exports, "native_speech_recognizer_create", Js_native_speech_recognizer_create);
  Export(env, exports, "native_speech_recognizer_free", Js_native_speech_recognizer_free);
  Export(env, exports, "native_speech_recognizer_is_supported", Js_native_speech_recognizer_is_supported);
  Export(env, exports, "native_speech_recognizer_get_authorization_status", Js_native_speech_recognizer_get_authorization_status);
  Export(env, exports, "native_speech_recognizer_request_authorization", Js_native_speech_recognizer_request_authorization);
  Export(env, exports, "native_speech_recognizer_start", Js_native_speech_recognizer_start);
  Export(env, exports, "native_speech_recognizer_stop", Js_native_speech_recognizer_stop);
  Export(env, exports, "native_speech_recognizer_cancel", Js_native_speech_recognizer_cancel);
  Export(env, exports, "native_speech_recognizer_is_listening", Js_native_speech_recognizer_is_listening);
  Export(env, exports, "native_speech_recognizer_get_transcript", Js_native_speech_recognizer_get_transcript);
  Export(env, exports, "native_speech_recognizer_get_audio_level", Js_native_speech_recognizer_get_audio_level);
  Export(env, exports, "native_speech_recognizer_add_listener", Js_native_speech_recognizer_add_listener);
  Export(env, exports, "native_speech_recognizer_remove_listener", Js_native_speech_recognizer_remove_listener);
}

}  // namespace nativeapi_js
