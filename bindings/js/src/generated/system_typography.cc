// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_system_typography_is_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_system_typography_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_typography_get_snapshot(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_system_typography_get_snapshot(); });
  Value value = ToValue(result);
  native_system_typography_snapshot_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_typography_get_body_font(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_system_typography_get_body_font(); });
  Value value = ToValue(result);
  native_system_font_info_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_typography_get_control_sizing(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  native_control_size_t p0 = {};
  if (!GetNumber(env, args[0], &p0)) {
    return nullptr;
  }
  auto result = OnMainThread([&] { return native_system_typography_get_control_sizing(p0); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_system_typography_get_supported_control_sizes(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_system_typography_get_supported_control_sizes(); });
  Value value = Value::Array();
  if (result.values) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::Number(static_cast<double>(result.values[i])));
    }
  }
  native_control_size_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_system_typography_refresh(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_system_typography_refresh(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_system_typography_add_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  Callback* callback = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &callback)) {
    return nullptr;
  }
  native_listener_id_t id = OnMainThread([&] { return native_system_typography_add_listener_async(+[](const native_system_typography_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_system_typography_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_system_typography_remove_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  native_listener_id_t id = 0;
  if (!GetNumber(env, args[0], &id)) {
    return nullptr;
  }
  bool removed = OnMainThread([&] { return native_system_typography_remove_listener(id); });
  return Value::Bool(removed).ToJs(env);
}

}  // namespace

void RegisterSystemTypography(napi_env env, napi_value exports) {
  Export(env, exports, "native_system_typography_is_supported", Js_native_system_typography_is_supported);
  Export(env, exports, "native_system_typography_get_snapshot", Js_native_system_typography_get_snapshot);
  Export(env, exports, "native_system_typography_get_body_font", Js_native_system_typography_get_body_font);
  Export(env, exports, "native_system_typography_get_control_sizing", Js_native_system_typography_get_control_sizing);
  Export(env, exports, "native_system_typography_get_supported_control_sizes", Js_native_system_typography_get_supported_control_sizes);
  Export(env, exports, "native_system_typography_refresh", Js_native_system_typography_refresh);
  Export(env, exports, "native_system_typography_add_listener", Js_native_system_typography_add_listener);
  Export(env, exports, "native_system_typography_remove_listener", Js_native_system_typography_remove_listener);
}

}  // namespace nativeapi_js
