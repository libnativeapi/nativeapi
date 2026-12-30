// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#pragma once

#include "../napi_support.h"

#include "capi/clipboard_c.h"
#include "capi/geometry_c.h"
#include "capi/color_c.h"
#include "capi/keyboard_c.h"
#include "capi/event_request_c.h"
#include "capi/placement_c.h"
#include "capi/dialog_c.h"
#include "capi/accessibility_manager_c.h"
#include "capi/display_c.h"
#include "capi/display_manager_c.h"
#include "capi/url_opener_c.h"
#include "capi/in_app_review_c.h"
#include "capi/file_manager_c.h"
#include "capi/protocol_handler_c.h"
#include "capi/app_info_c.h"
#include "capi/device_info_c.h"
#include "capi/network_monitor_c.h"
#include "capi/power_monitor_c.h"
#include "capi/system_typography_c.h"
#include "capi/font_manager_c.h"
#include "capi/preferences_c.h"
#include "capi/secure_storage_c.h"
#include "capi/biometric_auth_c.h"
#include "capi/launch_at_login_c.h"
#include "capi/message_dialog_c.h"
#include "capi/file_dialog_c.h"
#include "capi/contact_picker_c.h"
#include "capi/notification_manager_c.h"
#include "capi/image_c.h"
#include "capi/capture_source_c.h"
#include "capi/screen_capturer_c.h"
#include "capi/screen_recorder_c.h"
#include "capi/audio_capturer_c.h"
#include "capi/window_shape_c.h"
#include "capi/window_shadow_c.h"
#include "capi/view_c.h"
#include "capi/view_controls_c.h"
#include "capi/scroll_view_c.h"
#include "capi/virtual_list_c.h"
#include "capi/canvas_view_c.h"
#include "capi/window_taskbar_c.h"
#include "capi/window_c.h"
#include "capi/web_auth_session_c.h"
#include "capi/window_manager_c.h"
#include "capi/window_drag_session_c.h"
#include "capi/drag_source_c.h"
#include "capi/drop_target_c.h"
#include "capi/positioning_strategy_c.h"
#include "capi/menu_c.h"
#include "capi/tray_icon_c.h"
#include "capi/tray_manager_c.h"
#include "capi/shortcut_c.h"
#include "capi/shortcut_manager_c.h"
#include "capi/keyboard_monitor_c.h"
#include "capi/application_c.h"

namespace nativeapi_js {

inline Value ToValue(const native_clipboard_data_t& value);
inline bool FromJs(napi_env env, napi_value value, native_clipboard_data_t* out, Arena& arena);
inline Value ToValue(const native_clipboard_event_t& event);
inline Value ToValue(const native_point_t& value);
inline bool FromJs(napi_env env, napi_value value, native_point_t* out, Arena& arena);
inline Value ToValue(const native_size_t& value);
inline bool FromJs(napi_env env, napi_value value, native_size_t* out, Arena& arena);
inline Value ToValue(const native_rectangle_t& value);
inline bool FromJs(napi_env env, napi_value value, native_rectangle_t* out, Arena& arena);
inline Value ToValue(const native_edge_insets_t& value);
inline bool FromJs(napi_env env, napi_value value, native_edge_insets_t* out, Arena& arena);
inline Value ToValue(const native_color_t& value);
inline bool FromJs(napi_env env, napi_value value, native_color_t* out, Arena& arena);
inline Value ToValue(const native_keyboard_accelerator_t& value);
inline bool FromJs(napi_env env, napi_value value, native_keyboard_accelerator_t* out, Arena& arena);
inline Value ToValue(const native_keyboard_event_t& event);
inline Value ToValue(const native_accessibility_display_preferences_t& value);
inline bool FromJs(napi_env env, napi_value value, native_accessibility_display_preferences_t* out, Arena& arena);
inline Value ToValue(const native_accessibility_event_t& event);
inline Value ToValue(const native_display_event_t& event);
inline Value ToValue(const native_url_open_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_url_open_result_t* out, Arena& arena);
inline Value ToValue(const native_file_read_text_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_file_read_text_result_t* out, Arena& arena);
inline Value ToValue(const native_disk_space_t& value);
inline bool FromJs(napi_env env, napi_value value, native_disk_space_t* out, Arena& arena);
inline Value ToValue(const native_file_watch_event_t& event);
inline Value ToValue(const native_protocol_handler_event_t& event);
inline Value ToValue(const native_network_state_t& value);
inline bool FromJs(napi_env env, napi_value value, native_network_state_t* out, Arena& arena);
inline Value ToValue(const native_network_event_t& event);
inline Value ToValue(const native_power_event_t& event);
inline Value ToValue(const native_system_font_info_t& value);
inline bool FromJs(napi_env env, napi_value value, native_system_font_info_t* out, Arena& arena);
inline Value ToValue(const native_control_sizing_metrics_t& value);
inline bool FromJs(napi_env env, napi_value value, native_control_sizing_metrics_t* out, Arena& arena);
inline Value ToValue(const native_system_typography_snapshot_t& value);
inline bool FromJs(napi_env env, napi_value value, native_system_typography_snapshot_t* out, Arena& arena);
inline Value ToValue(const native_system_typography_event_t& event);
inline Value ToValue(const native_font_family_info_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_family_info_t* out, Arena& arena);
inline Value ToValue(const native_font_manager_event_t& event);
inline Value ToValue(const native_secure_read_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_secure_read_result_t* out, Arena& arena);
inline Value ToValue(const native_biometric_auth_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_biometric_auth_options_t* out, Arena& arena);
inline Value ToValue(const native_biometric_auth_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_biometric_auth_result_t* out, Arena& arena);
inline Value ToValue(const native_notification_permission_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_permission_options_t* out, Arena& arena);
inline Value ToValue(const native_notification_permission_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_permission_result_t* out, Arena& arena);
inline Value ToValue(const native_notification_channel_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_channel_t* out, Arena& arena);
inline Value ToValue(const native_notification_request_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_request_t* out, Arena& arena);
inline Value ToValue(const native_notification_event_t& event);
inline Value ToValue(const native_capture_source_selection_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_capture_source_selection_options_t* out, Arena& arena);
inline Value ToValue(const native_screen_capture_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_screen_capture_options_t* out, Arena& arena);
inline Value ToValue(const native_screen_recording_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_screen_recording_options_t* out, Arena& arena);
inline Value ToValue(const native_screen_recording_event_t& event);
inline Value ToValue(const native_audio_capture_event_t& event);
inline Value ToValue(const native_text_range_t& value);
inline bool FromJs(napi_env env, napi_value value, native_text_range_t* out, Arena& arena);
inline Value ToValue(const native_text_measure_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_text_measure_options_t* out, Arena& arena);
inline Value ToValue(const native_font_metrics_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_metrics_options_t* out, Arena& arena);
inline Value ToValue(const native_font_metrics_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_metrics_t* out, Arena& arena);
inline Value ToValue(const native_view_frame_update_t& value);
inline bool FromJs(napi_env env, napi_value value, native_view_frame_update_t* out, Arena& arena);
inline Value ToValue(const native_text_run_t& value);
inline bool FromJs(napi_env env, napi_value value, native_text_run_t* out, Arena& arena);
inline Value ToValue(const native_view_event_t& event);
inline Value ToValue(const native_path_command_t& value);
inline bool FromJs(napi_env env, napi_value value, native_path_command_t* out, Arena& arena);
inline Value ToValue(const native_gradient_stop_t& value);
inline bool FromJs(napi_env env, napi_value value, native_gradient_stop_t* out, Arena& arena);
inline Value ToValue(const native_taskbar_flash_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_taskbar_flash_options_t* out, Arena& arena);
inline Value ToValue(const native_taskbar_event_t& event);
inline Value ToValue(const native_window_event_t& event);
inline Value ToValue(const native_web_auth_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_web_auth_result_t* out, Arena& arena);
inline Value ToValue(const native_window_drag_event_t& event);
inline Value ToValue(const native_drag_source_event_t& event);
inline Value ToValue(const native_drop_target_event_t& event);
inline Value ToValue(const native_popup_layout_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_popup_layout_result_t* out, Arena& arena);
inline Value ToValue(const native_menu_event_t& event);
inline Value ToValue(const native_tray_icon_event_t& event);
inline Value ToValue(const native_shortcut_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_shortcut_options_t* out, Arena& arena);
inline Value ToValue(const native_shortcut_event_t& event);
inline Value ToValue(const native_frontmost_application_t& value);
inline bool FromJs(napi_env env, napi_value value, native_frontmost_application_t* out, Arena& arena);
inline Value ToValue(const native_application_event_t& event);

inline Value ToValue(const native_clipboard_data_t& value) {
  Value result = Value::Object();
  result.Set("text", Value::String(value.text));
  result.Set("html", Value::String(value.html));
  result.Set("rtf", Value::String(value.rtf));
  result.Set("image", Value::BigInt(value.image));
  result.Set("filePaths", CopyStringList(value.file_paths));
  result.Set("isConcealed", Value::Bool(value.is_concealed));
  result.Set("isLocalOnly", Value::Bool(value.is_local_only));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_clipboard_data_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ClipboardData")) return false;
  napi_value field = nullptr;
  if (!GetOptionalField(env, value, "text", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->text)) return false;
  if (!GetOptionalField(env, value, "html", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->html)) return false;
  if (!GetOptionalField(env, value, "rtf", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->rtf)) return false;
  if (!GetOptionalField(env, value, "image", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->image)) return false;
  if (!GetOptionalField(env, value, "filePaths", &field)) return false;
  if (field != nullptr && !GetStringList(env, field, arena, &out->file_paths)) return false;
  if (!GetField(env, value, "isConcealed", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_concealed)) return false;
  if (!GetField(env, value, "isLocalOnly", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_local_only)) return false;
  return true;
}

inline Value ToValue(const native_clipboard_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_CLIPBOARD_EVENT_TYPE_CHANGED:
      result.Set("type", Value::String("changed"));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_point_t& value) {
  Value result = Value::Object();
  result.Set("x", Value::Number(static_cast<double>(value.x)));
  result.Set("y", Value::Number(static_cast<double>(value.y)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_point_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "Point")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "x", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->x)) return false;
  if (!GetField(env, value, "y", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->y)) return false;
  return true;
}

