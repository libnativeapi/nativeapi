// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_permission_batch_result_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_permission_batch_result_free(self); });
  return Undefined(env);
}

napi_value Js_native_permission_batch_result_get_permissions(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_permission_batch_result_get_permissions(self); });
  Value value = Value::Array();
  if (result.values) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::Number(static_cast<double>(result.values[i])));
    }
  }
  native_permission_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_permission_batch_result_get_statuses(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_permission_batch_result_get_statuses(self); });
  Value value = Value::Array();
  if (result.values) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::Number(static_cast<double>(result.values[i])));
    }
  }
  native_permission_status_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_permission_batch_result_get_status_for(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_permission_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_permission_batch_result_get_status_for(self, p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_permission_batch_result_is_all_granted(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_permission_batch_result_is_all_granted(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_permission_batch_result_get_error_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_permission_batch_result_get_error_message(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_permission_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_permission_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_permission_manager_is_permission_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_permission_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_permission_manager_is_permission_supported(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_permission_manager_get_status(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_permission_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_permission_manager_get_status(p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_permission_manager_is_rationale_recommended(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_permission_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_permission_manager_is_rationale_recommended(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_permission_manager_request(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_permission_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_permission_manager_request(p0, +[](const native_permission_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_permission_manager_request_multiple(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  bool p0_is_array = false; if (napi_is_array(env, args[0], &p0_is_array) != napi_ok || !p0_is_array) { napi_throw_type_error(env, nullptr, "Expected array of PermissionRequestItem"); return nullptr; }
  uint32_t p0_len = 0; NATIVEAPI_CHECK(napi_get_array_length(env, args[0], &p0_len) == napi_ok);
  std::vector<native_permission_request_item_t> p0(p0_len);
  for (uint32_t i = 0; i < p0_len; ++i) { napi_value elem = nullptr; NATIVEAPI_CHECK(napi_get_element(env, args[0], i, &elem) == napi_ok && FromJs(env, elem, &p0[i], arena)); }
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_permission_manager_request_multiple(p0.empty() ? nullptr : p0.data(), p0.size(), +[](native_permission_batch_result_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::BigInt(arg0)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_permission_manager_open_app_settings_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &p0));
  OnMainThread([&] { return native_permission_manager_open_app_settings_async(+[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterPermissionManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_permission_batch_result_free", Js_native_permission_batch_result_free);
  Export(env, exports, "native_permission_batch_result_get_permissions", Js_native_permission_batch_result_get_permissions);
  Export(env, exports, "native_permission_batch_result_get_statuses", Js_native_permission_batch_result_get_statuses);
  Export(env, exports, "native_permission_batch_result_get_status_for", Js_native_permission_batch_result_get_status_for);
  Export(env, exports, "native_permission_batch_result_is_all_granted", Js_native_permission_batch_result_is_all_granted);
  Export(env, exports, "native_permission_batch_result_get_error_message", Js_native_permission_batch_result_get_error_message);
  Export(env, exports, "native_permission_manager_is_supported", Js_native_permission_manager_is_supported);
  Export(env, exports, "native_permission_manager_is_permission_supported", Js_native_permission_manager_is_permission_supported);
  Export(env, exports, "native_permission_manager_get_status", Js_native_permission_manager_get_status);
  Export(env, exports, "native_permission_manager_is_rationale_recommended", Js_native_permission_manager_is_rationale_recommended);
  Export(env, exports, "native_permission_manager_request", Js_native_permission_manager_request);
  Export(env, exports, "native_permission_manager_request_multiple", Js_native_permission_manager_request_multiple);
  Export(env, exports, "native_permission_manager_open_app_settings_async", Js_native_permission_manager_open_app_settings_async);
}

}  // namespace nativeapi_js
