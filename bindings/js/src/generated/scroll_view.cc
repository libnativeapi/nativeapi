// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_scroll_view_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_scroll_view_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_scroll_view_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_scroll_view_free(self); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_content_view(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_scroll_view_get_content_view(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_scroll_view_set_content_size(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_size_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  OnMainThread([&] { return native_scroll_view_set_content_size(self, p0); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_content_size(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_scroll_view_get_content_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_scroll_view_set_scroll_axes(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  bool p1 = {}; NATIVEAPI_CHECK(GetBool(env, args[2], &p1));
  OnMainThread([&] { return native_scroll_view_set_scroll_axes(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_is_horizontal_scroll_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_scroll_view_is_horizontal_scroll_enabled(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_scroll_view_is_vertical_scroll_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_scroll_view_is_vertical_scroll_enabled(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_scroll_view_set_shows_scroll_indicators(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  OnMainThread([&] { return native_scroll_view_set_shows_scroll_indicators(self, p0); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_shows_scroll_indicators(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_scroll_view_get_shows_scroll_indicators(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_scroll_view_set_scroll_offset(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_point_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  bool p1 = {}; NATIVEAPI_CHECK(GetBool(env, args[2], &p1));
  OnMainThread([&] { return native_scroll_view_set_scroll_offset(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_scroll_view_get_scroll_offset(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_scroll_view_get_scroll_offset(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_scroll_view_set_scrolled_handler(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], true, &p0));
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
