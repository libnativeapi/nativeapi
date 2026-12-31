// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_display_manager_get_all(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_display_manager_get_all(); });
  Value value = Value::Array();
  if (result.displays) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.displays[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_display_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_display_manager_get_primary(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_display_manager_get_primary(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_display_manager_get_cursor_position(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_display_manager_get_cursor_position(); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_display_manager_get_display_containing(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_point_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  auto result = OnMainThread([&] { return native_display_manager_get_display_containing(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_display_manager_get_display_at_cursor(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_display_manager_get_display_at_cursor(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_display_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_display_manager_add_listener_async(+[](const native_display_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_display_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_display_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_display_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterDisplayManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_display_manager_get_all", Js_native_display_manager_get_all);
  Export(env, exports, "native_display_manager_get_primary", Js_native_display_manager_get_primary);
  Export(env, exports, "native_display_manager_get_cursor_position", Js_native_display_manager_get_cursor_position);
  Export(env, exports, "native_display_manager_get_display_containing", Js_native_display_manager_get_display_containing);
  Export(env, exports, "native_display_manager_get_display_at_cursor", Js_native_display_manager_get_display_at_cursor);
  Export(env, exports, "native_display_manager_add_listener", Js_native_display_manager_add_listener);
  Export(env, exports, "native_display_manager_remove_listener", Js_native_display_manager_remove_listener);
}

}  // namespace nativeapi_js
