// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_font_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_font_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_font_manager_is_font_matching_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_font_manager_is_font_matching_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_font_manager_get_families(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_font_manager_get_families(); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_get_family_display_names(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_font_manager_get_family_display_names(); });
  Value value = CopyStringMap(result);
  native_string_map_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_get_family_info(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_font_manager_get_family_info(p0); });
  Value value = ToValue(result);
  native_font_family_info_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_has_family(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_font_manager_has_family(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_font_manager_resolve_font(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_font_match_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  auto result = OnMainThread([&] { return native_font_manager_resolve_font(p0); });
  Value value = ToValue(result);
  native_font_match_result_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_get_family_capabilities(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_font_manager_get_family_capabilities(p0); });
  Value value = ToValue(result);
  native_font_family_capabilities_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_get_family_face_at(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  unsigned long p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_font_manager_get_family_face_at(p0, p1); });
  Value value = ToValue(result);
  native_font_face_info_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_font_manager_refresh(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_font_manager_refresh(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_font_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_font_manager_add_listener_async(+[](const native_font_manager_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_font_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_font_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_font_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterFontManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_font_manager_is_supported", Js_native_font_manager_is_supported);
  Export(env, exports, "native_font_manager_is_font_matching_supported", Js_native_font_manager_is_font_matching_supported);
  Export(env, exports, "native_font_manager_get_families", Js_native_font_manager_get_families);
  Export(env, exports, "native_font_manager_get_family_display_names", Js_native_font_manager_get_family_display_names);
  Export(env, exports, "native_font_manager_get_family_info", Js_native_font_manager_get_family_info);
  Export(env, exports, "native_font_manager_has_family", Js_native_font_manager_has_family);
  Export(env, exports, "native_font_manager_resolve_font", Js_native_font_manager_resolve_font);
  Export(env, exports, "native_font_manager_get_family_capabilities", Js_native_font_manager_get_family_capabilities);
  Export(env, exports, "native_font_manager_get_family_face_at", Js_native_font_manager_get_family_face_at);
  Export(env, exports, "native_font_manager_refresh", Js_native_font_manager_refresh);
  Export(env, exports, "native_font_manager_add_listener", Js_native_font_manager_add_listener);
  Export(env, exports, "native_font_manager_remove_listener", Js_native_font_manager_remove_listener);
}

}  // namespace nativeapi_js
