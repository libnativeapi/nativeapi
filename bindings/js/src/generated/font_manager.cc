// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_font_manager_is_supported(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_font_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_font_manager_get_families(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_font_manager_get_families(); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_get_family_display_names(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_font_manager_get_family_display_names(); });
  Value value = CopyStringMap(result);
  native_string_map_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_get_family_info(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_font_manager_get_family_info(p0); });
  Value value = ToValue(result);
  native_font_family_info_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_has_family(napi_env env, napi_callback_info info) {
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
  auto result = OnMainThread([&] { return native_font_manager_has_family(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_font_manager_refresh(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  Arena arena;
  (void)arena;
  auto result = OnMainThread([&] { return native_font_manager_refresh(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_font_manager_add_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  Callback* callback = nullptr;
  if (!GetCallback(env, args[0], /*optional=*/false, &callback)) {
    return nullptr;
  }
  native_listener_id_t id = OnMainThread([&] { return native_font_manager_add_listener_async(+[](const native_font_manager_event_t* event, native_event_delivery_t delivery, void* user_data) {
    if (event != nullptr) {
      Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery);
    } else { native_event_delivery_complete(delivery, false); }
  }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_font_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_font_manager_remove_listener(napi_env env, napi_callback_info info) {
  Args args(env, info);
  if (!args.ok()) {
    return nullptr;
  }
  uint64_t self = 0;
  native_listener_id_t id = 0;
  if (!GetNumber(env, args[0], &id)) {
    return nullptr;
  }
  bool removed = OnMainThread([&] { return native_font_manager_remove_listener(id); });
  return Value::Bool(removed).ToJs(env);
}

}  // namespace

void RegisterFontManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_font_manager_is_supported", Js_native_font_manager_is_supported);
  Export(env, exports, "native_font_manager_get_families", Js_native_font_manager_get_families);
  Export(env, exports, "native_font_manager_get_family_display_names", Js_native_font_manager_get_family_display_names);
  Export(env, exports, "native_font_manager_get_family_info", Js_native_font_manager_get_family_info);
  Export(env, exports, "native_font_manager_has_family", Js_native_font_manager_has_family);
  Export(env, exports, "native_font_manager_refresh", Js_native_font_manager_refresh);
  Export(env, exports, "native_font_manager_add_listener", Js_native_font_manager_add_listener);
  Export(env, exports, "native_font_manager_remove_listener", Js_native_font_manager_remove_listener);
}

}  // namespace nativeapi_js
