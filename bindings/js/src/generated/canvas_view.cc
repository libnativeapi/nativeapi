// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_canvas_view_create(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_canvas_view_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_canvas_view_free(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_canvas_view_free(self); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_path(napi_env env, napi_callback_info info) {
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
  bool p0_is_array = false;
  if (napi_is_array(env, args[1], &p0_is_array) != napi_ok || !p0_is_array) {
    napi_throw_type_error(env, nullptr, "Expected array of PathCommand");
    return nullptr;
  }
  uint32_t p0_len = 0;
  if (napi_get_array_length(env, args[1], &p0_len) != napi_ok) {
    return nullptr;
  }
  std::vector<native_path_command_t> p0(p0_len);
  for (uint32_t i = 0; i < p0_len; ++i) {
    napi_value elem = nullptr;
    if (napi_get_element(env, args[1], i, &elem) != napi_ok || !FromJs(env, elem, &p0[i], arena)) {
      return nullptr;
    }
  }
  bool p1 = {};
  if (!GetBool(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_canvas_view_set_path(self, p0.empty() ? nullptr : p0.data(), p0.size(), p1); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_fill_color(napi_env env, napi_callback_info info) {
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
  native_color_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  OnMainThread([&] { return native_canvas_view_set_fill_color(self, p0); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_clear_fill(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_canvas_view_clear_fill(self); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_stroke(napi_env env, napi_callback_info info) {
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
  native_color_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  double p1 = {};
  if (!GetNumber(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_canvas_view_set_stroke(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_clear_stroke(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_canvas_view_clear_stroke(self); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_linear_gradient(napi_env env, napi_callback_info info) {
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
  native_point_t p1 = {};
  if (!FromJs(env, args[2], &p1, arena)) {
    return nullptr;
  }
  bool p2_is_array = false;
  if (napi_is_array(env, args[3], &p2_is_array) != napi_ok || !p2_is_array) {
    napi_throw_type_error(env, nullptr, "Expected array of GradientStop");
    return nullptr;
  }
  uint32_t p2_len = 0;
  if (napi_get_array_length(env, args[3], &p2_len) != napi_ok) {
    return nullptr;
  }
  std::vector<native_gradient_stop_t> p2(p2_len);
  for (uint32_t i = 0; i < p2_len; ++i) {
    napi_value elem = nullptr;
    if (napi_get_element(env, args[3], i, &elem) != napi_ok || !FromJs(env, elem, &p2[i], arena)) {
      return nullptr;
    }
  }
  OnMainThread([&] { return native_canvas_view_set_linear_gradient(self, p0, p1, p2.empty() ? nullptr : p2.data(), p2.size()); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_radial_gradient(napi_env env, napi_callback_info info) {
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
  double p1 = {};
  if (!GetNumber(env, args[2], &p1)) {
    return nullptr;
  }
  double p2 = {};
  if (!GetNumber(env, args[3], &p2)) {
    return nullptr;
  }
  bool p3_is_array = false;
  if (napi_is_array(env, args[4], &p3_is_array) != napi_ok || !p3_is_array) {
    napi_throw_type_error(env, nullptr, "Expected array of GradientStop");
    return nullptr;
  }
  uint32_t p3_len = 0;
  if (napi_get_array_length(env, args[4], &p3_len) != napi_ok) {
    return nullptr;
  }
  std::vector<native_gradient_stop_t> p3(p3_len);
  for (uint32_t i = 0; i < p3_len; ++i) {
    napi_value elem = nullptr;
    if (napi_get_element(env, args[4], i, &elem) != napi_ok || !FromJs(env, elem, &p3[i], arena)) {
      return nullptr;
    }
  }
  OnMainThread([&] { return native_canvas_view_set_radial_gradient(self, p0, p1, p2, p3.empty() ? nullptr : p3.data(), p3.size()); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_set_angular_gradient(napi_env env, napi_callback_info info) {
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
  double p1 = {};
  if (!GetNumber(env, args[2], &p1)) {
    return nullptr;
  }
  double p2 = {};
  if (!GetNumber(env, args[3], &p2)) {
    return nullptr;
  }
  bool p3_is_array = false;
  if (napi_is_array(env, args[4], &p3_is_array) != napi_ok || !p3_is_array) {
    napi_throw_type_error(env, nullptr, "Expected array of GradientStop");
    return nullptr;
  }
  uint32_t p3_len = 0;
  if (napi_get_array_length(env, args[4], &p3_len) != napi_ok) {
    return nullptr;
  }
  std::vector<native_gradient_stop_t> p3(p3_len);
  for (uint32_t i = 0; i < p3_len; ++i) {
    napi_value elem = nullptr;
    if (napi_get_element(env, args[4], i, &elem) != napi_ok || !FromJs(env, elem, &p3[i], arena)) {
      return nullptr;
    }
  }
  OnMainThread([&] { return native_canvas_view_set_angular_gradient(self, p0, p1, p2, p3.empty() ? nullptr : p3.data(), p3.size()); });
  return Undefined(env);
}

napi_value Js_native_canvas_view_clear_drawing(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_canvas_view_clear_drawing(self); });
  return Undefined(env);
}

}  // namespace

void RegisterCanvasView(napi_env env, napi_value exports) {
  Export(env, exports, "native_canvas_view_create", Js_native_canvas_view_create);
  Export(env, exports, "native_canvas_view_free", Js_native_canvas_view_free);
  Export(env, exports, "native_canvas_view_set_path", Js_native_canvas_view_set_path);
  Export(env, exports, "native_canvas_view_set_fill_color", Js_native_canvas_view_set_fill_color);
  Export(env, exports, "native_canvas_view_clear_fill", Js_native_canvas_view_clear_fill);
  Export(env, exports, "native_canvas_view_set_stroke", Js_native_canvas_view_set_stroke);
  Export(env, exports, "native_canvas_view_clear_stroke", Js_native_canvas_view_clear_stroke);
  Export(env, exports, "native_canvas_view_set_linear_gradient", Js_native_canvas_view_set_linear_gradient);
  Export(env, exports, "native_canvas_view_set_radial_gradient", Js_native_canvas_view_set_radial_gradient);
  Export(env, exports, "native_canvas_view_set_angular_gradient", Js_native_canvas_view_set_angular_gradient);
  Export(env, exports, "native_canvas_view_clear_drawing", Js_native_canvas_view_clear_drawing);
}

}  // namespace nativeapi_js
