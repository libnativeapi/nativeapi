// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_running_application_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_running_application_free(self); });
  return Undefined(env);
}

napi_value Js_native_running_application_get_process_id(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_running_application_get_process_id(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_running_application_get_identifier(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_running_application_get_identifier(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_running_application_get_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_running_application_get_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_running_application_get_icon(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_running_application_get_icon(self); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_running_application_is_frontmost(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_running_application_is_frontmost(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_get_environment_value(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_application_get_environment_value(p0); });
  Value value = Value::String(result);
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_application_set_identifier(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_application_set_identifier(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_get_identifier(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_identifier(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_application_run(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_run(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_application_run_with_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_application_run_with_window(p0); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_application_quit(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  int p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  OnMainThread([&] { return native_application_quit(p0); });
  return Undefined(env);
}

napi_value Js_native_application_is_running(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_is_running(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_is_single_instance(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_is_single_instance(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_request_single_instance_lock(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  native_string_list_t p1 = {}; NATIVEAPI_CHECK(GetStringList(env, args[1], arena, &p1));
  auto result = OnMainThread([&] { return native_application_request_single_instance_lock(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_has_single_instance_lock(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_has_single_instance_lock(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_release_single_instance_lock(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_application_release_single_instance_lock(); });
  return Undefined(env);
}

napi_value Js_native_application_show(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_show(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_hide(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_hide(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_is_visible(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_is_visible(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_set_icon(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_application_set_icon(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_set_icon_image(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_image_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_application_set_icon_image(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_reset_icon(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_reset_icon(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_set_terminate_after_last_window_closed(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_application_set_terminate_after_last_window_closed(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_should_terminate_after_last_window_closed(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_should_terminate_after_last_window_closed(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_is_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_is_active(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_get_lifecycle_phase(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_lifecycle_phase(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_application_deactivate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_deactivate(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_set_dock_icon_visible(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_application_set_dock_icon_visible(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_set_progress_bar(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_application_set_progress_bar(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_set_badge_label(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_application_set_badge_label(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_get_badge_label(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_badge_label(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_application_set_brightness(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_brightness_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_application_set_brightness(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_get_system_brightness(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_system_brightness(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_application_get_system_locale(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_system_locale(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_application_get_preferred_languages(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_preferred_languages(); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_application_set_menu_bar(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_menu_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_application_set_menu_bar(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_get_primary_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_primary_window(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_application_set_primary_window(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_window_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  OnMainThread([&] { return native_application_set_primary_window(p0); });
  return Undefined(env);
}

napi_value Js_native_application_get_all_windows(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_all_windows(); });
  Value value = Value::Array();
  if (result.windows) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.windows[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_window_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_application_get_frontmost_application(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_frontmost_application(); });
  Value value = ToValue(result);
  native_frontmost_application_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_application_get_running_applications(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_running_applications(); });
  Value value = Value::Array();
  if (result.running_applications) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.running_applications[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_running_application_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_application_resolve_app_metadata(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_application_resolve_app_metadata(p0); });
  Value value = ToValue(result);
  native_application_metadata_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_application_set_log_level(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_log_level_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  OnMainThread([&] { return native_application_set_log_level(p0); });
  return Undefined(env);
}

napi_value Js_native_application_get_log_level(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_log_level(); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_application_set_log_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_application_set_log_file(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_application_get_log_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_application_get_log_file(); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_application_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_application_add_listener_async(+[](const native_application_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_application_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_application_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_application_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterApplication(napi_env env, napi_value exports) {
  Export(env, exports, "native_running_application_free", Js_native_running_application_free);
  Export(env, exports, "native_running_application_get_process_id", Js_native_running_application_get_process_id);
  Export(env, exports, "native_running_application_get_identifier", Js_native_running_application_get_identifier);
  Export(env, exports, "native_running_application_get_name", Js_native_running_application_get_name);
  Export(env, exports, "native_running_application_get_icon", Js_native_running_application_get_icon);
  Export(env, exports, "native_running_application_is_frontmost", Js_native_running_application_is_frontmost);
  Export(env, exports, "native_application_get_environment_value", Js_native_application_get_environment_value);
  Export(env, exports, "native_application_set_identifier", Js_native_application_set_identifier);
  Export(env, exports, "native_application_get_identifier", Js_native_application_get_identifier);
  Export(env, exports, "native_application_run", Js_native_application_run);
  Export(env, exports, "native_application_run_with_window", Js_native_application_run_with_window);
  Export(env, exports, "native_application_quit", Js_native_application_quit);
  Export(env, exports, "native_application_is_running", Js_native_application_is_running);
  Export(env, exports, "native_application_is_single_instance", Js_native_application_is_single_instance);
  Export(env, exports, "native_application_request_single_instance_lock", Js_native_application_request_single_instance_lock);
  Export(env, exports, "native_application_has_single_instance_lock", Js_native_application_has_single_instance_lock);
  Export(env, exports, "native_application_release_single_instance_lock", Js_native_application_release_single_instance_lock);
  Export(env, exports, "native_application_show", Js_native_application_show);
  Export(env, exports, "native_application_hide", Js_native_application_hide);
  Export(env, exports, "native_application_is_visible", Js_native_application_is_visible);
  Export(env, exports, "native_application_set_icon", Js_native_application_set_icon);
  Export(env, exports, "native_application_set_icon_image", Js_native_application_set_icon_image);
  Export(env, exports, "native_application_reset_icon", Js_native_application_reset_icon);
  Export(env, exports, "native_application_set_terminate_after_last_window_closed", Js_native_application_set_terminate_after_last_window_closed);
  Export(env, exports, "native_application_should_terminate_after_last_window_closed", Js_native_application_should_terminate_after_last_window_closed);
  Export(env, exports, "native_application_is_active", Js_native_application_is_active);
  Export(env, exports, "native_application_get_lifecycle_phase", Js_native_application_get_lifecycle_phase);
  Export(env, exports, "native_application_deactivate", Js_native_application_deactivate);
  Export(env, exports, "native_application_set_dock_icon_visible", Js_native_application_set_dock_icon_visible);
  Export(env, exports, "native_application_set_progress_bar", Js_native_application_set_progress_bar);
  Export(env, exports, "native_application_set_badge_label", Js_native_application_set_badge_label);
  Export(env, exports, "native_application_get_badge_label", Js_native_application_get_badge_label);
  Export(env, exports, "native_application_set_brightness", Js_native_application_set_brightness);
  Export(env, exports, "native_application_get_system_brightness", Js_native_application_get_system_brightness);
  Export(env, exports, "native_application_get_system_locale", Js_native_application_get_system_locale);
  Export(env, exports, "native_application_get_preferred_languages", Js_native_application_get_preferred_languages);
  Export(env, exports, "native_application_set_menu_bar", Js_native_application_set_menu_bar);
  Export(env, exports, "native_application_get_primary_window", Js_native_application_get_primary_window);
  Export(env, exports, "native_application_set_primary_window", Js_native_application_set_primary_window);
  Export(env, exports, "native_application_get_all_windows", Js_native_application_get_all_windows);
  Export(env, exports, "native_application_get_frontmost_application", Js_native_application_get_frontmost_application);
  Export(env, exports, "native_application_get_running_applications", Js_native_application_get_running_applications);
  Export(env, exports, "native_application_resolve_app_metadata", Js_native_application_resolve_app_metadata);
  Export(env, exports, "native_application_set_log_level", Js_native_application_set_log_level);
  Export(env, exports, "native_application_get_log_level", Js_native_application_get_log_level);
  Export(env, exports, "native_application_set_log_file", Js_native_application_set_log_file);
  Export(env, exports, "native_application_get_log_file", Js_native_application_get_log_file);
  Export(env, exports, "native_application_add_listener", Js_native_application_add_listener);
  Export(env, exports, "native_application_remove_listener", Js_native_application_remove_listener);
}

}  // namespace nativeapi_js
