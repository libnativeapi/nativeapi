// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_url_opener_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_url_opener_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_url_opener_can_open(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_url_opener_can_open(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_url_opener_open(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_url_opener_open(p0); });
  Value value = ToValue(result);
  native_url_open_result_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_url_opener_open_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_url_opener_open_async(p0, +[](const native_url_open_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterUrlOpener(napi_env env, napi_value exports) {
  Export(env, exports, "native_url_opener_is_supported", Js_native_url_opener_is_supported);
  Export(env, exports, "native_url_opener_can_open", Js_native_url_opener_can_open);
  Export(env, exports, "native_url_opener_open", Js_native_url_opener_open);
  Export(env, exports, "native_url_opener_open_async", Js_native_url_opener_open_async);
}

}  // namespace nativeapi_js
