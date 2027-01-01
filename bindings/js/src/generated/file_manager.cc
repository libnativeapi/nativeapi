// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_file_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_get_path_kind(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_file_manager_get_path_kind(p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_file_manager_is_disk_space_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_is_disk_space_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_get_disk_mount_points(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_get_disk_mount_points(); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_get_disk_space_for_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_file_manager_get_disk_space_for_path(p0); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_is_directory_watching_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_is_directory_watching_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_reveal(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_file_manager_reveal(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_open_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_file_manager_open_path(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_move_to_trash(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_file_manager_move_to_trash(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_open_path_with_application(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  auto result = OnMainThread([&] { return native_file_manager_open_path_with_application(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_watch_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_file_manager_watch_directory(p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_file_manager_unwatch_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_file_watch_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_file_manager_unwatch_directory(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_is_watching_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_file_watch_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_file_manager_is_watching_directory(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_read_utf8_text_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  unsigned long p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_file_manager_read_utf8_text_file(p0, p1); });
  Value value = ToValue(result);
  native_file_read_text_result_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_write_private_utf8_text_file_atomically(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  auto result = OnMainThread([&] { return native_file_manager_write_private_utf8_text_file_atomically(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_manager_get_user_config_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_get_user_config_directory(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_get_user_state_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_get_user_state_directory(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_get_documents_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_get_documents_directory(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_get_cache_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_get_cache_directory(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_get_temp_directory(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_manager_get_temp_directory(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_manager_import_uri_to_cache_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_file_manager_import_uri_to_cache_async(p0, +[](const native_file_import_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_file_manager_export_file_to_uri_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_file_manager_export_file_to_uri_async(p0, p1, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_file_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_file_manager_add_listener_async(+[](const native_file_watch_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_file_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_file_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_file_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterFileManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_file_manager_is_supported", Js_native_file_manager_is_supported);
  Export(env, exports, "native_file_manager_get_path_kind", Js_native_file_manager_get_path_kind);
  Export(env, exports, "native_file_manager_is_disk_space_supported", Js_native_file_manager_is_disk_space_supported);
  Export(env, exports, "native_file_manager_get_disk_mount_points", Js_native_file_manager_get_disk_mount_points);
  Export(env, exports, "native_file_manager_get_disk_space_for_path", Js_native_file_manager_get_disk_space_for_path);
  Export(env, exports, "native_file_manager_is_directory_watching_supported", Js_native_file_manager_is_directory_watching_supported);
  Export(env, exports, "native_file_manager_reveal", Js_native_file_manager_reveal);
  Export(env, exports, "native_file_manager_open_path", Js_native_file_manager_open_path);
  Export(env, exports, "native_file_manager_move_to_trash", Js_native_file_manager_move_to_trash);
  Export(env, exports, "native_file_manager_open_path_with_application", Js_native_file_manager_open_path_with_application);
  Export(env, exports, "native_file_manager_watch_directory", Js_native_file_manager_watch_directory);
  Export(env, exports, "native_file_manager_unwatch_directory", Js_native_file_manager_unwatch_directory);
  Export(env, exports, "native_file_manager_is_watching_directory", Js_native_file_manager_is_watching_directory);
  Export(env, exports, "native_file_manager_read_utf8_text_file", Js_native_file_manager_read_utf8_text_file);
  Export(env, exports, "native_file_manager_write_private_utf8_text_file_atomically", Js_native_file_manager_write_private_utf8_text_file_atomically);
  Export(env, exports, "native_file_manager_get_user_config_directory", Js_native_file_manager_get_user_config_directory);
  Export(env, exports, "native_file_manager_get_user_state_directory", Js_native_file_manager_get_user_state_directory);
  Export(env, exports, "native_file_manager_get_documents_directory", Js_native_file_manager_get_documents_directory);
  Export(env, exports, "native_file_manager_get_cache_directory", Js_native_file_manager_get_cache_directory);
  Export(env, exports, "native_file_manager_get_temp_directory", Js_native_file_manager_get_temp_directory);
  Export(env, exports, "native_file_manager_import_uri_to_cache_async", Js_native_file_manager_import_uri_to_cache_async);
  Export(env, exports, "native_file_manager_export_file_to_uri_async", Js_native_file_manager_export_file_to_uri_async);
  Export(env, exports, "native_file_manager_add_listener", Js_native_file_manager_add_listener);
  Export(env, exports, "native_file_manager_remove_listener", Js_native_file_manager_remove_listener);
}

}  // namespace nativeapi_js
