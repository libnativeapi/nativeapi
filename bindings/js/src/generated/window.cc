// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_window_create(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_create_with_native_window(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  void* p0 = {};
  if (!GetPointer(env, args[0], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_create_with_native_window(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_free(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_free(self); });
  return Undefined(env);
}

napi_value Js_native_window_get_native_object(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_native_object(self); });
  return Value::BigInt(reinterpret_cast<uintptr_t>(result)).ToJs(env);
}

napi_value Js_native_window_is_close_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_close_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_close(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_close(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_id(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_get_native_number(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_native_number(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_get_content_view(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_content_view(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_focus(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_focus(self); });
  return Undefined(env);
}

napi_value Js_native_window_blur(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_blur(self); });
  return Undefined(env);
}

napi_value Js_native_window_is_focused(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_focused(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_current_modifiers(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_current_modifiers(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_is_caps_lock_on(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_caps_lock_on(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_save_focus(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_save_focus(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_clear_focus(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_clear_focus(self); });
  return Undefined(env);
}

napi_value Js_native_window_restore_focus(napi_env env, napi_callback_info info) {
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
  native_window_focus_id_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_restore_focus(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_discard_saved_focus(napi_env env, napi_callback_info info) {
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
  native_window_focus_id_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_discard_saved_focus(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_text_composing(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_text_composing(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_show(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_show(self); });
  return Undefined(env);
}

napi_value Js_native_window_show_inactive(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_show_inactive(self); });
  return Undefined(env);
}

napi_value Js_native_window_hide(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_hide(self); });
  return Undefined(env);
}

napi_value Js_native_window_is_visible(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_visible(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_occlusion_state(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_occlusion_state(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_is_occlusion_state_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_occlusion_state_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_maximize(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_maximize(self); });
  return Undefined(env);
}

napi_value Js_native_window_set_maximized_vertically(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_set_maximized_vertically(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_maximized_vertically(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_maximized_vertically(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_vertical_maximize_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_vertical_maximize_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_dock(napi_env env, napi_callback_info info) {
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
  native_window_dock_side_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  double p1 = {};
  if (!GetNumber(env, args[2], &p1)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_dock(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_undock(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_undock(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_dock_side(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_dock_side(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_is_docking_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_docking_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_unmaximize(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_unmaximize(self); });
  return Undefined(env);
}

napi_value Js_native_window_is_maximized(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_maximized(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_minimize(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_minimize(self); });
  return Undefined(env);
}

napi_value Js_native_window_restore(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_restore(self); });
  return Undefined(env);
}

napi_value Js_native_window_is_minimized(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_minimized(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_full_screen(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_full_screen(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_full_screen(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_full_screen(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_bounds(napi_env env, napi_callback_info info) {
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
  native_rectangle_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_set_bounds(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_animate_bounds(napi_env env, napi_callback_info info) {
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
  native_rectangle_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_animate_bounds(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_bounds_animation_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_bounds_animation_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_bounds(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_bounds(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_content_bounds(napi_env env, napi_callback_info info) {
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
  native_rectangle_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_set_content_bounds(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_content_bounds(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_content_bounds(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_client_to_screen(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_client_to_screen(self, p0); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_screen_to_client(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_screen_to_client(self, p0); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_get_frame_insets(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_frame_insets(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_size(napi_env env, napi_callback_info info) {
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
  bool p1 = {};
  if (!GetBool(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_set_size(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_window_get_size(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_content_size(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_content_size(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_content_size(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_content_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_minimum_size(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_minimum_size(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_minimum_size(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_minimum_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_maximum_size(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_maximum_size(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_maximum_size(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_maximum_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_aspect_ratio(napi_env env, napi_callback_info info) {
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
  double p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_set_aspect_ratio(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_aspect_ratio(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_aspect_ratio(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_set_resizable(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_resizable(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_resizable(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_resizable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_movable(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_movable(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_movable(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_movable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_minimizable(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_minimizable(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_minimizable(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_minimizable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_maximizable(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_maximizable(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_maximizable(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_maximizable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_full_screenable(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_full_screenable(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_full_screenable(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_full_screenable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_closable(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_closable(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_closable(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_closable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_window_control_buttons_visible(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_window_control_buttons_visible(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_window_control_buttons_visible(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_window_control_buttons_visible(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_always_on_top(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_always_on_top(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_always_on_top(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_always_on_top(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_level(napi_env env, napi_callback_info info) {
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
  native_window_level_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_level(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_level(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_level(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_set_always_on_bottom(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_always_on_bottom(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_always_on_bottom(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_always_on_bottom(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_parent_window(napi_env env, napi_callback_info info) {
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
  native_window_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_parent_window(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_parent_window(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_parent_window(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_set_non_activating(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_non_activating(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_non_activating(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_non_activating(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_light_dismiss(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_set_light_dismiss(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_light_dismiss(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_light_dismiss(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_position(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_position(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_position(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_position(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_center(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_center(self); });
  return Undefined(env);
}

napi_value Js_native_window_set_title(napi_env env, napi_callback_info info) {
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
  const char* p0 = {};
  if (!GetString(env, args[1], arena, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_set_title(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_title(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_title(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_title_bar_colors(napi_env env, napi_callback_info info) {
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
  native_color_t p1 = {};
  if (!FromJs(env, args[2], &p1, arena)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_title_bar_colors(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_reset_title_bar_colors(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_reset_title_bar_colors(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_frameless(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_set_frameless(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_frameless(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_frameless(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_title_bar_style(napi_env env, napi_callback_info info) {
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
  native_title_bar_style_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_set_title_bar_style(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_title_bar_style(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_title_bar_style(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_set_corner_preference(napi_env env, napi_callback_info info) {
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
  native_window_corner_preference_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_corner_preference(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_corner_preference(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_corner_preference(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_is_corner_preference_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_corner_preference_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_content_under_title_bar(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_set_content_under_title_bar(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_content_under_title_bar(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_content_under_title_bar(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_content_under_title_bar_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_content_under_title_bar_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_content_protection(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_set_content_protection(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_content_protected(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_content_protected(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_content_protection_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_content_protection_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_has_shadow(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_has_shadow(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_has_shadow(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_has_shadow(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_custom_shadow(napi_env env, napi_callback_info info) {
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
  native_window_shadow_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_custom_shadow(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_custom_shadow(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_custom_shadow(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_set_opacity(napi_env env, napi_callback_info info) {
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
  float p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_set_opacity(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_opacity(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_opacity(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_set_visual_effect(napi_env env, napi_callback_info info) {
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
  native_visual_effect_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_visual_effect(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_visual_effect(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_visual_effect(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_is_visual_effect_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  native_visual_effect_t p0 = {};
  if (!GetNumber(env, args[0], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_is_visual_effect_supported(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_brightness(napi_env env, napi_callback_info info) {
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
  native_brightness_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_brightness(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_brightness(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_brightness(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_is_brightness_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_brightness_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_status_bar_window(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_status_bar_window(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_shape(napi_env env, napi_callback_info info) {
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
  native_window_shape_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_shape(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_shaped(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_shaped(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_shape_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_shape_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_input_shape(napi_env env, napi_callback_info info) {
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
  native_window_shape_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_input_shape(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_input_shaped(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_input_shaped(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_input_shape_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_input_shape_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_background_color(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_background_color(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_get_background_color(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_background_color(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_set_visible_on_all_workspaces(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_visible_on_all_workspaces(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_visible_on_all_workspaces(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_visible_on_all_workspaces(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_visible_on_full_screen(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_set_visible_on_full_screen(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_visible_on_full_screen(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_visible_on_full_screen(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_visible_on_full_screen_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_visible_on_full_screen_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_grab_keyboard(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_grab_keyboard(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_ungrab_keyboard(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_ungrab_keyboard(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_keyboard_grabbed(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_keyboard_grabbed(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_keyboard_grab_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_keyboard_grab_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_visible_in_taskbar(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_visible_in_taskbar(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_visible_in_taskbar(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_visible_in_taskbar(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_taskbar(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_taskbar(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_set_ignore_mouse_events(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_set_ignore_mouse_events(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_ignore_mouse_events(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_ignore_mouse_events(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_mouse_move_forwarding_enabled(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_mouse_move_forwarding_enabled(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_mouse_move_forwarding_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_mouse_move_forwarding_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_focusable(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_set_focusable(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_is_focusable(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_is_focusable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_show_system_menu(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_show_system_menu(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_is_system_menu_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_system_menu_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_set_maximize_button_bounds(napi_env env, napi_callback_info info) {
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
  native_rectangle_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_set_maximize_button_bounds(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_get_maximize_button_bounds(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_get_maximize_button_bounds(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_window_is_maximize_button_bounds_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_is_maximize_button_bounds_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_perform_title_bar_double_click(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_perform_title_bar_double_click(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_start_dragging(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_start_dragging(self); });
  return Undefined(env);
}

napi_value Js_native_window_start_resizing(napi_env env, napi_callback_info info) {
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
  native_resize_edge_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_window_start_resizing(self, p0); });
  return Undefined(env);
}

napi_value Js_native_window_add_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  Callback* callback = nullptr;
  if (!GetCallback(env, args[1], /*optional=*/false, &callback)) {
    return nullptr;
  }
  native_listener_id_t id = OnMainThread([&] { return native_window_add_listener_async(self, +[](const native_window_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_window_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_window_remove_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  if (!GetHandle(env, args[0], &self)) {
    return nullptr;
  }
  native_listener_id_t id = 0;
  if (!GetNumber(env, args[1], &id)) {
    return nullptr;
  }
  bool removed = OnMainThread([&] { return native_window_remove_listener(self, id); });
  return Value::Bool(removed).ToJs(env);
}

}  // namespace

void RegisterWindow(napi_env env, napi_value exports) {
  Export(env, exports, "native_window_create", Js_native_window_create);
  Export(env, exports, "native_window_create_with_native_window", Js_native_window_create_with_native_window);
  Export(env, exports, "native_window_free", Js_native_window_free);
  Export(env, exports, "native_window_get_native_object", Js_native_window_get_native_object);
  Export(env, exports, "native_window_is_close_supported", Js_native_window_is_close_supported);
  Export(env, exports, "native_window_close", Js_native_window_close);
  Export(env, exports, "native_window_get_id", Js_native_window_get_id);
  Export(env, exports, "native_window_get_native_number", Js_native_window_get_native_number);
  Export(env, exports, "native_window_get_content_view", Js_native_window_get_content_view);
  Export(env, exports, "native_window_focus", Js_native_window_focus);
  Export(env, exports, "native_window_blur", Js_native_window_blur);
  Export(env, exports, "native_window_is_focused", Js_native_window_is_focused);
  Export(env, exports, "native_window_get_current_modifiers", Js_native_window_get_current_modifiers);
  Export(env, exports, "native_window_is_caps_lock_on", Js_native_window_is_caps_lock_on);
  Export(env, exports, "native_window_save_focus", Js_native_window_save_focus);
  Export(env, exports, "native_window_clear_focus", Js_native_window_clear_focus);
  Export(env, exports, "native_window_restore_focus", Js_native_window_restore_focus);
  Export(env, exports, "native_window_discard_saved_focus", Js_native_window_discard_saved_focus);
  Export(env, exports, "native_window_is_text_composing", Js_native_window_is_text_composing);
  Export(env, exports, "native_window_show", Js_native_window_show);
  Export(env, exports, "native_window_show_inactive", Js_native_window_show_inactive);
  Export(env, exports, "native_window_hide", Js_native_window_hide);
  Export(env, exports, "native_window_is_visible", Js_native_window_is_visible);
  Export(env, exports, "native_window_get_occlusion_state", Js_native_window_get_occlusion_state);
  Export(env, exports, "native_window_is_occlusion_state_supported", Js_native_window_is_occlusion_state_supported);
  Export(env, exports, "native_window_maximize", Js_native_window_maximize);
  Export(env, exports, "native_window_set_maximized_vertically", Js_native_window_set_maximized_vertically);
  Export(env, exports, "native_window_is_maximized_vertically", Js_native_window_is_maximized_vertically);
  Export(env, exports, "native_window_is_vertical_maximize_supported", Js_native_window_is_vertical_maximize_supported);
  Export(env, exports, "native_window_dock", Js_native_window_dock);
  Export(env, exports, "native_window_undock", Js_native_window_undock);
  Export(env, exports, "native_window_get_dock_side", Js_native_window_get_dock_side);
  Export(env, exports, "native_window_is_docking_supported", Js_native_window_is_docking_supported);
  Export(env, exports, "native_window_unmaximize", Js_native_window_unmaximize);
  Export(env, exports, "native_window_is_maximized", Js_native_window_is_maximized);
  Export(env, exports, "native_window_minimize", Js_native_window_minimize);
  Export(env, exports, "native_window_restore", Js_native_window_restore);
  Export(env, exports, "native_window_is_minimized", Js_native_window_is_minimized);
  Export(env, exports, "native_window_set_full_screen", Js_native_window_set_full_screen);
  Export(env, exports, "native_window_is_full_screen", Js_native_window_is_full_screen);
  Export(env, exports, "native_window_set_bounds", Js_native_window_set_bounds);
  Export(env, exports, "native_window_animate_bounds", Js_native_window_animate_bounds);
  Export(env, exports, "native_window_is_bounds_animation_supported", Js_native_window_is_bounds_animation_supported);
  Export(env, exports, "native_window_get_bounds", Js_native_window_get_bounds);
  Export(env, exports, "native_window_set_content_bounds", Js_native_window_set_content_bounds);
  Export(env, exports, "native_window_get_content_bounds", Js_native_window_get_content_bounds);
  Export(env, exports, "native_window_client_to_screen", Js_native_window_client_to_screen);
  Export(env, exports, "native_window_screen_to_client", Js_native_window_screen_to_client);
  Export(env, exports, "native_window_get_frame_insets", Js_native_window_get_frame_insets);
  Export(env, exports, "native_window_set_size", Js_native_window_set_size);
  Export(env, exports, "native_window_get_size", Js_native_window_get_size);
  Export(env, exports, "native_window_set_content_size", Js_native_window_set_content_size);
  Export(env, exports, "native_window_get_content_size", Js_native_window_get_content_size);
  Export(env, exports, "native_window_set_minimum_size", Js_native_window_set_minimum_size);
  Export(env, exports, "native_window_get_minimum_size", Js_native_window_get_minimum_size);
  Export(env, exports, "native_window_set_maximum_size", Js_native_window_set_maximum_size);
  Export(env, exports, "native_window_get_maximum_size", Js_native_window_get_maximum_size);
  Export(env, exports, "native_window_set_aspect_ratio", Js_native_window_set_aspect_ratio);
  Export(env, exports, "native_window_get_aspect_ratio", Js_native_window_get_aspect_ratio);
  Export(env, exports, "native_window_set_resizable", Js_native_window_set_resizable);
  Export(env, exports, "native_window_is_resizable", Js_native_window_is_resizable);
  Export(env, exports, "native_window_set_movable", Js_native_window_set_movable);
  Export(env, exports, "native_window_is_movable", Js_native_window_is_movable);
  Export(env, exports, "native_window_set_minimizable", Js_native_window_set_minimizable);
  Export(env, exports, "native_window_is_minimizable", Js_native_window_is_minimizable);
  Export(env, exports, "native_window_set_maximizable", Js_native_window_set_maximizable);
  Export(env, exports, "native_window_is_maximizable", Js_native_window_is_maximizable);
  Export(env, exports, "native_window_set_full_screenable", Js_native_window_set_full_screenable);
  Export(env, exports, "native_window_is_full_screenable", Js_native_window_is_full_screenable);
  Export(env, exports, "native_window_set_closable", Js_native_window_set_closable);
  Export(env, exports, "native_window_is_closable", Js_native_window_is_closable);
  Export(env, exports, "native_window_set_window_control_buttons_visible", Js_native_window_set_window_control_buttons_visible);
  Export(env, exports, "native_window_is_window_control_buttons_visible", Js_native_window_is_window_control_buttons_visible);
  Export(env, exports, "native_window_set_always_on_top", Js_native_window_set_always_on_top);
  Export(env, exports, "native_window_is_always_on_top", Js_native_window_is_always_on_top);
  Export(env, exports, "native_window_set_level", Js_native_window_set_level);
  Export(env, exports, "native_window_get_level", Js_native_window_get_level);
  Export(env, exports, "native_window_set_always_on_bottom", Js_native_window_set_always_on_bottom);
  Export(env, exports, "native_window_is_always_on_bottom", Js_native_window_is_always_on_bottom);
  Export(env, exports, "native_window_set_parent_window", Js_native_window_set_parent_window);
  Export(env, exports, "native_window_get_parent_window", Js_native_window_get_parent_window);
  Export(env, exports, "native_window_set_non_activating", Js_native_window_set_non_activating);
  Export(env, exports, "native_window_is_non_activating", Js_native_window_is_non_activating);
  Export(env, exports, "native_window_set_light_dismiss", Js_native_window_set_light_dismiss);
  Export(env, exports, "native_window_is_light_dismiss", Js_native_window_is_light_dismiss);
  Export(env, exports, "native_window_set_position", Js_native_window_set_position);
  Export(env, exports, "native_window_get_position", Js_native_window_get_position);
  Export(env, exports, "native_window_center", Js_native_window_center);
  Export(env, exports, "native_window_set_title", Js_native_window_set_title);
  Export(env, exports, "native_window_get_title", Js_native_window_get_title);
  Export(env, exports, "native_window_set_title_bar_colors", Js_native_window_set_title_bar_colors);
  Export(env, exports, "native_window_reset_title_bar_colors", Js_native_window_reset_title_bar_colors);
  Export(env, exports, "native_window_set_frameless", Js_native_window_set_frameless);
  Export(env, exports, "native_window_is_frameless", Js_native_window_is_frameless);
  Export(env, exports, "native_window_set_title_bar_style", Js_native_window_set_title_bar_style);
  Export(env, exports, "native_window_get_title_bar_style", Js_native_window_get_title_bar_style);
  Export(env, exports, "native_window_set_corner_preference", Js_native_window_set_corner_preference);
  Export(env, exports, "native_window_get_corner_preference", Js_native_window_get_corner_preference);
  Export(env, exports, "native_window_is_corner_preference_supported", Js_native_window_is_corner_preference_supported);
  Export(env, exports, "native_window_set_content_under_title_bar", Js_native_window_set_content_under_title_bar);
  Export(env, exports, "native_window_is_content_under_title_bar", Js_native_window_is_content_under_title_bar);
  Export(env, exports, "native_window_is_content_under_title_bar_supported", Js_native_window_is_content_under_title_bar_supported);
  Export(env, exports, "native_window_set_content_protection", Js_native_window_set_content_protection);
  Export(env, exports, "native_window_is_content_protected", Js_native_window_is_content_protected);
  Export(env, exports, "native_window_is_content_protection_supported", Js_native_window_is_content_protection_supported);
  Export(env, exports, "native_window_set_has_shadow", Js_native_window_set_has_shadow);
  Export(env, exports, "native_window_has_shadow", Js_native_window_has_shadow);
  Export(env, exports, "native_window_set_custom_shadow", Js_native_window_set_custom_shadow);
  Export(env, exports, "native_window_get_custom_shadow", Js_native_window_get_custom_shadow);
  Export(env, exports, "native_window_set_opacity", Js_native_window_set_opacity);
  Export(env, exports, "native_window_get_opacity", Js_native_window_get_opacity);
  Export(env, exports, "native_window_set_visual_effect", Js_native_window_set_visual_effect);
  Export(env, exports, "native_window_get_visual_effect", Js_native_window_get_visual_effect);
  Export(env, exports, "native_window_is_visual_effect_supported", Js_native_window_is_visual_effect_supported);
  Export(env, exports, "native_window_set_brightness", Js_native_window_set_brightness);
  Export(env, exports, "native_window_get_brightness", Js_native_window_get_brightness);
  Export(env, exports, "native_window_is_brightness_supported", Js_native_window_is_brightness_supported);
  Export(env, exports, "native_window_is_status_bar_window", Js_native_window_is_status_bar_window);
  Export(env, exports, "native_window_set_shape", Js_native_window_set_shape);
  Export(env, exports, "native_window_is_shaped", Js_native_window_is_shaped);
  Export(env, exports, "native_window_is_shape_supported", Js_native_window_is_shape_supported);
  Export(env, exports, "native_window_set_input_shape", Js_native_window_set_input_shape);
  Export(env, exports, "native_window_is_input_shaped", Js_native_window_is_input_shaped);
  Export(env, exports, "native_window_is_input_shape_supported", Js_native_window_is_input_shape_supported);
  Export(env, exports, "native_window_set_background_color", Js_native_window_set_background_color);
  Export(env, exports, "native_window_get_background_color", Js_native_window_get_background_color);
  Export(env, exports, "native_window_set_visible_on_all_workspaces", Js_native_window_set_visible_on_all_workspaces);
  Export(env, exports, "native_window_is_visible_on_all_workspaces", Js_native_window_is_visible_on_all_workspaces);
  Export(env, exports, "native_window_set_visible_on_full_screen", Js_native_window_set_visible_on_full_screen);
  Export(env, exports, "native_window_is_visible_on_full_screen", Js_native_window_is_visible_on_full_screen);
  Export(env, exports, "native_window_is_visible_on_full_screen_supported", Js_native_window_is_visible_on_full_screen_supported);
  Export(env, exports, "native_window_grab_keyboard", Js_native_window_grab_keyboard);
  Export(env, exports, "native_window_ungrab_keyboard", Js_native_window_ungrab_keyboard);
  Export(env, exports, "native_window_is_keyboard_grabbed", Js_native_window_is_keyboard_grabbed);
  Export(env, exports, "native_window_is_keyboard_grab_supported", Js_native_window_is_keyboard_grab_supported);
  Export(env, exports, "native_window_set_visible_in_taskbar", Js_native_window_set_visible_in_taskbar);
  Export(env, exports, "native_window_is_visible_in_taskbar", Js_native_window_is_visible_in_taskbar);
  Export(env, exports, "native_window_get_taskbar", Js_native_window_get_taskbar);
  Export(env, exports, "native_window_set_ignore_mouse_events", Js_native_window_set_ignore_mouse_events);
  Export(env, exports, "native_window_is_ignore_mouse_events", Js_native_window_is_ignore_mouse_events);
  Export(env, exports, "native_window_is_mouse_move_forwarding_enabled", Js_native_window_is_mouse_move_forwarding_enabled);
  Export(env, exports, "native_window_is_mouse_move_forwarding_supported", Js_native_window_is_mouse_move_forwarding_supported);
  Export(env, exports, "native_window_set_focusable", Js_native_window_set_focusable);
  Export(env, exports, "native_window_is_focusable", Js_native_window_is_focusable);
  Export(env, exports, "native_window_show_system_menu", Js_native_window_show_system_menu);
  Export(env, exports, "native_window_is_system_menu_supported", Js_native_window_is_system_menu_supported);
  Export(env, exports, "native_window_set_maximize_button_bounds", Js_native_window_set_maximize_button_bounds);
  Export(env, exports, "native_window_get_maximize_button_bounds", Js_native_window_get_maximize_button_bounds);
  Export(env, exports, "native_window_is_maximize_button_bounds_supported", Js_native_window_is_maximize_button_bounds_supported);
  Export(env, exports, "native_window_perform_title_bar_double_click", Js_native_window_perform_title_bar_double_click);
  Export(env, exports, "native_window_start_dragging", Js_native_window_start_dragging);
  Export(env, exports, "native_window_start_resizing", Js_native_window_start_resizing);
  Export(env, exports, "native_window_add_listener", Js_native_window_add_listener);
  Export(env, exports, "native_window_remove_listener", Js_native_window_remove_listener);
}

}  // namespace nativeapi_js
