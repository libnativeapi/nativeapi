// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_biometric_auth_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_biometric_auth_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_biometric_auth_get_availability(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_biometric_auth_get_availability(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_biometric_auth_is_device_credential_available(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_biometric_auth_is_device_credential_available(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_biometric_auth_get_available_types(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_biometric_auth_get_available_types(); });
  Value value = Value::Array();
  if (result.values) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::Number(static_cast<double>(result.values[i])));
    }
  }
  native_biometric_type_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_biometric_auth_authenticate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  native_biometric_auth_options_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p1, arena));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  auto result = OnMainThread([&] { return native_biometric_auth_authenticate(p0, p1, +[](const native_biometric_auth_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_biometric_auth_cancel_authentication(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_biometric_auth_request_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_biometric_auth_cancel_authentication(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_biometric_auth_is_authentication_pending(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_biometric_auth_request_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_biometric_auth_is_authentication_pending(p0); });
  return Value::Bool(result).ToJs(env);
}

}  // namespace

void RegisterBiometricAuth(napi_env env, napi_value exports) {
  Export(env, exports, "native_biometric_auth_is_supported", Js_native_biometric_auth_is_supported);
  Export(env, exports, "native_biometric_auth_get_availability", Js_native_biometric_auth_get_availability);
  Export(env, exports, "native_biometric_auth_is_device_credential_available", Js_native_biometric_auth_is_device_credential_available);
  Export(env, exports, "native_biometric_auth_get_available_types", Js_native_biometric_auth_get_available_types);
  Export(env, exports, "native_biometric_auth_authenticate", Js_native_biometric_auth_authenticate);
  Export(env, exports, "native_biometric_auth_cancel_authentication", Js_native_biometric_auth_cancel_authentication);
  Export(env, exports, "native_biometric_auth_is_authentication_pending", Js_native_biometric_auth_is_authentication_pending);
}

}  // namespace nativeapi_js
