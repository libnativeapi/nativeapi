// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_http_client_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_http_client_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_http_client_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_http_client_free(self); });
  return Undefined(env);
}

napi_value Js_native_http_client_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_http_client_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_http_client_get_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_http_client_get_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_http_client_start(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  native_http_request_options_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[2], &p1, arena));
  auto result = OnMainThread([&] { return native_http_client_start(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_http_client_cancel(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_http_client_cancel(self); });
  return Undefined(env);
}

napi_value Js_native_http_client_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_http_client_is_active(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_http_client_get_url(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_http_client_get_url(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_http_client_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_http_client_add_listener_async(self, +[](const native_http_client_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_http_client_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_http_client_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[1], &id));
  return Value::Bool(OnMainThread([&] { return native_http_client_remove_listener(self, id); })).ToJs(env);
}

}  // namespace

void RegisterHttpClient(napi_env env, napi_value exports) {
  Export(env, exports, "native_http_client_create", Js_native_http_client_create);
  Export(env, exports, "native_http_client_free", Js_native_http_client_free);
  Export(env, exports, "native_http_client_is_supported", Js_native_http_client_is_supported);
  Export(env, exports, "native_http_client_get_id", Js_native_http_client_get_id);
  Export(env, exports, "native_http_client_start", Js_native_http_client_start);
  Export(env, exports, "native_http_client_cancel", Js_native_http_client_cancel);
  Export(env, exports, "native_http_client_is_active", Js_native_http_client_is_active);
  Export(env, exports, "native_http_client_get_url", Js_native_http_client_get_url);
  Export(env, exports, "native_http_client_add_listener", Js_native_http_client_add_listener);
  Export(env, exports, "native_http_client_remove_listener", Js_native_http_client_remove_listener);
}

}  // namespace nativeapi_js