inline Value ToValue(const native_size_t& value) {
  Value result = Value::Object();
  result.Set("width", Value::Number(static_cast<double>(value.width)));
  result.Set("height", Value::Number(static_cast<double>(value.height)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_size_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "Size")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "width", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->width)) return false;
  if (!GetField(env, value, "height", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->height)) return false;
  return true;
}

inline Value ToValue(const native_rectangle_t& value) {
  Value result = Value::Object();
  result.Set("x", Value::Number(static_cast<double>(value.x)));
  result.Set("y", Value::Number(static_cast<double>(value.y)));
  result.Set("width", Value::Number(static_cast<double>(value.width)));
  result.Set("height", Value::Number(static_cast<double>(value.height)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_rectangle_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "Rectangle")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "x", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->x)) return false;
  if (!GetField(env, value, "y", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->y)) return false;
  if (!GetField(env, value, "width", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->width)) return false;
  if (!GetField(env, value, "height", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->height)) return false;
  return true;
}

inline Value ToValue(const native_edge_insets_t& value) {
  Value result = Value::Object();
  result.Set("top", Value::Number(static_cast<double>(value.top)));
  result.Set("right", Value::Number(static_cast<double>(value.right)));
  result.Set("bottom", Value::Number(static_cast<double>(value.bottom)));
  result.Set("left", Value::Number(static_cast<double>(value.left)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_edge_insets_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "EdgeInsets")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "top", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->top)) return false;
  if (!GetField(env, value, "right", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->right)) return false;
  if (!GetField(env, value, "bottom", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->bottom)) return false;
  if (!GetField(env, value, "left", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->left)) return false;
  return true;
}

inline Value ToValue(const native_color_t& value) {
  Value result = Value::Object();
  result.Set("r", Value::Number(static_cast<double>(value.r)));
  result.Set("g", Value::Number(static_cast<double>(value.g)));
  result.Set("b", Value::Number(static_cast<double>(value.b)));
  result.Set("a", Value::Number(static_cast<double>(value.a)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_color_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "Color")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "r", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->r)) return false;
  if (!GetField(env, value, "g", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->g)) return false;
  if (!GetField(env, value, "b", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->b)) return false;
  if (!GetField(env, value, "a", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->a)) return false;
  return true;
}

inline Value ToValue(const native_keyboard_accelerator_t& value) {
  Value result = Value::Object();
  result.Set("modifiers", Value::Number(static_cast<double>(value.modifiers)));
  result.Set("key", Value::String(value.key));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_keyboard_accelerator_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "KeyboardAccelerator")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "modifiers", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->modifiers)) return false;
  if (!GetField(env, value, "key", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->key)) return false;
  return true;
}

inline Value ToValue(const native_keyboard_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_KEYBOARD_EVENT_TYPE_KEY_PRESSED:
      result.Set("type", Value::String("keyPressed"));
      break;
    case NATIVE_KEYBOARD_EVENT_TYPE_KEY_RELEASED:
      result.Set("type", Value::String("keyReleased"));
      break;
    case NATIVE_KEYBOARD_EVENT_TYPE_MODIFIER_KEYS_CHANGED:
      result.Set("type", Value::String("modifierKeysChanged"));
      result.Set("modifierKeys", Value::Number(static_cast<double>(event.data.modifier_keys_changed.modifier_keys)));
      break;
    default:
      return Value::Null();
  }
  result.Set("keycode", Value::Number(static_cast<double>(event.keycode)));
  return result;
}

inline Value ToValue(const native_accessibility_display_preferences_t& value) {
  Value result = Value::Object();
  result.Set("increaseContrast", Value::Number(static_cast<double>(value.increase_contrast)));
  result.Set("reduceTransparency", Value::Number(static_cast<double>(value.reduce_transparency)));
  result.Set("reduceMotion", Value::Number(static_cast<double>(value.reduce_motion)));
  result.Set("hasTextScale", Value::Bool(value.has_text_scale));
  result.Set("textScale", Value::Number(static_cast<double>(value.text_scale)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_accessibility_display_preferences_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "AccessibilityDisplayPreferences")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "increaseContrast", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->increase_contrast)) return false;
  if (!GetField(env, value, "reduceTransparency", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->reduce_transparency)) return false;
  if (!GetField(env, value, "reduceMotion", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->reduce_motion)) return false;
  if (!GetField(env, value, "hasTextScale", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_text_scale)) return false;
  if (!GetField(env, value, "textScale", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->text_scale)) return false;
  return true;
}

