// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_in_app_review_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_in_app_review_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_in_app_review_request_review(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &p0));
  OnMainThread([&] { return native_in_app_review_request_review(+[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_in_app_review_open_store_listing(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_in_app_review_open_store_listing(p0, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterInAppReview(napi_env env, napi_value exports) {
  Export(env, exports, "native_in_app_review_is_supported", Js_native_in_app_review_is_supported);
  Export(env, exports, "native_in_app_review_request_review", Js_native_in_app_review_request_review);
  Export(env, exports, "native_in_app_review_open_store_listing", Js_native_in_app_review_open_store_listing);
}

}  // namespace nativeapi_js
