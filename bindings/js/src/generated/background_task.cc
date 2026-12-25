// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_background_task_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_background_task_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_background_task_manager_begin_task(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  auto result = OnMainThread([&] { return native_background_task_manager_begin_task(p0, +[](void* user_data) { Callback::Dispatch(user_data, {}); }, p1, &Callback::ReleaseUserData); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_background_task_manager_end_task(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_background_task_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_background_task_manager_end_task(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_background_task_manager_get_remaining_time_ms(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_background_task_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_background_task_manager_get_remaining_time_ms(p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

}  // namespace

void RegisterBackgroundTask(napi_env env, napi_value exports) {
  Export(env, exports, "native_background_task_manager_is_supported", Js_native_background_task_manager_is_supported);
  Export(env, exports, "native_background_task_manager_begin_task", Js_native_background_task_manager_begin_task);
  Export(env, exports, "native_background_task_manager_end_task", Js_native_background_task_manager_end_task);
  Export(env, exports, "native_background_task_manager_get_remaining_time_ms", Js_native_background_task_manager_get_remaining_time_ms);
}

}  // namespace nativeapi_js