inline Value ToValue(const native_accessibility_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_ACCESSIBILITY_EVENT_TYPE_DISPLAY_PREFERENCES_CHANGED:
      result.Set("type", Value::String("displayPreferencesChanged"));
      result.Set("preferences", ToValue(event.data.display_preferences_changed.preferences));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_display_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_DISPLAY_EVENT_TYPE_ADDED:
      result.Set("type", Value::String("added"));
      break;
    case NATIVE_DISPLAY_EVENT_TYPE_REMOVED:
      result.Set("type", Value::String("removed"));
      break;
    case NATIVE_DISPLAY_EVENT_TYPE_CHANGED:
      result.Set("type", Value::String("changed"));
      break;
    default:
      return Value::Null();
  }
  result.Set("display", Value::BigInt(event.display));
  return result;
}

inline Value ToValue(const native_url_open_result_t& value) {
  Value result = Value::Object();
  result.Set("success", Value::Bool(value.success));
  result.Set("errorCode", Value::Number(static_cast<double>(value.error_code)));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_url_open_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "UrlOpenResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "success", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->success)) return false;
  if (!GetField(env, value, "errorCode", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->error_code)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_file_read_text_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("content", Value::String(value.content));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_file_read_text_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FileReadTextResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "content", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->content)) return false;
  return true;
}

inline Value ToValue(const native_disk_space_t& value) {
  Value result = Value::Object();
  result.Set("success", Value::Bool(value.success));
  result.Set("totalBytes", Value::Number(static_cast<double>(value.total_bytes)));
  result.Set("usedBytes", Value::Number(static_cast<double>(value.used_bytes)));
  result.Set("availableBytes", Value::Number(static_cast<double>(value.available_bytes)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_disk_space_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "DiskSpace")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "success", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->success)) return false;
  if (!GetField(env, value, "totalBytes", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->total_bytes)) return false;
  if (!GetField(env, value, "usedBytes", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->used_bytes)) return false;
  if (!GetField(env, value, "availableBytes", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->available_bytes)) return false;
  return true;
}

inline Value ToValue(const native_file_watch_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_FILE_WATCH_EVENT_TYPE_CHANGED:
      result.Set("type", Value::String("changed"));
      break;
    default:
      return Value::Null();
  }
  result.Set("watchId", Value::Number(static_cast<double>(event.watch_id)));
  result.Set("path", Value::String(event.path));
  return result;
}

inline Value ToValue(const native_protocol_handler_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_PROTOCOL_HANDLER_EVENT_TYPE_PROTOCOL_URL_RECEIVED:
      result.Set("type", Value::String("protocolUrlReceived"));
      result.Set("url", Value::String(event.data.protocol_url_received.url));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_network_state_t& value) {
  Value result = Value::Object();
  result.Set("connectivity", Value::Number(static_cast<double>(value.connectivity)));
  result.Set("primaryTransport", Value::Number(static_cast<double>(value.primary_transport)));
  result.Set("cellularGeneration", Value::Number(static_cast<double>(value.cellular_generation)));
  result.Set("isOnline", Value::Bool(value.is_online));
  result.Set("isMetered", Value::Bool(value.is_metered));
  result.Set("isConstrained", Value::Bool(value.is_constrained));
  result.Set("isVpnActive", Value::Bool(value.is_vpn_active));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_network_state_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "NetworkState")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "connectivity", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->connectivity)) return false;
  if (!GetField(env, value, "primaryTransport", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->primary_transport)) return false;
  if (!GetField(env, value, "cellularGeneration", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->cellular_generation)) return false;
  if (!GetField(env, value, "isOnline", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_online)) return false;
  if (!GetField(env, value, "isMetered", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_metered)) return false;
  if (!GetField(env, value, "isConstrained", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_constrained)) return false;
  if (!GetField(env, value, "isVpnActive", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_vpn_active)) return false;
  return true;
}

