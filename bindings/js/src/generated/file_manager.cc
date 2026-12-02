// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_file_manager_is_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_file_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_reveal(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  const char* p0 = {};
  if (!GetString(env, args[0], arena, &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_file_manager_reveal(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_open_path(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  const char* p0 = {};
  if (!GetString(env, args[0], arena, &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_file_manager_open_path(p0); });
  return Value::Bool(result).ToJs(env);
}

}  // namespace

void RegisterFileManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_file_manager_is_supported", Js_native_file_manager_is_supported);
  Export(env, exports, "native_file_manager_reveal", Js_native_file_manager_reveal);
  Export(env, exports, "native_file_manager_open_path", Js_native_file_manager_open_path);
}

}  // namespace nativeapi_js
