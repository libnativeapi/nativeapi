// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_preferences_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_preferences_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_preferences_create_with_scope(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_preferences_create_with_scope(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_preferences_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_preferences_free(self); });
  return Undefined(env);
}

napi_value Js_native_preferences_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_preferences_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_preferences_set(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p1));
  auto result = OnMainThread([&] { return native_preferences_set(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_preferences_get(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p1));
  auto result = OnMainThread([&] { return native_preferences_get(self, p0, p1); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_preferences_get_optional(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_preferences_get_optional(self, p0); });
  Value value = Value::String(result);
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_preferences_remove(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_preferences_remove(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_preferences_clear(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_preferences_clear(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_preferences_contains(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_preferences_contains(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_preferences_get_keys(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_preferences_get_keys(self); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_preferences_get_size(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_preferences_get_size(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_preferences_get_all(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_preferences_get_all(self); });
  Value value = CopyStringMap(result);
  native_string_map_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_preferences_get_scope(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_preferences_get_scope(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

}  // namespace

void RegisterPreferences(napi_env env, napi_value exports) {
  Export(env, exports, "native_preferences_create", Js_native_preferences_create);
  Export(env, exports, "native_preferences_create_with_scope", Js_native_preferences_create_with_scope);
  Export(env, exports, "native_preferences_free", Js_native_preferences_free);
  Export(env, exports, "native_preferences_is_supported", Js_native_preferences_is_supported);
  Export(env, exports, "native_preferences_set", Js_native_preferences_set);
  Export(env, exports, "native_preferences_get", Js_native_preferences_get);
  Export(env, exports, "native_preferences_get_optional", Js_native_preferences_get_optional);
  Export(env, exports, "native_preferences_remove", Js_native_preferences_remove);
  Export(env, exports, "native_preferences_clear", Js_native_preferences_clear);
  Export(env, exports, "native_preferences_contains", Js_native_preferences_contains);
  Export(env, exports, "native_preferences_get_keys", Js_native_preferences_get_keys);
  Export(env, exports, "native_preferences_get_size", Js_native_preferences_get_size);
  Export(env, exports, "native_preferences_get_all", Js_native_preferences_get_all);
  Export(env, exports, "native_preferences_get_scope", Js_native_preferences_get_scope);
}

}  // namespace nativeapi_js
