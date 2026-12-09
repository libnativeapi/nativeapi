// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_scroll_view_create(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_scroll_view_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_scroll_view_free(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  OnMainThread([&] { return native_scroll_view_free(self); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_content_view(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_scroll_view_get_content_view(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_scroll_view_set_content_size(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  native_size_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  OnMainThread([&] { return native_scroll_view_set_content_size(self, p0); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_content_size(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_scroll_view_get_content_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_scroll_view_set_scroll_axes(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  bool p0 = {};
  if (!GetBool(env, args[1], &p0)) {
    return nullptr;
  }
  bool p1 = {};
  if (!GetBool(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_scroll_view_set_scroll_axes(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_is_horizontal_scroll_enabled(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_scroll_view_is_horizontal_scroll_enabled(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_scroll_view_is_vertical_scroll_enabled(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_scroll_view_is_vertical_scroll_enabled(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_scroll_view_set_shows_scroll_indicators(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  bool p0 = {};
  if (!GetBool(env, args[1], &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_scroll_view_set_shows_scroll_indicators(self, p0); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_shows_scroll_indicators(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_scroll_view_get_shows_scroll_indicators(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_scroll_view_set_scroll_offset(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  native_point_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  bool p1 = {};
  if (!GetBool(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_scroll_view_set_scroll_offset(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_scroll_offset(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_scroll_view_get_scroll_offset(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_scroll_view_set_scrolled_handler(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  Callback* p0 = nullptr;
  if (!GetCallback(env, args[1], /*optional=*/true, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_scroll_view_set_scrolled_handler(self, p0 ? +[](double arg0, double arg1, void* user_data) { Callback::Dispatch(user_data, {Value::Number(static_cast<double>(arg0)), Value::Number(static_cast<double>(arg1))}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterScrollView(napi_env env, napi_value exports) {
  Export(env, exports, "native_scroll_view_create", Js_native_scroll_view_create);
  Export(env, exports, "native_scroll_view_free", Js_native_scroll_view_free);
  Export(env, exports, "native_scroll_view_get_content_view", Js_native_scroll_view_get_content_view);
  Export(env, exports, "native_scroll_view_set_content_size", Js_native_scroll_view_set_content_size);
  Export(env, exports, "native_scroll_view_get_content_size", Js_native_scroll_view_get_content_size);
  Export(env, exports, "native_scroll_view_set_scroll_axes", Js_native_scroll_view_set_scroll_axes);
  Export(env, exports, "native_scroll_view_is_horizontal_scroll_enabled", Js_native_scroll_view_is_horizontal_scroll_enabled);
  Export(env, exports, "native_scroll_view_is_vertical_scroll_enabled", Js_native_scroll_view_is_vertical_scroll_enabled);
  Export(env, exports, "native_scroll_view_set_shows_scroll_indicators", Js_native_scroll_view_set_shows_scroll_indicators);
  Export(env, exports, "native_scroll_view_get_shows_scroll_indicators", Js_native_scroll_view_get_shows_scroll_indicators);
  Export(env, exports, "native_scroll_view_set_scroll_offset", Js_native_scroll_view_set_scroll_offset);
  Export(env, exports, "native_scroll_view_get_scroll_offset", Js_native_scroll_view_get_scroll_offset);
  Export(env, exports, "native_scroll_view_set_scrolled_handler", Js_native_scroll_view_set_scrolled_handler);
}

}  // namespace nativeapi_js
