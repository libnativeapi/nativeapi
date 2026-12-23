// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_clipboard_is_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_is_change_monitoring_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_is_change_monitoring_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_read(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  Callback* p0 = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_read(+[](bool arg0, const native_clipboard_data_t* arg1, native_event_delivery_t delivery, void* user_data) { if (arg1 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {Value::Bool(arg0), ToValue((*arg1))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_read_text(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  Callback* p0 = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_read_text(+[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_read_html(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  Callback* p0 = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_read_html(+[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_read_rtf(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  Callback* p0 = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_read_rtf(+[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_read_image(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  Callback* p0 = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_read_image(+[](bool arg0, native_image_t arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::BigInt(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_read_file_paths(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  Callback* p0 = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_read_file_paths(+[](bool arg0, const native_string_list_t* arg1, native_event_delivery_t delivery, void* user_data) { if (arg1 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {Value::Bool(arg0), CopyStringList((*arg1))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_read_format_base64(napi_env env, napi_callback_info info) {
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
  Callback* p1 = nullptr;
  if (!GetCallback(env, args[1], /*optional=*/false, &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_read_format_base64(p0, +[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_write(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  native_clipboard_data_t p0 = {};
  if (!FromJs(env, args[0], &p0, arena)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_clipboard_write(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_write_text(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_write_text(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_write_async(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  native_clipboard_data_t p0 = {};
  if (!FromJs(env, args[0], &p0, arena)) {
    return nullptr;
  }
  Callback* p1 = nullptr;
  if (!GetCallback(env, args[1], /*optional=*/false, &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_write_async(p0, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_write_text_async(napi_env env, napi_callback_info info) {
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
  Callback* p1 = nullptr;
  if (!GetCallback(env, args[1], /*optional=*/false, &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_write_text_async(p0, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_write_html(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_write_html(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_write_rtf(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_write_rtf(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_write_image(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_write_image(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_write_file_paths(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  native_string_list_t p0 = {};
  if (!GetStringList(env, args[0], arena, &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_clipboard_write_file_paths(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_write_format_base64(napi_env env, napi_callback_info info) {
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
  const char* p1 = {};
  if (!GetString(env, args[1], arena, &p1)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_clipboard_write_format_base64(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_clear(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_clear(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_get_change_count(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_get_change_count(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_clipboard_is_concealed(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_is_concealed(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_has_text(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_has_text(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_has_html(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_has_html(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_has_rtf(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_has_rtf(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_has_image(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_has_image(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_has_file_paths(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_has_file_paths(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_has_format(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_has_format(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_is_monitoring(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_is_monitoring(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_add_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  Callback* callback = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &callback)) {
    return nullptr;
  }
  native_listener_id_t id = OnMainThread([&] { return native_clipboard_add_listener_async(+[](const native_clipboard_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_clipboard_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_clipboard_remove_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  native_listener_id_t id = 0;
  if (!GetNumber(env, args[0], &id)) {
    return nullptr;
  }
  bool removed = OnMainThread([&] { return native_clipboard_remove_listener(id); });
  return Value::Bool(removed).ToJs(env);
}

napi_value Js_native_clipboard_scope_free(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_clipboard_scope_free(self); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_is_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_scope_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_create_unique(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_clipboard_scope_create_unique(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_from_name(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_from_name(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_get_name(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_get_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_clipboard_scope_is_unique(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_is_unique(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_is_released(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_is_released(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_release(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_clipboard_scope_release(self); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_read(napi_env env, napi_callback_info info) {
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
  if (!GetCallback(env, args[1], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_scope_read(self, +[](bool arg0, const native_clipboard_data_t* arg1, native_event_delivery_t delivery, void* user_data) { if (arg1 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {Value::Bool(arg0), ToValue((*arg1))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_read_text(napi_env env, napi_callback_info info) {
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
  if (!GetCallback(env, args[1], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_scope_read_text(self, +[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_read_html(napi_env env, napi_callback_info info) {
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
  if (!GetCallback(env, args[1], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_scope_read_html(self, +[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_read_rtf(napi_env env, napi_callback_info info) {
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
  if (!GetCallback(env, args[1], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_scope_read_rtf(self, +[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_read_image(napi_env env, napi_callback_info info) {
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
  if (!GetCallback(env, args[1], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_scope_read_image(self, +[](bool arg0, native_image_t arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::BigInt(arg1)}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_read_file_paths(napi_env env, napi_callback_info info) {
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
  if (!GetCallback(env, args[1], /*optional=*/false, &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_scope_read_file_paths(self, +[](bool arg0, const native_string_list_t* arg1, native_event_delivery_t delivery, void* user_data) { if (arg1 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {Value::Bool(arg0), CopyStringList((*arg1))}, delivery); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_read_format_base64(napi_env env, napi_callback_info info) {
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
  Callback* p1 = nullptr;
  if (!GetCallback(env, args[2], /*optional=*/false, &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_clipboard_scope_read_format_base64(self, p0, +[](bool arg0, const char* arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::String(arg1)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_clipboard_scope_write(napi_env env, napi_callback_info info) {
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
  native_clipboard_data_t p0 = {};
  if (!FromJs(env, args[1], &p0, arena)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_clipboard_scope_write(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_write_text(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_write_text(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_write_html(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_write_html(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_write_rtf(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_write_rtf(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_write_image(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_write_image(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_write_file_paths(napi_env env, napi_callback_info info) {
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
  native_string_list_t p0 = {};
  if (!GetStringList(env, args[1], arena, &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_clipboard_scope_write_file_paths(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_write_format_base64(napi_env env, napi_callback_info info) {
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
  const char* p1 = {};
  if (!GetString(env, args[2], arena, &p1)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_clipboard_scope_write_format_base64(self, p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_clear(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_clear(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_get_change_count(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_get_change_count(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_clipboard_scope_is_concealed(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_is_concealed(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_has_text(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_has_text(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_has_html(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_has_html(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_has_rtf(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_has_rtf(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_has_image(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_has_image(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_has_file_paths(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_has_file_paths(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_has_format(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_has_format(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_is_monitoring(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_clipboard_scope_is_monitoring(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_clipboard_scope_add_listener(napi_env env, napi_callback_info info) {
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
  native_listener_id_t id = OnMainThread([&] { return native_clipboard_scope_add_listener_async(self, +[](const native_clipboard_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_clipboard_scope_remove_listener(self, id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_clipboard_scope_remove_listener(napi_env env, napi_callback_info info) {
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
  bool removed = OnMainThread([&] { return native_clipboard_scope_remove_listener(self, id); });
  return Value::Bool(removed).ToJs(env);
}

}  // namespace

void RegisterClipboard(napi_env env, napi_value exports) {
  Export(env, exports, "native_clipboard_is_supported", Js_native_clipboard_is_supported);
  Export(env, exports, "native_clipboard_is_change_monitoring_supported", Js_native_clipboard_is_change_monitoring_supported);
  Export(env, exports, "native_clipboard_read", Js_native_clipboard_read);
  Export(env, exports, "native_clipboard_read_text", Js_native_clipboard_read_text);
  Export(env, exports, "native_clipboard_read_html", Js_native_clipboard_read_html);
  Export(env, exports, "native_clipboard_read_rtf", Js_native_clipboard_read_rtf);
  Export(env, exports, "native_clipboard_read_image", Js_native_clipboard_read_image);
  Export(env, exports, "native_clipboard_read_file_paths", Js_native_clipboard_read_file_paths);
  Export(env, exports, "native_clipboard_read_format_base64", Js_native_clipboard_read_format_base64);
  Export(env, exports, "native_clipboard_write", Js_native_clipboard_write);
  Export(env, exports, "native_clipboard_write_text", Js_native_clipboard_write_text);
  Export(env, exports, "native_clipboard_write_async", Js_native_clipboard_write_async);
  Export(env, exports, "native_clipboard_write_text_async", Js_native_clipboard_write_text_async);
  Export(env, exports, "native_clipboard_write_html", Js_native_clipboard_write_html);
  Export(env, exports, "native_clipboard_write_rtf", Js_native_clipboard_write_rtf);
  Export(env, exports, "native_clipboard_write_image", Js_native_clipboard_write_image);
  Export(env, exports, "native_clipboard_write_file_paths", Js_native_clipboard_write_file_paths);
  Export(env, exports, "native_clipboard_write_format_base64", Js_native_clipboard_write_format_base64);
  Export(env, exports, "native_clipboard_clear", Js_native_clipboard_clear);
  Export(env, exports, "native_clipboard_get_change_count", Js_native_clipboard_get_change_count);
  Export(env, exports, "native_clipboard_is_concealed", Js_native_clipboard_is_concealed);
  Export(env, exports, "native_clipboard_has_text", Js_native_clipboard_has_text);
  Export(env, exports, "native_clipboard_has_html", Js_native_clipboard_has_html);
  Export(env, exports, "native_clipboard_has_rtf", Js_native_clipboard_has_rtf);
  Export(env, exports, "native_clipboard_has_image", Js_native_clipboard_has_image);
  Export(env, exports, "native_clipboard_has_file_paths", Js_native_clipboard_has_file_paths);
  Export(env, exports, "native_clipboard_has_format", Js_native_clipboard_has_format);
  Export(env, exports, "native_clipboard_is_monitoring", Js_native_clipboard_is_monitoring);
  Export(env, exports, "native_clipboard_add_listener", Js_native_clipboard_add_listener);
  Export(env, exports, "native_clipboard_remove_listener", Js_native_clipboard_remove_listener);
  Export(env, exports, "native_clipboard_scope_free", Js_native_clipboard_scope_free);
  Export(env, exports, "native_clipboard_scope_is_supported", Js_native_clipboard_scope_is_supported);
  Export(env, exports, "native_clipboard_scope_create_unique", Js_native_clipboard_scope_create_unique);
  Export(env, exports, "native_clipboard_scope_from_name", Js_native_clipboard_scope_from_name);
  Export(env, exports, "native_clipboard_scope_get_name", Js_native_clipboard_scope_get_name);
  Export(env, exports, "native_clipboard_scope_is_unique", Js_native_clipboard_scope_is_unique);
  Export(env, exports, "native_clipboard_scope_is_released", Js_native_clipboard_scope_is_released);
  Export(env, exports, "native_clipboard_scope_release", Js_native_clipboard_scope_release);
  Export(env, exports, "native_clipboard_scope_read", Js_native_clipboard_scope_read);
  Export(env, exports, "native_clipboard_scope_read_text", Js_native_clipboard_scope_read_text);
  Export(env, exports, "native_clipboard_scope_read_html", Js_native_clipboard_scope_read_html);
  Export(env, exports, "native_clipboard_scope_read_rtf", Js_native_clipboard_scope_read_rtf);
  Export(env, exports, "native_clipboard_scope_read_image", Js_native_clipboard_scope_read_image);
  Export(env, exports, "native_clipboard_scope_read_file_paths", Js_native_clipboard_scope_read_file_paths);
  Export(env, exports, "native_clipboard_scope_read_format_base64", Js_native_clipboard_scope_read_format_base64);
  Export(env, exports, "native_clipboard_scope_write", Js_native_clipboard_scope_write);
  Export(env, exports, "native_clipboard_scope_write_text", Js_native_clipboard_scope_write_text);
  Export(env, exports, "native_clipboard_scope_write_html", Js_native_clipboard_scope_write_html);
  Export(env, exports, "native_clipboard_scope_write_rtf", Js_native_clipboard_scope_write_rtf);
  Export(env, exports, "native_clipboard_scope_write_image", Js_native_clipboard_scope_write_image);
  Export(env, exports, "native_clipboard_scope_write_file_paths", Js_native_clipboard_scope_write_file_paths);
  Export(env, exports, "native_clipboard_scope_write_format_base64", Js_native_clipboard_scope_write_format_base64);
  Export(env, exports, "native_clipboard_scope_clear", Js_native_clipboard_scope_clear);
  Export(env, exports, "native_clipboard_scope_get_change_count", Js_native_clipboard_scope_get_change_count);
  Export(env, exports, "native_clipboard_scope_is_concealed", Js_native_clipboard_scope_is_concealed);
  Export(env, exports, "native_clipboard_scope_has_text", Js_native_clipboard_scope_has_text);
  Export(env, exports, "native_clipboard_scope_has_html", Js_native_clipboard_scope_has_html);
  Export(env, exports, "native_clipboard_scope_has_rtf", Js_native_clipboard_scope_has_rtf);
  Export(env, exports, "native_clipboard_scope_has_image", Js_native_clipboard_scope_has_image);
  Export(env, exports, "native_clipboard_scope_has_file_paths", Js_native_clipboard_scope_has_file_paths);
  Export(env, exports, "native_clipboard_scope_has_format", Js_native_clipboard_scope_has_format);
  Export(env, exports, "native_clipboard_scope_is_monitoring", Js_native_clipboard_scope_is_monitoring);
  Export(env, exports, "native_clipboard_scope_add_listener", Js_native_clipboard_scope_add_listener);
  Export(env, exports, "native_clipboard_scope_remove_listener", Js_native_clipboard_scope_remove_listener);
}

}  // namespace nativeapi_js
