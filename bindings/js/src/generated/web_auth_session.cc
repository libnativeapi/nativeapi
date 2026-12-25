// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_web_auth_session_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  auto result = OnMainThread([&] { return native_web_auth_session_create(p0, p1); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_web_auth_session_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_web_auth_session_free(self); });
  return Undefined(env);
}

napi_value Js_native_web_auth_session_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_web_auth_session_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_web_auth_session_is_ephemeral_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_web_auth_session_is_ephemeral_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_web_auth_session_get_auth_url(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_web_auth_session_get_auth_url(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_web_auth_session_get_callback_scheme(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_web_auth_session_get_callback_scheme(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_web_auth_session_set_callback_https_target(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p1));
  OnMainThread([&] { return native_web_auth_session_set_callback_https_target(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_web_auth_session_get_callback_https_host(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_web_auth_session_get_callback_https_host(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_web_auth_session_get_callback_https_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_web_auth_session_get_callback_https_path(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_web_auth_session_set_prefers_ephemeral(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  OnMainThread([&] { return native_web_auth_session_set_prefers_ephemeral(self, p0); });
  return Undefined(env);
}

napi_value Js_native_web_auth_session_is_prefers_ephemeral(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_web_auth_session_is_prefers_ephemeral(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_web_auth_session_set_parent_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[1], &p0));
  OnMainThread([&] { return native_web_auth_session_set_parent_window(self, p0); });
  return Undefined(env);
}

napi_value Js_native_web_auth_session_get_parent_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_web_auth_session_get_parent_window(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_web_auth_session_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_web_auth_session_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_web_auth_session_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p0));
  auto result = OnMainThread([&] { return native_web_auth_session_start(self, +[](const native_web_auth_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_web_auth_session_cancel(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_web_auth_session_cancel(self); });
  return Undefined(env);
}

}  // namespace

void RegisterWebAuthSession(napi_env env, napi_value exports) {
  Export(env, exports, "native_web_auth_session_create", Js_native_web_auth_session_create);
  Export(env, exports, "native_web_auth_session_free", Js_native_web_auth_session_free);
  Export(env, exports, "native_web_auth_session_is_supported", Js_native_web_auth_session_is_supported);
  Export(env, exports, "native_web_auth_session_is_ephemeral_supported", Js_native_web_auth_session_is_ephemeral_supported);
  Export(env, exports, "native_web_auth_session_get_auth_url", Js_native_web_auth_session_get_auth_url);
  Export(env, exports, "native_web_auth_session_get_callback_scheme", Js_native_web_auth_session_get_callback_scheme);
  Export(env, exports, "native_web_auth_session_set_callback_https_target", Js_native_web_auth_session_set_callback_https_target);
  Export(env, exports, "native_web_auth_session_get_callback_https_host", Js_native_web_auth_session_get_callback_https_host);
  Export(env, exports, "native_web_auth_session_get_callback_https_path", Js_native_web_auth_session_get_callback_https_path);
  Export(env, exports, "native_web_auth_session_set_prefers_ephemeral", Js_native_web_auth_session_set_prefers_ephemeral);
  Export(env, exports, "native_web_auth_session_is_prefers_ephemeral", Js_native_web_auth_session_is_prefers_ephemeral);
  Export(env, exports, "native_web_auth_session_set_parent_window", Js_native_web_auth_session_set_parent_window);
  Export(env, exports, "native_web_auth_session_get_parent_window", Js_native_web_auth_session_get_parent_window);
  Export(env, exports, "native_web_auth_session_is_active", Js_native_web_auth_session_is_active);
  Export(env, exports, "native_web_auth_session_start", Js_native_web_auth_session_start);
  Export(env, exports, "native_web_auth_session_cancel", Js_native_web_auth_session_cancel);
}

}  // namespace nativeapi_js
