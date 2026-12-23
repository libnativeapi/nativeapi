// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_taskbar_thumbnail_button_create(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  native_image_t p0 = {};
  if (!GetHandle(env, args[0], &p0)) {
    return nullptr;
  }
  const char* p1 = {};
  if (!GetString(env, args[1], arena, &p1)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_create(p0, p1); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_free(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_taskbar_thumbnail_button_free(self); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_get_id(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_get_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_set_icon(napi_env env, napi_callback_info info) {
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
  native_image_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_taskbar_thumbnail_button_set_icon(self, p0); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_get_icon(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_get_icon(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_set_tooltip(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_taskbar_thumbnail_button_set_tooltip(self, p0); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_get_tooltip(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_get_tooltip(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_set_enabled(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_taskbar_thumbnail_button_set_enabled(self, p0); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_is_enabled(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_is_enabled(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_set_visible(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_taskbar_thumbnail_button_set_visible(self, p0); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_is_visible(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_is_visible(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_set_interactive(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_taskbar_thumbnail_button_set_interactive(self, p0); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_is_interactive(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_is_interactive(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_set_has_background(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_taskbar_thumbnail_button_set_has_background(self, p0); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_has_background(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_has_background(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_set_dismiss_on_click(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_taskbar_thumbnail_button_set_dismiss_on_click(self, p0); });
  return Undefined(env);
}

napi_value Js_native_taskbar_thumbnail_button_is_dismiss_on_click(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_taskbar_thumbnail_button_is_dismiss_on_click(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_add_listener(napi_env env, napi_callback_info info) {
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
  native_listener_id_t id = OnMainThread([&] { return native_taskbar_thumbnail_button_add_listener_async(self, +[](const native_taskbar_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_taskbar_thumbnail_button_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_taskbar_thumbnail_button_remove_listener(napi_env env, napi_callback_info info) {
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
  bool removed = OnMainThread([&] { return native_taskbar_thumbnail_button_remove_listener(self, id); });
  return Value::Bool(removed).ToJs(env);
}

napi_value Js_native_window_taskbar_free(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_taskbar_free(self); });
  return Undefined(env);
}

napi_value Js_native_window_taskbar_is_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_taskbar_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_max_thumbnail_button_count(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_window_taskbar_get_max_thumbnail_button_count(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_taskbar_set_progress_state(napi_env env, napi_callback_info info) {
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
  native_taskbar_progress_state_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_set_progress_state(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_progress_state(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_get_progress_state(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_taskbar_set_progress_value(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_set_progress_value(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_progress_value(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_get_progress_value(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_taskbar_set_overlay_icon(napi_env env, napi_callback_info info) {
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
  native_image_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  const char* p1 = {};
  if (!GetString(env, args[2], arena, &p1)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_set_overlay_icon(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_overlay_icon(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_get_overlay_icon(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_overlay_icon_description(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_get_overlay_icon_description(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_window_taskbar_set_thumbnail(napi_env env, napi_callback_info info) {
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
  native_image_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_set_thumbnail(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_thumbnail(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_get_thumbnail(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_taskbar_reset_thumbnail(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_reset_thumbnail(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_add_thumbnail_button(napi_env env, napi_callback_info info) {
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
  native_taskbar_thumbnail_button_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_add_thumbnail_button(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_insert_thumbnail_button(napi_env env, napi_callback_info info) {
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
  unsigned long p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  native_taskbar_thumbnail_button_t p1 = {};
  if (!GetHandle(env, args[2], &p1)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_insert_thumbnail_button(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_remove_thumbnail_button(napi_env env, napi_callback_info info) {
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
  native_taskbar_thumbnail_button_t p0 = {};
  if (!GetHandle(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_remove_thumbnail_button(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_remove_thumbnail_button_by_id(napi_env env, napi_callback_info info) {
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
  native_taskbar_thumbnail_button_id_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_remove_thumbnail_button_by_id(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_remove_thumbnail_button_at(napi_env env, napi_callback_info info) {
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
  unsigned long p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_remove_thumbnail_button_at(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_clear_thumbnail_buttons(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_window_taskbar_clear_thumbnail_buttons(self); });
  return Undefined(env);
}

napi_value Js_native_window_taskbar_get_thumbnail_button_count(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_get_thumbnail_button_count(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_window_taskbar_get_thumbnail_button_at(napi_env env, napi_callback_info info) {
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
  unsigned long p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_get_thumbnail_button_at(self, p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_thumbnail_button_by_id(napi_env env, napi_callback_info info) {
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
  native_taskbar_thumbnail_button_id_t p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_get_thumbnail_button_by_id(self, p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_window_taskbar_get_all_thumbnail_buttons(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_get_all_thumbnail_buttons(self); });
  Value value = Value::Array();
  if (result.taskbar_thumbnail_buttons) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.taskbar_thumbnail_buttons[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_taskbar_thumbnail_button_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_window_taskbar_start_flashing(napi_env env, napi_callback_info info) {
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
  native_taskbar_flash_options_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_window_taskbar_start_flashing(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_stop_flashing(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_window_taskbar_stop_flashing(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_window_taskbar_add_listener(napi_env env, napi_callback_info info) {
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
  native_listener_id_t id = OnMainThread([&] { return native_window_taskbar_add_listener_async(self, +[](const native_taskbar_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_window_taskbar_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_window_taskbar_remove_listener(napi_env env, napi_callback_info info) {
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
  bool removed = OnMainThread([&] { return native_window_taskbar_remove_listener(self, id); });
  return Value::Bool(removed).ToJs(env);
}

}  // namespace

void RegisterWindowTaskbar(napi_env env, napi_value exports) {
  Export(env, exports, "native_taskbar_thumbnail_button_create", Js_native_taskbar_thumbnail_button_create);
  Export(env, exports, "native_taskbar_thumbnail_button_free", Js_native_taskbar_thumbnail_button_free);
  Export(env, exports, "native_taskbar_thumbnail_button_get_id", Js_native_taskbar_thumbnail_button_get_id);
  Export(env, exports, "native_taskbar_thumbnail_button_set_icon", Js_native_taskbar_thumbnail_button_set_icon);
  Export(env, exports, "native_taskbar_thumbnail_button_get_icon", Js_native_taskbar_thumbnail_button_get_icon);
  Export(env, exports, "native_taskbar_thumbnail_button_set_tooltip", Js_native_taskbar_thumbnail_button_set_tooltip);
  Export(env, exports, "native_taskbar_thumbnail_button_get_tooltip", Js_native_taskbar_thumbnail_button_get_tooltip);
  Export(env, exports, "native_taskbar_thumbnail_button_set_enabled", Js_native_taskbar_thumbnail_button_set_enabled);
  Export(env, exports, "native_taskbar_thumbnail_button_is_enabled", Js_native_taskbar_thumbnail_button_is_enabled);
  Export(env, exports, "native_taskbar_thumbnail_button_set_visible", Js_native_taskbar_thumbnail_button_set_visible);
  Export(env, exports, "native_taskbar_thumbnail_button_is_visible", Js_native_taskbar_thumbnail_button_is_visible);
  Export(env, exports, "native_taskbar_thumbnail_button_set_interactive", Js_native_taskbar_thumbnail_button_set_interactive);
  Export(env, exports, "native_taskbar_thumbnail_button_is_interactive", Js_native_taskbar_thumbnail_button_is_interactive);
  Export(env, exports, "native_taskbar_thumbnail_button_set_has_background", Js_native_taskbar_thumbnail_button_set_has_background);
  Export(env, exports, "native_taskbar_thumbnail_button_has_background", Js_native_taskbar_thumbnail_button_has_background);
  Export(env, exports, "native_taskbar_thumbnail_button_set_dismiss_on_click", Js_native_taskbar_thumbnail_button_set_dismiss_on_click);
  Export(env, exports, "native_taskbar_thumbnail_button_is_dismiss_on_click", Js_native_taskbar_thumbnail_button_is_dismiss_on_click);
  Export(env, exports, "native_taskbar_thumbnail_button_add_listener", Js_native_taskbar_thumbnail_button_add_listener);
  Export(env, exports, "native_taskbar_thumbnail_button_remove_listener", Js_native_taskbar_thumbnail_button_remove_listener);
  Export(env, exports, "native_window_taskbar_free", Js_native_window_taskbar_free);
  Export(env, exports, "native_window_taskbar_is_supported", Js_native_window_taskbar_is_supported);
  Export(env, exports, "native_window_taskbar_get_max_thumbnail_button_count", Js_native_window_taskbar_get_max_thumbnail_button_count);
  Export(env, exports, "native_window_taskbar_set_progress_state", Js_native_window_taskbar_set_progress_state);
  Export(env, exports, "native_window_taskbar_get_progress_state", Js_native_window_taskbar_get_progress_state);
  Export(env, exports, "native_window_taskbar_set_progress_value", Js_native_window_taskbar_set_progress_value);
  Export(env, exports, "native_window_taskbar_get_progress_value", Js_native_window_taskbar_get_progress_value);
  Export(env, exports, "native_window_taskbar_set_overlay_icon", Js_native_window_taskbar_set_overlay_icon);
  Export(env, exports, "native_window_taskbar_get_overlay_icon", Js_native_window_taskbar_get_overlay_icon);
  Export(env, exports, "native_window_taskbar_get_overlay_icon_description", Js_native_window_taskbar_get_overlay_icon_description);
  Export(env, exports, "native_window_taskbar_set_thumbnail", Js_native_window_taskbar_set_thumbnail);
  Export(env, exports, "native_window_taskbar_get_thumbnail", Js_native_window_taskbar_get_thumbnail);
  Export(env, exports, "native_window_taskbar_reset_thumbnail", Js_native_window_taskbar_reset_thumbnail);
  Export(env, exports, "native_window_taskbar_add_thumbnail_button", Js_native_window_taskbar_add_thumbnail_button);
  Export(env, exports, "native_window_taskbar_insert_thumbnail_button", Js_native_window_taskbar_insert_thumbnail_button);
  Export(env, exports, "native_window_taskbar_remove_thumbnail_button", Js_native_window_taskbar_remove_thumbnail_button);
  Export(env, exports, "native_window_taskbar_remove_thumbnail_button_by_id", Js_native_window_taskbar_remove_thumbnail_button_by_id);
  Export(env, exports, "native_window_taskbar_remove_thumbnail_button_at", Js_native_window_taskbar_remove_thumbnail_button_at);
  Export(env, exports, "native_window_taskbar_clear_thumbnail_buttons", Js_native_window_taskbar_clear_thumbnail_buttons);
  Export(env, exports, "native_window_taskbar_get_thumbnail_button_count", Js_native_window_taskbar_get_thumbnail_button_count);
  Export(env, exports, "native_window_taskbar_get_thumbnail_button_at", Js_native_window_taskbar_get_thumbnail_button_at);
  Export(env, exports, "native_window_taskbar_get_thumbnail_button_by_id", Js_native_window_taskbar_get_thumbnail_button_by_id);
  Export(env, exports, "native_window_taskbar_get_all_thumbnail_buttons", Js_native_window_taskbar_get_all_thumbnail_buttons);
  Export(env, exports, "native_window_taskbar_start_flashing", Js_native_window_taskbar_start_flashing);
  Export(env, exports, "native_window_taskbar_stop_flashing", Js_native_window_taskbar_stop_flashing);
  Export(env, exports, "native_window_taskbar_add_listener", Js_native_window_taskbar_add_listener);
  Export(env, exports, "native_window_taskbar_remove_listener", Js_native_window_taskbar_remove_listener);
}

}  // namespace nativeapi_js
