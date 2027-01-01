// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_file_lock_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_file_lock_create(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_file_lock_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_file_lock_free(self); });
  return Undefined(env);
}

napi_value Js_native_file_lock_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_lock_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_lock_get_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_lock_get_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_file_lock_get_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_lock_get_path(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_lock_lock(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_lock_lock(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_lock_try_lock(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_lock_try_lock(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_lock_unlock(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_lock_unlock(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_lock_is_locked(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_lock_is_locked(self); });
  return Value::Bool(result).ToJs(env);
}

}  // namespace

void RegisterFileLock(napi_env env, napi_value exports) {
  Export(env, exports, "native_file_lock_create", Js_native_file_lock_create);
  Export(env, exports, "native_file_lock_free", Js_native_file_lock_free);
  Export(env, exports, "native_file_lock_is_supported", Js_native_file_lock_is_supported);
  Export(env, exports, "native_file_lock_get_id", Js_native_file_lock_get_id);
  Export(env, exports, "native_file_lock_get_path", Js_native_file_lock_get_path);
  Export(env, exports, "native_file_lock_lock", Js_native_file_lock_lock);
  Export(env, exports, "native_file_lock_try_lock", Js_native_file_lock_try_lock);
  Export(env, exports, "native_file_lock_unlock", Js_native_file_lock_unlock);
  Export(env, exports, "native_file_lock_is_locked", Js_native_file_lock_is_locked);
}

}  // namespace nativeapi_js
