// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_virtual_list_create(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_virtual_list_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_virtual_list_free(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_free(self); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_set_item_count(napi_env env, napi_callback_info info) {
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
  int p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  OnMainThread([&] { return native_virtual_list_set_item_count(self, p0); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_get_item_count(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_virtual_list_get_item_count(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_virtual_list_set_vertical(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_set_vertical(self, p0); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_is_vertical(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_virtual_list_is_vertical(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_virtual_list_set_spacing(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_set_spacing(self, p0); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_get_spacing(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_virtual_list_get_spacing(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_virtual_list_set_estimated_item_extent(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_set_estimated_item_extent(self, p0); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_get_estimated_item_extent(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_virtual_list_get_estimated_item_extent(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_virtual_list_set_slot_content_view(napi_env env, napi_callback_info info) {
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
  long long p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  native_view_t p1 = {};
  if (!GetHandle(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_virtual_list_set_slot_content_view(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_set_slot_extent(napi_env env, napi_callback_info info) {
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
  long long p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  double p1 = {};
  if (!GetNumber(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_virtual_list_set_slot_extent(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_get_slot_frame(napi_env env, napi_callback_info info) {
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
  long long p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_virtual_list_get_slot_frame(self, p0); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_virtual_list_get_scroll_offset(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_virtual_list_get_scroll_offset(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_virtual_list_scroll_to_index(napi_env env, napi_callback_info info) {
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
  int p0 = {};
  if (!GetNumber(env, args[1], &p0)) {
    return nullptr;
  }
  bool p1 = {};
  if (!GetBool(env, args[2], &p1)) {
    return nullptr;
  }
  OnMainThread([&] { return native_virtual_list_scroll_to_index(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_reload_data(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_reload_data(self); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_set_bind_slot_handler(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_set_bind_slot_handler(self, p0 ? +[](long long arg0, int arg1, void* user_data) { Callback::Dispatch(user_data, {Value::Number(static_cast<double>(arg0)), Value::Number(static_cast<double>(arg1))}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_set_recycle_slot_handler(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_set_recycle_slot_handler(self, p0 ? +[](long long arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Number(static_cast<double>(arg0))}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_set_teardown_slot_handler(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_set_teardown_slot_handler(self, p0 ? +[](long long arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Number(static_cast<double>(arg0))}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_virtual_list_set_scrolled_handler(napi_env env, napi_callback_info info) {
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
  OnMainThread([&] { return native_virtual_list_set_scrolled_handler(self, p0 ? +[](double arg0, double arg1, void* user_data) { Callback::Dispatch(user_data, {Value::Number(static_cast<double>(arg0)), Value::Number(static_cast<double>(arg1))}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterVirtualList(napi_env env, napi_value exports) {
  Export(env, exports, "native_virtual_list_create", Js_native_virtual_list_create);
  Export(env, exports, "native_virtual_list_free", Js_native_virtual_list_free);
  Export(env, exports, "native_virtual_list_set_item_count", Js_native_virtual_list_set_item_count);
  Export(env, exports, "native_virtual_list_get_item_count", Js_native_virtual_list_get_item_count);
  Export(env, exports, "native_virtual_list_set_vertical", Js_native_virtual_list_set_vertical);
  Export(env, exports, "native_virtual_list_is_vertical", Js_native_virtual_list_is_vertical);
  Export(env, exports, "native_virtual_list_set_spacing", Js_native_virtual_list_set_spacing);
  Export(env, exports, "native_virtual_list_get_spacing", Js_native_virtual_list_get_spacing);
  Export(env, exports, "native_virtual_list_set_estimated_item_extent", Js_native_virtual_list_set_estimated_item_extent);
  Export(env, exports, "native_virtual_list_get_estimated_item_extent", Js_native_virtual_list_get_estimated_item_extent);
  Export(env, exports, "native_virtual_list_set_slot_content_view", Js_native_virtual_list_set_slot_content_view);
  Export(env, exports, "native_virtual_list_set_slot_extent", Js_native_virtual_list_set_slot_extent);
  Export(env, exports, "native_virtual_list_get_slot_frame", Js_native_virtual_list_get_slot_frame);
  Export(env, exports, "native_virtual_list_get_scroll_offset", Js_native_virtual_list_get_scroll_offset);
  Export(env, exports, "native_virtual_list_scroll_to_index", Js_native_virtual_list_scroll_to_index);
  Export(env, exports, "native_virtual_list_reload_data", Js_native_virtual_list_reload_data);
  Export(env, exports, "native_virtual_list_set_bind_slot_handler", Js_native_virtual_list_set_bind_slot_handler);
  Export(env, exports, "native_virtual_list_set_recycle_slot_handler", Js_native_virtual_list_set_recycle_slot_handler);
  Export(env, exports, "native_virtual_list_set_teardown_slot_handler", Js_native_virtual_list_set_teardown_slot_handler);
  Export(env, exports, "native_virtual_list_set_scrolled_handler", Js_native_virtual_list_set_scrolled_handler);
}

}  // namespace nativeapi_js
