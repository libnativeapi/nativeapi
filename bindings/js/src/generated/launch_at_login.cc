// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_launch_at_login_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_launch_at_login_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_launch_at_login_create_with_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_launch_at_login_create_with_id(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_launch_at_login_create_with_id_and_display_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  auto result = OnMainThread([&] { return native_launch_at_login_create_with_id_and_display_name(p0, p1); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_launch_at_login_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_launch_at_login_free(self); });
  return Undefined(env);
}

napi_value Js_native_launch_at_login_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_launch_at_login_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_launch_at_login_get_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_launch_at_login_get_id(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_launch_at_login_get_display_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_launch_at_login_get_display_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_launch_at_login_set_display_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_launch_at_login_set_display_name(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_launch_at_login_set_program(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  native_string_list_t p1 = {}; NATIVEAPI_CHECK(GetStringList(env, args[2], arena, &p1));
  auto result = OnMainThread([&] { return native_launch_at_login_set_program(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_launch_at_login_get_executable_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_launch_at_login_get_executable_path(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_launch_at_login_get_arguments(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_launch_at_login_get_arguments(self); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_launch_at_login_enable(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_launch_at_login_enable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_launch_at_login_disable(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_launch_at_login_disable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_launch_at_login_is_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_launch_at_login_is_enabled(self); });
  return Value::Bool(result).ToJs(env);
}

}  // namespace

void RegisterLaunchAtLogin(napi_env env, napi_value exports) {
  Export(env, exports, "native_launch_at_login_create", Js_native_launch_at_login_create);
  Export(env, exports, "native_launch_at_login_create_with_id", Js_native_launch_at_login_create_with_id);
  Export(env, exports, "native_launch_at_login_create_with_id_and_display_name", Js_native_launch_at_login_create_with_id_and_display_name);
  Export(env, exports, "native_launch_at_login_free", Js_native_launch_at_login_free);
  Export(env, exports, "native_launch_at_login_is_supported", Js_native_launch_at_login_is_supported);
  Export(env, exports, "native_launch_at_login_get_id", Js_native_launch_at_login_get_id);
  Export(env, exports, "native_launch_at_login_get_display_name", Js_native_launch_at_login_get_display_name);
  Export(env, exports, "native_launch_at_login_set_display_name", Js_native_launch_at_login_set_display_name);
  Export(env, exports, "native_launch_at_login_set_program", Js_native_launch_at_login_set_program);
  Export(env, exports, "native_launch_at_login_get_executable_path", Js_native_launch_at_login_get_executable_path);
  Export(env, exports, "native_launch_at_login_get_arguments", Js_native_launch_at_login_get_arguments);
  Export(env, exports, "native_launch_at_login_enable", Js_native_launch_at_login_enable);
  Export(env, exports, "native_launch_at_login_disable", Js_native_launch_at_login_disable);
  Export(env, exports, "native_launch_at_login_is_enabled", Js_native_launch_at_login_is_enabled);
}

}  // namespace nativeapi_js
