// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_share_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_share_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_share_manager_share(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_share_content_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_share_manager_share(p0, +[](const native_share_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_share_manager_share_anchored(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_share_content_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  native_rectangle_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p1, arena));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_share_manager_share_anchored(p0, p1, +[](const native_share_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterShareManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_share_manager_is_supported", Js_native_share_manager_is_supported);
  Export(env, exports, "native_share_manager_share", Js_native_share_manager_share);
  Export(env, exports, "native_share_manager_share_anchored", Js_native_share_manager_share_anchored);
}

}  // namespace nativeapi_js
