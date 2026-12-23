// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_running_application_free(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  OnMainThread([&] { return native_running_application_free(self); });
  return Undefined(env);
}

napi_value Js_native_running_application_get_process_id(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_running_application_get_process_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_running_application_get_identifier(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_running_application_get_identifier(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_running_application_get_name(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_running_application_get_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_running_application_get_icon(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_running_application_get_icon(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_running_application_is_frontmost(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_running_application_is_frontmost(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_create(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_audio_capturer_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_audio_capturer_free(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  OnMainThread([&] { return native_audio_capturer_free(self); });
  return Undefined(env);
}

napi_value Js_native_audio_capturer_is_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_audio_capturer_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_application_capture_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_audio_capturer_is_application_capture_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_own_audio_exclusion_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_audio_capturer_is_own_audio_exclusion_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_get_running_applications(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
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

napi_value Js_native_audio_capturer_start(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  unsigned long p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  bool p1 = {};
  if (!GetBool(env, args[2], &p1)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_audio_capturer_start(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_pause(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_audio_capturer_pause(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_resume(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_audio_capturer_resume(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_stop(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_audio_capturer_stop(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_active(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_audio_capturer_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_is_paused(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_audio_capturer_is_paused(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_audio_capturer_add_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  Callback* callback = nullptr;
  if (!GetCallback(env, args[1], /*optional=*/false, &callback)) {
    return nullptr;
  }
  native_listener_id_t id = OnMainThread([&] { return native_audio_capturer_add_listener_async(self, +[](const native_audio_capture_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_audio_capturer_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_audio_capturer_remove_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  native_listener_id_t id = 0;
  if (!GetNumber(env, args[1], &id)) {
    return nullptr;
  }
  bool removed = OnMainThread([&] { return native_audio_capturer_remove_listener(self, id); });
  return Value::Bool(removed).ToJs(env);
}

}  // namespace

void RegisterAudioCapturer(napi_env env, napi_value exports) {
  Export(env, exports, "native_running_application_free", Js_native_running_application_free);
  Export(env, exports, "native_running_application_get_process_id", Js_native_running_application_get_process_id);
  Export(env, exports, "native_running_application_get_identifier", Js_native_running_application_get_identifier);
  Export(env, exports, "native_running_application_get_name", Js_native_running_application_get_name);
  Export(env, exports, "native_running_application_get_icon", Js_native_running_application_get_icon);
  Export(env, exports, "native_running_application_is_frontmost", Js_native_running_application_is_frontmost);
  Export(env, exports, "native_audio_capturer_create", Js_native_audio_capturer_create);
  Export(env, exports, "native_audio_capturer_free", Js_native_audio_capturer_free);
  Export(env, exports, "native_audio_capturer_is_supported", Js_native_audio_capturer_is_supported);
  Export(env, exports, "native_audio_capturer_is_application_capture_supported", Js_native_audio_capturer_is_application_capture_supported);
  Export(env, exports, "native_audio_capturer_is_own_audio_exclusion_supported", Js_native_audio_capturer_is_own_audio_exclusion_supported);
  Export(env, exports, "native_audio_capturer_get_running_applications", Js_native_audio_capturer_get_running_applications);
  Export(env, exports, "native_audio_capturer_start", Js_native_audio_capturer_start);
  Export(env, exports, "native_audio_capturer_pause", Js_native_audio_capturer_pause);
  Export(env, exports, "native_audio_capturer_resume", Js_native_audio_capturer_resume);
  Export(env, exports, "native_audio_capturer_stop", Js_native_audio_capturer_stop);
  Export(env, exports, "native_audio_capturer_is_active", Js_native_audio_capturer_is_active);
  Export(env, exports, "native_audio_capturer_is_paused", Js_native_audio_capturer_is_paused);
  Export(env, exports, "native_audio_capturer_add_listener", Js_native_audio_capturer_add_listener);
  Export(env, exports, "native_audio_capturer_remove_listener", Js_native_audio_capturer_remove_listener);
}

}  // namespace nativeapi_js