inline Value ToValue(const native_network_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_NETWORK_EVENT_TYPE_CHANGED:
      result.Set("type", Value::String("changed"));
      result.Set("state", ToValue(event.data.changed.state));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_power_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_POWER_EVENT_TYPE_BATTERY_CHANGED:
      result.Set("type", Value::String("batteryChanged"));
      result.Set("batteryLevel", Value::Number(static_cast<double>(event.data.battery_changed.battery_level)));
      result.Set("batteryState", Value::Number(static_cast<double>(event.data.battery_changed.battery_state)));
      break;
    case NATIVE_POWER_EVENT_TYPE_SAVE_MODE_CHANGED:
      result.Set("type", Value::String("saveModeChanged"));
      result.Set("isPowerSaveMode", Value::Bool(event.data.save_mode_changed.is_power_save_mode));
      break;
    case NATIVE_POWER_EVENT_TYPE_THERMAL_STATE_CHANGED:
      result.Set("type", Value::String("thermalStateChanged"));
      result.Set("thermalState", Value::Number(static_cast<double>(event.data.thermal_state_changed.thermal_state)));
      break;
    case NATIVE_POWER_EVENT_TYPE_SYSTEM_SUSPENDED:
      result.Set("type", Value::String("systemSuspended"));
      break;
    case NATIVE_POWER_EVENT_TYPE_SYSTEM_RESUMED:
      result.Set("type", Value::String("systemResumed"));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_system_font_info_t& value) {
  Value result = Value::Object();
  result.Set("familyName", Value::String(value.family_name));
  result.Set("size", Value::Number(static_cast<double>(value.size)));
  result.Set("weight", Value::Number(static_cast<double>(value.weight)));
  result.Set("italic", Value::Bool(value.italic));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_system_font_info_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SystemFontInfo")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "familyName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->family_name)) return false;
  if (!GetField(env, value, "size", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->size)) return false;
  if (!GetField(env, value, "weight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->weight)) return false;
  if (!GetField(env, value, "italic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->italic)) return false;
  return true;
}

inline Value ToValue(const native_control_sizing_metrics_t& value) {
  Value result = Value::Object();
  result.Set("controlSize", Value::Number(static_cast<double>(value.control_size)));
  result.Set("isNativeTier", Value::Bool(value.is_native_tier));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("standardHeight", Value::Number(static_cast<double>(value.standard_height)));
  result.Set("minHeight", Value::Number(static_cast<double>(value.min_height)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_control_sizing_metrics_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ControlSizingMetrics")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "controlSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->control_size)) return false;
  if (!GetField(env, value, "isNativeTier", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_native_tier)) return false;
  if (!GetField(env, value, "fontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_size)) return false;
  if (!GetField(env, value, "standardHeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->standard_height)) return false;
  if (!GetField(env, value, "minHeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->min_height)) return false;
  return true;
}

inline Value ToValue(const native_system_typography_snapshot_t& value) {
  Value result = Value::Object();
  result.Set("valid", Value::Bool(value.valid));
  result.Set("bodyFont", ToValue(value.body_font));
  result.Set("labelFont", ToValue(value.label_font));
  result.Set("monospaceFont", ToValue(value.monospace_font));
  result.Set("textScaleFactor", Value::Number(static_cast<double>(value.text_scale_factor)));
  result.Set("displayScaleFactor", Value::Number(static_cast<double>(value.display_scale_factor)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_system_typography_snapshot_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SystemTypographySnapshot")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "valid", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->valid)) return false;
  if (!GetField(env, value, "bodyFont", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->body_font, arena)) return false;
  if (!GetField(env, value, "labelFont", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->label_font, arena)) return false;
  if (!GetField(env, value, "monospaceFont", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->monospace_font, arena)) return false;
  if (!GetField(env, value, "textScaleFactor", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->text_scale_factor)) return false;
  if (!GetField(env, value, "displayScaleFactor", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->display_scale_factor)) return false;
  return true;
}

inline Value ToValue(const native_system_typography_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_SYSTEM_TYPOGRAPHY_EVENT_TYPE_CHANGED:
      result.Set("type", Value::String("changed"));
      result.Set("snapshot", ToValue(event.data.changed.snapshot));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_font_family_info_t& value) {
  Value result = Value::Object();
  result.Set("name", Value::String(value.name));
  result.Set("displayName", Value::String(value.display_name));
  result.Set("isMonospace", Value::Bool(value.is_monospace));
  result.Set("isAvailable", Value::Bool(value.is_available));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_font_family_info_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FontFamilyInfo")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "name", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->name)) return false;
  if (!GetField(env, value, "displayName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->display_name)) return false;
  if (!GetField(env, value, "isMonospace", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_monospace)) return false;
  if (!GetField(env, value, "isAvailable", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_available)) return false;
  return true;
}

inline Value ToValue(const native_font_manager_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_FONT_MANAGER_EVENT_TYPE_FONT_LIST_CHANGED:
      result.Set("type", Value::String("fontListChanged"));
      result.Set("addedFamilies", CopyStringList(event.data.font_list_changed.added_families));
      result.Set("removedFamilies", CopyStringList(event.data.font_list_changed.removed_families));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_secure_read_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("value", Value::String(value.value));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_secure_read_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SecureReadResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "value", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->value)) return false;
  return true;
}

inline Value ToValue(const native_biometric_auth_options_t& value) {
  Value result = Value::Object();
  result.Set("title", Value::String(value.title));
  result.Set("subtitle", Value::String(value.subtitle));
  result.Set("fallbackButtonTitle", Value::String(value.fallback_button_title));
  result.Set("allowDeviceCredential", Value::Bool(value.allow_device_credential));
  result.Set("isConfirmationRequired", Value::Bool(value.is_confirmation_required));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_biometric_auth_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "BiometricAuthOptions")) return false;
  napi_value field = nullptr;
  if (!GetOptionalField(env, value, "title", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->title)) return false;
  if (!GetOptionalField(env, value, "subtitle", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->subtitle)) return false;
  if (!GetOptionalField(env, value, "fallbackButtonTitle", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->fallback_button_title)) return false;
  if (!GetField(env, value, "allowDeviceCredential", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_device_credential)) return false;
  if (!GetField(env, value, "isConfirmationRequired", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_confirmation_required)) return false;
  return true;
}

inline Value ToValue(const native_biometric_auth_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("isAuthenticated", Value::Bool(value.is_authenticated));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_biometric_auth_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "BiometricAuthResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "isAuthenticated", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_authenticated)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_notification_permission_options_t& value) {
  Value result = Value::Object();
  result.Set("allowAlert", Value::Bool(value.allow_alert));
  result.Set("allowSound", Value::Bool(value.allow_sound));
  result.Set("allowBadge", Value::Bool(value.allow_badge));
  result.Set("allowProvisional", Value::Bool(value.allow_provisional));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_notification_permission_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "NotificationPermissionOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "allowAlert", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_alert)) return false;
  if (!GetField(env, value, "allowSound", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_sound)) return false;
  if (!GetField(env, value, "allowBadge", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_badge)) return false;
  if (!GetField(env, value, "allowProvisional", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_provisional)) return false;
  return true;
}

inline Value ToValue(const native_notification_permission_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_notification_permission_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "NotificationPermissionResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  return true;
}

inline Value ToValue(const native_notification_channel_t& value) {
  Value result = Value::Object();
  result.Set("id", Value::String(value.id));
  result.Set("name", Value::String(value.name));
  result.Set("description", Value::String(value.description));
  result.Set("importance", Value::Number(static_cast<double>(value.importance)));
  result.Set("enableSound", Value::Bool(value.enable_sound));
  result.Set("enableVibration", Value::Bool(value.enable_vibration));
  result.Set("showBadge", Value::Bool(value.show_badge));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_notification_channel_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "NotificationChannel")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "id", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->id)) return false;
  if (!GetField(env, value, "name", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->name)) return false;
  if (!GetField(env, value, "description", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->description)) return false;
  if (!GetField(env, value, "importance", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->importance)) return false;
  if (!GetField(env, value, "enableSound", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->enable_sound)) return false;
  if (!GetField(env, value, "enableVibration", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->enable_vibration)) return false;
  if (!GetField(env, value, "showBadge", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->show_badge)) return false;
  return true;
}

inline Value ToValue(const native_notification_request_t& value) {
  Value result = Value::Object();
  result.Set("tag", Value::String(value.tag));
  result.Set("title", Value::String(value.title));
  result.Set("subtitle", Value::String(value.subtitle));
  result.Set("body", Value::String(value.body));
  result.Set("channelId", Value::String(value.channel_id));
  result.Set("payload", Value::String(value.payload));
  result.Set("actions", CopyStringList(value.actions));
  result.Set("isSilent", Value::Bool(value.is_silent));
  result.Set("badgeNumber", Value::Number(static_cast<double>(value.badge_number)));
  result.Set("delayMs", Value::Number(static_cast<double>(value.delay_ms)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_notification_request_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "NotificationRequest")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "tag", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->tag)) return false;
  if (!GetField(env, value, "title", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->title)) return false;
  if (!GetField(env, value, "subtitle", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->subtitle)) return false;
  if (!GetField(env, value, "body", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->body)) return false;
  if (!GetField(env, value, "channelId", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->channel_id)) return false;
  if (!GetField(env, value, "payload", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->payload)) return false;
  if (!GetOptionalField(env, value, "actions", &field)) return false;
  if (field != nullptr && !GetStringList(env, field, arena, &out->actions)) return false;
  if (!GetField(env, value, "isSilent", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_silent)) return false;
  if (!GetField(env, value, "badgeNumber", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->badge_number)) return false;
  if (!GetField(env, value, "delayMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->delay_ms)) return false;
  return true;
}

inline Value ToValue(const native_notification_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_NOTIFICATION_EVENT_TYPE_ACTIVATED:
      result.Set("type", Value::String("activated"));
      result.Set("argument", Value::String(event.data.activated.argument));
      result.Set("tag", Value::String(event.data.activated.tag));
      result.Set("actionIndex", Value::Number(static_cast<double>(event.data.activated.action_index)));
      result.Set("payload", Value::String(event.data.activated.payload));
      break;
    case NATIVE_NOTIFICATION_EVENT_TYPE_SHOWN:
      result.Set("type", Value::String("shown"));
      result.Set("tag", Value::String(event.data.shown.tag));
      break;
    case NATIVE_NOTIFICATION_EVENT_TYPE_CLOSED:
      result.Set("type", Value::String("closed"));
      result.Set("tag", Value::String(event.data.closed.tag));
      result.Set("reason", Value::Number(static_cast<double>(event.data.closed.reason)));
      break;
    case NATIVE_NOTIFICATION_EVENT_TYPE_FAILED:
      result.Set("type", Value::String("failed"));
      result.Set("tag", Value::String(event.data.failed.tag));
      result.Set("message", Value::String(event.data.failed.message));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_capture_source_selection_options_t& value) {
  Value result = Value::Object();
  result.Set("allowDisplays", Value::Bool(value.allow_displays));
  result.Set("allowWindows", Value::Bool(value.allow_windows));
  result.Set("parentWindow", Value::BigInt(value.parent_window));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_capture_source_selection_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "CaptureSourceSelectionOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "allowDisplays", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_displays)) return false;
  if (!GetField(env, value, "allowWindows", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_windows)) return false;
  if (!GetOptionalField(env, value, "parentWindow", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->parent_window)) return false;
  return true;
}

inline Value ToValue(const native_screen_capture_options_t& value) {
  Value result = Value::Object();
  result.Set("includeCursor", Value::Bool(value.include_cursor));
  result.Set("excludeOwnWindows", Value::Bool(value.exclude_own_windows));
  result.Set("cropEnabled", Value::Bool(value.crop_enabled));
  result.Set("crop", ToValue(value.crop));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_screen_capture_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ScreenCaptureOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "includeCursor", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->include_cursor)) return false;
  if (!GetField(env, value, "excludeOwnWindows", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->exclude_own_windows)) return false;
  if (!GetField(env, value, "cropEnabled", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->crop_enabled)) return false;
  if (!GetField(env, value, "crop", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->crop, arena)) return false;
  return true;
}

inline Value ToValue(const native_screen_recording_options_t& value) {
  Value result = Value::Object();
  result.Set("capture", ToValue(value.capture));
  result.Set("frameRate", Value::Number(static_cast<double>(value.frame_rate)));
  result.Set("videoBitrate", Value::Number(static_cast<double>(value.video_bitrate)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_screen_recording_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ScreenRecordingOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "capture", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->capture, arena)) return false;
  if (!GetField(env, value, "frameRate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->frame_rate)) return false;
  if (!GetField(env, value, "videoBitrate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->video_bitrate)) return false;
  return true;
}

inline Value ToValue(const native_screen_recording_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_SCREEN_RECORDING_EVENT_TYPE_STARTED:
      result.Set("type", Value::String("started"));
      break;
    case NATIVE_SCREEN_RECORDING_EVENT_TYPE_COMPLETED:
      result.Set("type", Value::String("completed"));
      result.Set("filePath", Value::String(event.data.completed.file_path));
      result.Set("duration", Value::Number(static_cast<double>(event.data.completed.duration)));
      break;
    case NATIVE_SCREEN_RECORDING_EVENT_TYPE_CANCELLED:
      result.Set("type", Value::String("cancelled"));
      break;
    case NATIVE_SCREEN_RECORDING_EVENT_TYPE_FAILED:
      result.Set("type", Value::String("failed"));
      result.Set("message", Value::String(event.data.failed.message));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_audio_capture_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_AUDIO_CAPTURE_EVENT_TYPE_SAMPLES:
      result.Set("type", Value::String("samples"));
      result.Set("pcmBase64", Value::String(event.data.samples.pcm_base64));
      break;
    case NATIVE_AUDIO_CAPTURE_EVENT_TYPE_STOPPED:
      result.Set("type", Value::String("stopped"));
      result.Set("message", Value::String(event.data.stopped.message));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_text_range_t& value) {
  Value result = Value::Object();
  result.Set("start", Value::Number(static_cast<double>(value.start)));
  result.Set("length", Value::Number(static_cast<double>(value.length)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_text_range_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "TextRange")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "start", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->start)) return false;
  if (!GetField(env, value, "length", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->length)) return false;
  return true;
}

inline Value ToValue(const native_text_measure_options_t& value) {
  Value result = Value::Object();
  result.Set("fontFamily", Value::String(value.font_family));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("fontWeight", Value::Number(static_cast<double>(value.font_weight)));
  result.Set("italic", Value::Bool(value.italic));
  result.Set("maxWidth", Value::Number(static_cast<double>(value.max_width)));
  result.Set("lineLimit", Value::Number(static_cast<double>(value.line_limit)));
  result.Set("lineSpacing", Value::Number(static_cast<double>(value.line_spacing)));
  result.Set("tracking", Value::Number(static_cast<double>(value.tracking)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_text_measure_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "TextMeasureOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "fontFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->font_family)) return false;
  if (!GetField(env, value, "fontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_size)) return false;
  if (!GetField(env, value, "fontWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_weight)) return false;
  if (!GetField(env, value, "italic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->italic)) return false;
  if (!GetField(env, value, "maxWidth", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->max_width)) return false;
  if (!GetField(env, value, "lineLimit", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_limit)) return false;
  if (!GetField(env, value, "lineSpacing", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_spacing)) return false;
  if (!GetField(env, value, "tracking", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->tracking)) return false;
  return true;
}

inline Value ToValue(const native_font_metrics_options_t& value) {
  Value result = Value::Object();
  result.Set("fontFamily", Value::String(value.font_family));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("fontWeight", Value::Number(static_cast<double>(value.font_weight)));
  result.Set("italic", Value::Bool(value.italic));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_font_metrics_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FontMetricsOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "fontFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->font_family)) return false;
  if (!GetField(env, value, "fontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_size)) return false;
  if (!GetField(env, value, "fontWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_weight)) return false;
  if (!GetField(env, value, "italic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->italic)) return false;
  return true;
}

inline Value ToValue(const native_font_metrics_t& value) {
  Value result = Value::Object();
  result.Set("valid", Value::Bool(value.valid));
  result.Set("isFallback", Value::Bool(value.is_fallback));
  result.Set("resolvedFamily", Value::String(value.resolved_family));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("ascent", Value::Number(static_cast<double>(value.ascent)));
  result.Set("descent", Value::Number(static_cast<double>(value.descent)));
  result.Set("leading", Value::Number(static_cast<double>(value.leading)));
  result.Set("lineHeight", Value::Number(static_cast<double>(value.line_height)));
  result.Set("capHeight", Value::Number(static_cast<double>(value.cap_height)));
  result.Set("xHeight", Value::Number(static_cast<double>(value.x_height)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_font_metrics_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FontMetrics")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "valid", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->valid)) return false;
  if (!GetField(env, value, "isFallback", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_fallback)) return false;
  if (!GetField(env, value, "resolvedFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->resolved_family)) return false;
  if (!GetField(env, value, "fontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_size)) return false;
  if (!GetField(env, value, "ascent", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->ascent)) return false;
  if (!GetField(env, value, "descent", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->descent)) return false;
  if (!GetField(env, value, "leading", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->leading)) return false;
  if (!GetField(env, value, "lineHeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_height)) return false;
  if (!GetField(env, value, "capHeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->cap_height)) return false;
  if (!GetField(env, value, "xHeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->x_height)) return false;
  return true;
}

inline Value ToValue(const native_view_frame_update_t& value) {
  Value result = Value::Object();
  result.Set("viewId", Value::Number(static_cast<double>(value.view_id)));
  result.Set("frame", ToValue(value.frame));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_view_frame_update_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ViewFrameUpdate")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "viewId", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->view_id)) return false;
  if (!GetField(env, value, "frame", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->frame, arena)) return false;
  return true;
}

inline Value ToValue(const native_text_run_t& value) {
  Value result = Value::Object();
  result.Set("text", Value::String(value.text));
  result.Set("fontFamily", Value::String(value.font_family));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("fontWeight", Value::Number(static_cast<double>(value.font_weight)));
  result.Set("italic", Value::Bool(value.italic));
  result.Set("underline", Value::Bool(value.underline));
  result.Set("strikethrough", Value::Bool(value.strikethrough));
  result.Set("hasForeground", Value::Bool(value.has_foreground));
  result.Set("foreground", ToValue(value.foreground));
  result.Set("tracking", Value::Number(static_cast<double>(value.tracking)));
  result.Set("linkIndex", Value::Number(static_cast<double>(value.link_index)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_text_run_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "TextRun")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "text", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->text)) return false;
  if (!GetField(env, value, "fontFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->font_family)) return false;
  if (!GetField(env, value, "fontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_size)) return false;
  if (!GetField(env, value, "fontWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_weight)) return false;
  if (!GetField(env, value, "italic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->italic)) return false;
  if (!GetField(env, value, "underline", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->underline)) return false;
  if (!GetField(env, value, "strikethrough", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->strikethrough)) return false;
  if (!GetField(env, value, "hasForeground", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_foreground)) return false;
  if (!GetField(env, value, "foreground", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->foreground, arena)) return false;
  if (!GetField(env, value, "tracking", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->tracking)) return false;
  if (!GetField(env, value, "linkIndex", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->link_index)) return false;
  return true;
}

inline Value ToValue(const native_view_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_VIEW_EVENT_TYPE_FOCUSED:
      result.Set("type", Value::String("focused"));
      break;
    case NATIVE_VIEW_EVENT_TYPE_BLURRED:
      result.Set("type", Value::String("blurred"));
      break;
    case NATIVE_VIEW_EVENT_TYPE_BUTTON_CLICKED:
      result.Set("type", Value::String("buttonClicked"));
      break;
    case NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_CHANGED:
      result.Set("type", Value::String("textFieldChanged"));
      result.Set("text", Value::String(event.data.text_field_changed.text));
      break;
    case NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_SUBMITTED:
      result.Set("type", Value::String("textFieldSubmitted"));
      break;
    case NATIVE_VIEW_EVENT_TYPE_UPDATING:
      result.Set("type", Value::String("updating"));
      break;
    case NATIVE_VIEW_EVENT_TYPE_RESIZED:
      result.Set("type", Value::String("resized"));
      result.Set("newSize", ToValue(event.data.resized.new_size));
      break;
    case NATIVE_VIEW_EVENT_TYPE_POINTER:
      result.Set("type", Value::String("pointer"));
      result.Set("kind", Value::Number(static_cast<double>(event.data.pointer.kind)));
      result.Set("rootX", Value::Number(static_cast<double>(event.data.pointer.root_x)));
      result.Set("rootY", Value::Number(static_cast<double>(event.data.pointer.root_y)));
      result.Set("modifiers", Value::Number(static_cast<double>(event.data.pointer.modifiers)));
      result.Set("clickCount", Value::Number(static_cast<double>(event.data.pointer.click_count)));
      break;
    case NATIVE_VIEW_EVENT_TYPE_SCROLL:
      result.Set("type", Value::String("scroll"));
      result.Set("rootX", Value::Number(static_cast<double>(event.data.scroll.root_x)));
      result.Set("rootY", Value::Number(static_cast<double>(event.data.scroll.root_y)));
      result.Set("deltaX", Value::Number(static_cast<double>(event.data.scroll.delta_x)));
      result.Set("deltaY", Value::Number(static_cast<double>(event.data.scroll.delta_y)));
      result.Set("modifiers", Value::Number(static_cast<double>(event.data.scroll.modifiers)));
      break;
    case NATIVE_VIEW_EVENT_TYPE_KEY:
      result.Set("type", Value::String("key"));
      result.Set("keyCode", Value::Number(static_cast<double>(event.data.key.key_code)));
      result.Set("keyDown", Value::Bool(event.data.key.key_down));
      result.Set("modifiers", Value::Number(static_cast<double>(event.data.key.modifiers)));
      result.Set("characters", Value::String(event.data.key.characters));
      result.Set("request", Value::BigInt(event.data.key.request));
      break;
    case NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CHANGED:
      result.Set("type", Value::String("textViewChanged"));
      result.Set("text", Value::String(event.data.text_view_changed.text));
      break;
    case NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_SUBMITTED:
      result.Set("type", Value::String("textViewSubmitted"));
      break;
    case NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CONTENT_HEIGHT_CHANGED:
      result.Set("type", Value::String("textViewContentHeightChanged"));
      result.Set("contentHeight", Value::Number(static_cast<double>(event.data.text_view_content_height_changed.content_height)));
      break;
    case NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_PASTE_REQUESTED:
      result.Set("type", Value::String("textViewPasteRequested"));
      result.Set("request", Value::BigInt(event.data.text_view_paste_requested.request));
      break;
    default:
      return Value::Null();
  }
  result.Set("viewId", Value::Number(static_cast<double>(event.view_id)));
  return result;
}

inline Value ToValue(const native_path_command_t& value) {
  Value result = Value::Object();
  result.Set("op", Value::Number(static_cast<double>(value.op)));
  result.Set("x1", Value::Number(static_cast<double>(value.x1)));
  result.Set("y1", Value::Number(static_cast<double>(value.y1)));
  result.Set("x2", Value::Number(static_cast<double>(value.x2)));
  result.Set("y2", Value::Number(static_cast<double>(value.y2)));
  result.Set("x3", Value::Number(static_cast<double>(value.x3)));
  result.Set("y3", Value::Number(static_cast<double>(value.y3)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_path_command_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "PathCommand")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "op", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->op)) return false;
  if (!GetField(env, value, "x1", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->x1)) return false;
  if (!GetField(env, value, "y1", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->y1)) return false;
  if (!GetField(env, value, "x2", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->x2)) return false;
  if (!GetField(env, value, "y2", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->y2)) return false;
  if (!GetField(env, value, "x3", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->x3)) return false;
  if (!GetField(env, value, "y3", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->y3)) return false;
  return true;
}

inline Value ToValue(const native_gradient_stop_t& value) {
  Value result = Value::Object();
  result.Set("color", ToValue(value.color));
  result.Set("location", Value::Number(static_cast<double>(value.location)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_gradient_stop_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "GradientStop")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "color", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->color, arena)) return false;
  if (!GetField(env, value, "location", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->location)) return false;
  return true;
}

inline Value ToValue(const native_taskbar_flash_options_t& value) {
  Value result = Value::Object();
  result.Set("target", Value::Number(static_cast<double>(value.target)));
  result.Set("count", Value::Number(static_cast<double>(value.count)));
  result.Set("timeoutMs", Value::Number(static_cast<double>(value.timeout_ms)));
  result.Set("stopOnForeground", Value::Bool(value.stop_on_foreground));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_taskbar_flash_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "TaskbarFlashOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "target", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->target)) return false;
  if (!GetField(env, value, "count", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->count)) return false;
  if (!GetField(env, value, "timeoutMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->timeout_ms)) return false;
  if (!GetField(env, value, "stopOnForeground", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->stop_on_foreground)) return false;
  return true;
}

inline Value ToValue(const native_taskbar_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_TASKBAR_EVENT_TYPE_THUMBNAIL_BUTTON_CLICKED:
      result.Set("type", Value::String("thumbnailButtonClicked"));
      result.Set("buttonId", Value::Number(static_cast<double>(event.data.thumbnail_button_clicked.button_id)));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_window_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_WINDOW_EVENT_TYPE_FOCUSED:
      result.Set("type", Value::String("focused"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_BLURRED:
      result.Set("type", Value::String("blurred"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_MINIMIZED:
      result.Set("type", Value::String("minimized"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_MAXIMIZED:
      result.Set("type", Value::String("maximized"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_RESTORED:
      result.Set("type", Value::String("restored"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_MOVED:
      result.Set("type", Value::String("moved"));
      result.Set("newPosition", ToValue(event.data.moved.new_position));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_RESIZED:
      result.Set("type", Value::String("resized"));
      result.Set("newSize", ToValue(event.data.resized.new_size));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_CREATED:
      result.Set("type", Value::String("created"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_CLOSED:
      result.Set("type", Value::String("closed"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_ENTERED_FULL_SCREEN:
      result.Set("type", Value::String("enteredFullScreen"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_EXITED_FULL_SCREEN:
      result.Set("type", Value::String("exitedFullScreen"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_CLOSE_REQUESTED:
      result.Set("type", Value::String("closeRequested"));
      result.Set("request", Value::BigInt(event.data.close_requested.request));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_PROPERTY_CHANGED:
      result.Set("type", Value::String("propertyChanged"));
      result.Set("property", Value::Number(static_cast<double>(event.data.property_changed.property)));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_OCCLUSION_CHANGED:
      result.Set("type", Value::String("occlusionChanged"));
      result.Set("occlusionState", Value::Number(static_cast<double>(event.data.occlusion_changed.occlusion_state)));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_DOCKED:
      result.Set("type", Value::String("docked"));
      result.Set("side", Value::Number(static_cast<double>(event.data.docked.side)));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_UNDOCKED:
      result.Set("type", Value::String("undocked"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_SCALE_FACTOR_CHANGED:
      result.Set("type", Value::String("scaleFactorChanged"));
      result.Set("scaleFactor", Value::Number(static_cast<double>(event.data.scale_factor_changed.scale_factor)));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_DISMISS_REQUESTED:
      result.Set("type", Value::String("dismissRequested"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_MODIFIERS_CHANGED:
      result.Set("type", Value::String("modifiersChanged"));
      result.Set("modifiers", Value::Number(static_cast<double>(event.data.modifiers_changed.modifiers)));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_SAFE_AREA_INSETS_CHANGED:
      result.Set("type", Value::String("safeAreaInsetsChanged"));
      result.Set("safeAreaInsets", ToValue(event.data.safe_area_insets_changed.safe_area_insets));
      result.Set("keyboardInsets", ToValue(event.data.safe_area_insets_changed.keyboard_insets));
      break;
    default:
      return Value::Null();
  }
  result.Set("windowId", Value::Number(static_cast<double>(event.window_id)));
  return result;
}

inline Value ToValue(const native_web_auth_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("callbackUrl", Value::String(value.callback_url));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_web_auth_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "WebAuthResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "callbackUrl", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->callback_url)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_window_drag_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_WINDOW_DRAG_EVENT_TYPE_MOVED:
      result.Set("type", Value::String("moved"));
      break;
    case NATIVE_WINDOW_DRAG_EVENT_TYPE_ENDED:
      result.Set("type", Value::String("ended"));
      break;
    case NATIVE_WINDOW_DRAG_EVENT_TYPE_CANCELLED:
      result.Set("type", Value::String("cancelled"));
      break;
    default:
      return Value::Null();
  }
  result.Set("windowId", Value::Number(static_cast<double>(event.window_id)));
  result.Set("cursorPosition", ToValue(event.cursor_position));
  return result;
}

inline Value ToValue(const native_drag_source_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_DRAG_SOURCE_EVENT_TYPE_ENDED:
      result.Set("type", Value::String("ended"));
      result.Set("operation", Value::Number(static_cast<double>(event.data.ended.operation)));
      break;
    default:
      return Value::Null();
  }
  result.Set("windowId", Value::Number(static_cast<double>(event.window_id)));
  result.Set("position", ToValue(event.position));
  return result;
}

inline Value ToValue(const native_drop_target_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_DROP_TARGET_EVENT_TYPE_ENTERED:
      result.Set("type", Value::String("entered"));
      break;
    case NATIVE_DROP_TARGET_EVENT_TYPE_MOVED:
      result.Set("type", Value::String("moved"));
      break;
    case NATIVE_DROP_TARGET_EVENT_TYPE_EXITED:
      result.Set("type", Value::String("exited"));
      break;
    case NATIVE_DROP_TARGET_EVENT_TYPE_DROPPED:
      result.Set("type", Value::String("dropped"));
      result.Set("filePaths", CopyStringList(event.data.dropped.file_paths));
      result.Set("text", Value::String(event.data.dropped.text));
      break;
    case NATIVE_DROP_TARGET_EVENT_TYPE_VALIDATING:
      result.Set("type", Value::String("validating"));
      break;
    case NATIVE_DROP_TARGET_EVENT_TYPE_RECEIVING:
      result.Set("type", Value::String("receiving"));
      break;
    case NATIVE_DROP_TARGET_EVENT_TYPE_FAILED:
      result.Set("type", Value::String("failed"));
      result.Set("message", Value::String(event.data.failed.message));
      break;
    default:
      return Value::Null();
  }
  result.Set("windowId", Value::Number(static_cast<double>(event.window_id)));
  result.Set("position", ToValue(event.position));
  return result;
}

inline Value ToValue(const native_popup_layout_result_t& value) {
  Value result = Value::Object();
  result.Set("bounds", ToValue(value.bounds));
  result.Set("resolvedEdge", Value::Number(static_cast<double>(value.resolved_edge)));
  result.Set("arrowOffset", Value::Number(static_cast<double>(value.arrow_offset)));
  result.Set("flipped", Value::Bool(value.flipped));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_popup_layout_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "PopupLayoutResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "bounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->bounds, arena)) return false;
  if (!GetField(env, value, "resolvedEdge", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->resolved_edge)) return false;
  if (!GetField(env, value, "arrowOffset", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->arrow_offset)) return false;
  if (!GetField(env, value, "flipped", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->flipped)) return false;
  return true;
}

inline Value ToValue(const native_menu_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_MENU_EVENT_TYPE_OPENED:
      result.Set("type", Value::String("opened"));
      result.Set("menuId", Value::Number(static_cast<double>(event.data.opened.menu_id)));
      break;
    case NATIVE_MENU_EVENT_TYPE_CLOSED:
      result.Set("type", Value::String("closed"));
      result.Set("menuId", Value::Number(static_cast<double>(event.data.closed.menu_id)));
      break;
    case NATIVE_MENU_EVENT_TYPE_ITEM_CLICKED:
      result.Set("type", Value::String("itemClicked"));
      result.Set("itemId", Value::Number(static_cast<double>(event.data.item_clicked.item_id)));
      break;
    case NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_OPENED:
      result.Set("type", Value::String("itemSubmenuOpened"));
      result.Set("itemId", Value::Number(static_cast<double>(event.data.item_submenu_opened.item_id)));
      break;
    case NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_CLOSED:
      result.Set("type", Value::String("itemSubmenuClosed"));
      result.Set("itemId", Value::Number(static_cast<double>(event.data.item_submenu_closed.item_id)));
      break;
    case NATIVE_MENU_EVENT_TYPE_ITEM_VALIDATING:
      result.Set("type", Value::String("itemValidating"));
      result.Set("itemId", Value::Number(static_cast<double>(event.data.item_validating.item_id)));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_tray_icon_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_TRAY_ICON_EVENT_TYPE_CLICKED:
      result.Set("type", Value::String("clicked"));
      result.Set("trayIconId", Value::Number(static_cast<double>(event.data.clicked.tray_icon_id)));
      break;
    case NATIVE_TRAY_ICON_EVENT_TYPE_RIGHT_CLICKED:
      result.Set("type", Value::String("rightClicked"));
      result.Set("trayIconId", Value::Number(static_cast<double>(event.data.right_clicked.tray_icon_id)));
      break;
    case NATIVE_TRAY_ICON_EVENT_TYPE_DOUBLE_CLICKED:
      result.Set("type", Value::String("doubleClicked"));
      result.Set("trayIconId", Value::Number(static_cast<double>(event.data.double_clicked.tray_icon_id)));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_shortcut_options_t& value) {
  Value result = Value::Object();
  result.Set("accelerator", Value::String(value.accelerator));
  result.Set("description", Value::String(value.description));
  result.Set("scope", Value::Number(static_cast<double>(value.scope)));
  result.Set("enabled", Value::Bool(value.enabled));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_shortcut_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ShortcutOptions")) return false;
  std::vector<Callback*> allocated_callbacks;
  auto fail = [&] { for (Callback* cb : allocated_callbacks) Callback::ReleaseUserData(cb); *out = {}; return false; };
  napi_value field = nullptr;
  if (!GetField(env, value, "accelerator", &field)) return fail();
  if (field != nullptr && !GetString(env, field, arena, &out->accelerator)) return fail();
  if (!GetOptionalField(env, value, "callback", &field)) return fail();
  if (field != nullptr) {
    Callback* callback = nullptr;
    if (!GetCallback(env, field, /*optional=*/true, &callback)) return fail();
    if (callback) allocated_callbacks.push_back(callback);
    out->callback = callback ? +[](void* user_data) { Callback::Dispatch(user_data, {}); } : nullptr;
    out->callback_user_data = callback;
    out->callback_release_user_data = &Callback::ReleaseUserData;
  }
  if (!GetField(env, value, "description", &field)) return fail();
  if (field != nullptr && !GetString(env, field, arena, &out->description)) return fail();
  if (!GetField(env, value, "scope", &field)) return fail();
  if (field != nullptr && !GetNumber(env, field, &out->scope)) return fail();
  if (!GetField(env, value, "enabled", &field)) return fail();
  if (field != nullptr && !GetBool(env, field, &out->enabled)) return fail();
  return true;
}

inline Value ToValue(const native_shortcut_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_SHORTCUT_EVENT_TYPE_ACTIVATED:
      result.Set("type", Value::String("activated"));
      break;
    case NATIVE_SHORTCUT_EVENT_TYPE_REGISTERED:
      result.Set("type", Value::String("registered"));
      break;
    case NATIVE_SHORTCUT_EVENT_TYPE_UNREGISTERED:
      result.Set("type", Value::String("unregistered"));
      break;
    case NATIVE_SHORTCUT_EVENT_TYPE_REGISTRATION_FAILED:
      result.Set("type", Value::String("registrationFailed"));
      result.Set("errorMessage", Value::String(event.data.registration_failed.error_message));
      break;
    case NATIVE_SHORTCUT_EVENT_TYPE_RELEASED:
      result.Set("type", Value::String("released"));
      break;
    default:
      return Value::Null();
  }
  result.Set("shortcutId", Value::Number(static_cast<double>(event.shortcut_id)));
  result.Set("accelerator", Value::String(event.accelerator));
  return result;
}

inline Value ToValue(const native_frontmost_application_t& value) {
  Value result = Value::Object();
  result.Set("processId", Value::Number(static_cast<double>(value.process_id)));
  result.Set("identifier", Value::String(value.identifier));
  result.Set("name", Value::String(value.name));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_frontmost_application_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FrontmostApplication")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "processId", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->process_id)) return false;
  if (!GetField(env, value, "identifier", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->identifier)) return false;
  if (!GetField(env, value, "name", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->name)) return false;
  return true;
}

inline Value ToValue(const native_application_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_APPLICATION_EVENT_TYPE_STARTED:
      result.Set("type", Value::String("started"));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_EXITING:
      result.Set("type", Value::String("exiting"));
      result.Set("exitCode", Value::Number(static_cast<double>(event.data.exiting.exit_code)));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_ACTIVATED:
      result.Set("type", Value::String("activated"));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_DEACTIVATED:
      result.Set("type", Value::String("deactivated"));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_QUIT_REQUESTED:
      result.Set("type", Value::String("quitRequested"));
      result.Set("request", Value::BigInt(event.data.quit_requested.request));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_BRIGHTNESS_CHANGED:
      result.Set("type", Value::String("systemBrightnessChanged"));
      result.Set("brightness", Value::Number(static_cast<double>(event.data.system_brightness_changed.brightness)));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_SECOND_INSTANCE:
      result.Set("type", Value::String("secondInstance"));
      result.Set("arguments", CopyStringList(event.data.second_instance.arguments));
      result.Set("workingDirectory", Value::String(event.data.second_instance.working_directory));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_REOPENED:
      result.Set("type", Value::String("reopened"));
      result.Set("hasVisibleWindows", Value::Bool(event.data.reopened.has_visible_windows));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SHUTDOWN:
      result.Set("type", Value::String("systemShutdown"));
      result.Set("shutdownReason", Value::Number(static_cast<double>(event.data.system_shutdown.shutdown_reason)));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SESSION_CHANGED:
      result.Set("type", Value::String("systemSessionChanged"));
      result.Set("sessionChangeReason", Value::Number(static_cast<double>(event.data.system_session_changed.session_change_reason)));
      result.Set("sessionId", Value::Number(static_cast<double>(event.data.system_session_changed.session_id)));
      break;
    default:
      return Value::Null();
  }
  return result;
}

}  // namespace nativeapi_js
