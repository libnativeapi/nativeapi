// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_canvas_view_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_canvas_view_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_canvas_view_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_canvas_view_free(self); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_is_antialiasing_control_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_canvas_view_is_antialiasing_control_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_canvas_view_set_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  bool p0_is_array = false; if (napi_is_array(env, args[1], &p0_is_array) != napi_ok || !p0_is_array) { napi_throw_type_error(env, nullptr, "Expected array of PathCommand"); return nullptr; }
  uint32_t p0_len = 0; NATIVEAPI_CHECK(napi_get_array_length(env, args[1], &p0_len) == napi_ok);
  std::vector<native_path_command_t> p0(p0_len);
  for (uint32_t i = 0; i < p0_len; ++i) { napi_value elem = nullptr; NATIVEAPI_CHECK(napi_get_element(env, args[1], i, &elem) == napi_ok && FromJs(env, elem, &p0[i], arena)); }
  bool p1 = {}; NATIVEAPI_CHECK(GetBool(env, args[2], &p1));
  OnMainThread([&] { return native_canvas_view_set_path(self, p0.empty() ? nullptr : p0.data(), p0.size(), p1); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_fill_color(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_color_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  OnMainThread([&] { return native_canvas_view_set_fill_color(self, p0); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_clear_fill(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_canvas_view_clear_fill(self); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_stroke(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_color_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[2], &p1));
  OnMainThread([&] { return native_canvas_view_set_stroke(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_stroke_style(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_color_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  native_canvas_stroke_style_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[2], &p1, arena));
  bool p2_is_array = false; if (napi_is_array(env, args[3], &p2_is_array) != napi_ok || !p2_is_array) { napi_throw_type_error(env, nullptr, "Expected array of StrokeDash"); return nullptr; }
  uint32_t p2_len = 0; NATIVEAPI_CHECK(napi_get_array_length(env, args[3], &p2_len) == napi_ok);
  std::vector<native_stroke_dash_t> p2(p2_len);
  for (uint32_t i = 0; i < p2_len; ++i) { napi_value elem = nullptr; NATIVEAPI_CHECK(napi_get_element(env, args[3], i, &elem) == napi_ok && FromJs(env, elem, &p2[i], arena)); }
  OnMainThread([&] { return native_canvas_view_set_stroke_style(self, p0, p1, p2.empty() ? nullptr : p2.data(), p2.size()); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_get_stroke_style(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_canvas_view_get_stroke_style(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_canvas_view_get_stroke_color(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_canvas_view_get_stroke_color(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_canvas_view_has_stroke(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_canvas_view_has_stroke(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_canvas_view_get_stroke_dash_count(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_canvas_view_get_stroke_dash_count(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_canvas_view_get_stroke_dash_at(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_canvas_view_get_stroke_dash_at(self, p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_canvas_view_clear_stroke(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_canvas_view_clear_stroke(self); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_linear_gradient(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_point_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  native_point_t p1 = {}; NATIVEAPI_CHECK(FromJs(env, args[2], &p1, arena));
  bool p2_is_array = false; if (napi_is_array(env, args[3], &p2_is_array) != napi_ok || !p2_is_array) { napi_throw_type_error(env, nullptr, "Expected array of GradientStop"); return nullptr; }
  uint32_t p2_len = 0; NATIVEAPI_CHECK(napi_get_array_length(env, args[3], &p2_len) == napi_ok);
  std::vector<native_gradient_stop_t> p2(p2_len);
  for (uint32_t i = 0; i < p2_len; ++i) { napi_value elem = nullptr; NATIVEAPI_CHECK(napi_get_element(env, args[3], i, &elem) == napi_ok && FromJs(env, elem, &p2[i], arena)); }
  OnMainThread([&] { return native_canvas_view_set_linear_gradient(self, p0, p1, p2.empty() ? nullptr : p2.data(), p2.size()); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_radial_gradient(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_point_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[2], &p1));
  double p2 = {}; NATIVEAPI_CHECK(GetNumber(env, args[3], &p2));
  bool p3_is_array = false; if (napi_is_array(env, args[4], &p3_is_array) != napi_ok || !p3_is_array) { napi_throw_type_error(env, nullptr, "Expected array of GradientStop"); return nullptr; }
  uint32_t p3_len = 0; NATIVEAPI_CHECK(napi_get_array_length(env, args[4], &p3_len) == napi_ok);
  std::vector<native_gradient_stop_t> p3(p3_len);
  for (uint32_t i = 0; i < p3_len; ++i) { napi_value elem = nullptr; NATIVEAPI_CHECK(napi_get_element(env, args[4], i, &elem) == napi_ok && FromJs(env, elem, &p3[i], arena)); }
  OnMainThread([&] { return native_canvas_view_set_radial_gradient(self, p0, p1, p2, p3.empty() ? nullptr : p3.data(), p3.size()); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_angular_gradient(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_point_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[1], &p0, arena));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[2], &p1));
  double p2 = {}; NATIVEAPI_CHECK(GetNumber(env, args[3], &p2));
  bool p3_is_array = false; if (napi_is_array(env, args[4], &p3_is_array) != napi_ok || !p3_is_array) { napi_throw_type_error(env, nullptr, "Expected array of GradientStop"); return nullptr; }
  uint32_t p3_len = 0; NATIVEAPI_CHECK(napi_get_array_length(env, args[4], &p3_len) == napi_ok);
  std::vector<native_gradient_stop_t> p3(p3_len);
  for (uint32_t i = 0; i < p3_len; ++i) { napi_value elem = nullptr; NATIVEAPI_CHECK(napi_get_element(env, args[4], i, &elem) == napi_ok && FromJs(env, elem, &p3[i], arena)); }
  OnMainThread([&] { return native_canvas_view_set_angular_gradient(self, p0, p1, p2, p3.empty() ? nullptr : p3.data(), p3.size()); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_antialiased(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_canvas_view_set_antialiased(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_canvas_view_is_antialiased(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_canvas_view_is_antialiased(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_canvas_view_clear_drawing(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_canvas_view_clear_drawing(self); });
  return Undefined(env);
}

}  // namespace

void RegisterCanvasView(napi_env env, napi_value exports) {
  Export(env, exports, "native_canvas_view_create", Js_native_canvas_view_create);
  Export(env, exports, "native_canvas_view_free", Js_native_canvas_view_free);
  Export(env, exports, "native_canvas_view_is_antialiasing_control_supported", Js_native_canvas_view_is_antialiasing_control_supported);
  Export(env, exports, "native_canvas_view_set_path", Js_native_canvas_view_set_path);
  Export(env, exports, "native_canvas_view_set_fill_color", Js_native_canvas_view_set_fill_color);
  Export(env, exports, "native_canvas_view_clear_fill", Js_native_canvas_view_clear_fill);
  Export(env, exports, "native_canvas_view_set_stroke", Js_native_canvas_view_set_stroke);
  Export(env, exports, "native_canvas_view_set_stroke_style", Js_native_canvas_view_set_stroke_style);
  Export(env, exports, "native_canvas_view_get_stroke_style", Js_native_canvas_view_get_stroke_style);
  Export(env, exports, "native_canvas_view_get_stroke_color", Js_native_canvas_view_get_stroke_color);
  Export(env, exports, "native_canvas_view_has_stroke", Js_native_canvas_view_has_stroke);
  Export(env, exports, "native_canvas_view_get_stroke_dash_count", Js_native_canvas_view_get_stroke_dash_count);
  Export(env, exports, "native_canvas_view_get_stroke_dash_at", Js_native_canvas_view_get_stroke_dash_at);
  Export(env, exports, "native_canvas_view_clear_stroke", Js_native_canvas_view_clear_stroke);
  Export(env, exports, "native_canvas_view_set_linear_gradient", Js_native_canvas_view_set_linear_gradient);
  Export(env, exports, "native_canvas_view_set_radial_gradient", Js_native_canvas_view_set_radial_gradient);
  Export(env, exports, "native_canvas_view_set_angular_gradient", Js_native_canvas_view_set_angular_gradient);
  Export(env, exports, "native_canvas_view_set_antialiased", Js_native_canvas_view_set_antialiased);
  Export(env, exports, "native_canvas_view_is_antialiased", Js_native_canvas_view_is_antialiased);
  Export(env, exports, "native_canvas_view_clear_drawing", Js_native_canvas_view_clear_drawing);
}

}  // namespace nativeapi_js
