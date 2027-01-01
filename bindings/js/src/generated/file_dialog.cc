// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_file_dialog_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_file_dialog_mode_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_create(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_file_dialog_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_file_dialog_free(self); });
  return Undefined(env);
}

napi_value Js_native_file_dialog_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_file_dialog_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_is_mode_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_file_dialog_mode_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_is_mode_supported(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_set_parent_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_set_parent_window(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_set_file_types(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_string_list_t p0 = {}; NATIVEAPI_CHECK(GetStringList(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_file_dialog_set_file_types(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_set_suggested_file_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_file_dialog_set_suggested_file_name(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_set_prompt(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_file_dialog_set_prompt(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_get_prompt(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_prompt(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_dialog_set_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_file_dialog_set_message(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_get_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_message(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_dialog_set_can_create_directories(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_set_can_create_directories(self, p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_get_can_create_directories(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_can_create_directories(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_get_modality(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_modality(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_file_dialog_set_modality(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_dialog_modality_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_file_dialog_set_modality(self, p0); });
  return Undefined(env);
}

napi_value Js_native_file_dialog_open(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_open(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_open_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p0));
  OnMainThread([&] { return native_file_dialog_open_async(self, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_file_dialog_close(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_close(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_file_dialog_get_result(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_result(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_file_dialog_get_paths(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_paths(self); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_file_dialog_get_selected_file_count(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_selected_file_count(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_file_dialog_get_selected_file_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_get_selected_file_name(self, p0); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_dialog_get_selected_file_mime_type(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_get_selected_file_mime_type(self, p0); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_dialog_get_selected_file_data_base64(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_get_selected_file_data_base64(self, p0); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_file_dialog_get_selected_file_size(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_file_dialog_get_selected_file_size(self, p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_file_dialog_copy_selected_file_to_path_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[3], false, &p2));
  OnMainThread([&] { return native_file_dialog_copy_selected_file_to_path_async(self, p0, p1, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_file_dialog_write_saved_file_from_path_async(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p1));
  OnMainThread([&] { return native_file_dialog_write_saved_file_from_path_async(self, p0, +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_file_dialog_clear_selected_files(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_file_dialog_clear_selected_files(self); });
  return Undefined(env);
}

napi_value Js_native_file_dialog_get_last_error(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_file_dialog_get_last_error(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

}  // namespace

void RegisterFileDialog(napi_env env, napi_value exports) {
  Export(env, exports, "native_file_dialog_create", Js_native_file_dialog_create);
  Export(env, exports, "native_file_dialog_free", Js_native_file_dialog_free);
  Export(env, exports, "native_file_dialog_is_supported", Js_native_file_dialog_is_supported);
  Export(env, exports, "native_file_dialog_is_mode_supported", Js_native_file_dialog_is_mode_supported);
  Export(env, exports, "native_file_dialog_set_parent_window", Js_native_file_dialog_set_parent_window);
  Export(env, exports, "native_file_dialog_set_file_types", Js_native_file_dialog_set_file_types);
  Export(env, exports, "native_file_dialog_set_suggested_file_name", Js_native_file_dialog_set_suggested_file_name);
  Export(env, exports, "native_file_dialog_set_prompt", Js_native_file_dialog_set_prompt);
  Export(env, exports, "native_file_dialog_get_prompt", Js_native_file_dialog_get_prompt);
  Export(env, exports, "native_file_dialog_set_message", Js_native_file_dialog_set_message);
  Export(env, exports, "native_file_dialog_get_message", Js_native_file_dialog_get_message);
  Export(env, exports, "native_file_dialog_set_can_create_directories", Js_native_file_dialog_set_can_create_directories);
  Export(env, exports, "native_file_dialog_get_can_create_directories", Js_native_file_dialog_get_can_create_directories);
  Export(env, exports, "native_file_dialog_get_modality", Js_native_file_dialog_get_modality);
  Export(env, exports, "native_file_dialog_set_modality", Js_native_file_dialog_set_modality);
  Export(env, exports, "native_file_dialog_open", Js_native_file_dialog_open);
  Export(env, exports, "native_file_dialog_open_async", Js_native_file_dialog_open_async);
  Export(env, exports, "native_file_dialog_close", Js_native_file_dialog_close);
  Export(env, exports, "native_file_dialog_get_result", Js_native_file_dialog_get_result);
  Export(env, exports, "native_file_dialog_get_paths", Js_native_file_dialog_get_paths);
  Export(env, exports, "native_file_dialog_get_selected_file_count", Js_native_file_dialog_get_selected_file_count);
  Export(env, exports, "native_file_dialog_get_selected_file_name", Js_native_file_dialog_get_selected_file_name);
  Export(env, exports, "native_file_dialog_get_selected_file_mime_type", Js_native_file_dialog_get_selected_file_mime_type);
  Export(env, exports, "native_file_dialog_get_selected_file_data_base64", Js_native_file_dialog_get_selected_file_data_base64);
  Export(env, exports, "native_file_dialog_get_selected_file_size", Js_native_file_dialog_get_selected_file_size);
  Export(env, exports, "native_file_dialog_copy_selected_file_to_path_async", Js_native_file_dialog_copy_selected_file_to_path_async);
  Export(env, exports, "native_file_dialog_write_saved_file_from_path_async", Js_native_file_dialog_write_saved_file_from_path_async);
  Export(env, exports, "native_file_dialog_clear_selected_files", Js_native_file_dialog_clear_selected_files);
  Export(env, exports, "native_file_dialog_get_last_error", Js_native_file_dialog_get_last_error);
}

}  // namespace nativeapi_js
