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
#include "capi/file_lock_c.h"
#include "capi/timer_c.h"
#include "capi/http_client_c.h"
#include "capi/protocol_handler_c.h"
#include "capi/app_info_c.h"
#include "capi/device_info_c.h"
#include "capi/network_monitor_c.h"
#include "capi/power_monitor_c.h"
#include "capi/system_typography_c.h"
#include "capi/system_colors_c.h"
#include "capi/font_manager_c.h"
#include "capi/preferences_c.h"
#include "capi/secure_storage_c.h"
#include "capi/biometric_auth_c.h"
#include "capi/barcode_scanner_c.h"
#include "capi/location_manager_c.h"
#include "capi/sensor_manager_c.h"
#include "capi/launch_at_login_c.h"
#include "capi/message_dialog_c.h"
#include "capi/file_dialog_c.h"
#include "capi/contact_picker_c.h"
#include "capi/notification_manager_c.h"
#include "capi/image_c.h"
#include "capi/media_library_c.h"
#include "capi/media_picker_c.h"
#include "capi/permission_manager_c.h"
#include "capi/capture_source_c.h"
#include "capi/screen_capturer_c.h"
#include "capi/screen_recorder_c.h"
#include "capi/audio_capturer_c.h"
#include "capi/audio_session_c.h"
#include "capi/audio_player_c.h"
#include "capi/audio_recorder_c.h"
#include "capi/speech_synthesizer_c.h"
#include "capi/speech_recognizer_c.h"
#include "capi/haptics_c.h"
#include "capi/share_manager_c.h"
#include "capi/media_session_c.h"
#include "capi/bluetooth_le_c.h"
#include "capi/nfc_c.h"
#include "capi/background_task_c.h"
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
inline Value ToValue(const native_file_import_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_file_import_result_t* out, Arena& arena);
inline Value ToValue(const native_file_watch_event_t& event);
inline Value ToValue(const native_timer_event_t& event);
inline Value ToValue(const native_frame_clock_event_t& event);
inline Value ToValue(const native_http_request_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_http_request_options_t* out, Arena& arena);
inline Value ToValue(const native_http_response_t& value);
inline bool FromJs(napi_env env, napi_value value, native_http_response_t* out, Arena& arena);
inline Value ToValue(const native_http_client_event_t& event);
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
inline Value ToValue(const native_system_color_entry_t& value);
inline bool FromJs(napi_env env, napi_value value, native_system_color_entry_t* out, Arena& arena);
inline Value ToValue(const native_system_colors_snapshot_t& value);
inline bool FromJs(napi_env env, napi_value value, native_system_colors_snapshot_t* out, Arena& arena);
inline Value ToValue(const native_system_colors_event_t& event);
inline Value ToValue(const native_font_family_info_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_family_info_t* out, Arena& arena);
inline Value ToValue(const native_font_match_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_match_options_t* out, Arena& arena);
inline Value ToValue(const native_font_match_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_match_result_t* out, Arena& arena);
inline Value ToValue(const native_font_face_info_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_face_info_t* out, Arena& arena);
inline Value ToValue(const native_font_family_capabilities_t& value);
inline bool FromJs(napi_env env, napi_value value, native_font_family_capabilities_t* out, Arena& arena);
inline Value ToValue(const native_font_manager_event_t& event);
inline Value ToValue(const native_secure_read_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_secure_read_result_t* out, Arena& arena);
inline Value ToValue(const native_biometric_auth_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_biometric_auth_options_t* out, Arena& arena);
inline Value ToValue(const native_biometric_auth_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_biometric_auth_result_t* out, Arena& arena);
inline Value ToValue(const native_barcode_scan_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_barcode_scan_options_t* out, Arena& arena);
inline Value ToValue(const native_location_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_location_options_t* out, Arena& arena);
inline Value ToValue(const native_location_t& value);
inline bool FromJs(napi_env env, napi_value value, native_location_t* out, Arena& arena);
inline Value ToValue(const native_location_query_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_location_query_result_t* out, Arena& arena);
inline Value ToValue(const native_location_event_t& event);
inline Value ToValue(const native_sensor_event_t& event);
inline Value ToValue(const native_notification_permission_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_permission_options_t* out, Arena& arena);
inline Value ToValue(const native_notification_permission_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_permission_result_t* out, Arena& arena);
inline Value ToValue(const native_notification_channel_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_channel_t* out, Arena& arena);
inline Value ToValue(const native_notification_request_t& value);
inline bool FromJs(napi_env env, napi_value value, native_notification_request_t* out, Arena& arena);
inline Value ToValue(const native_notification_event_t& event);
inline Value ToValue(const native_image_rgba_buffer_t& value);
inline bool FromJs(napi_env env, napi_value value, native_image_rgba_buffer_t* out, Arena& arena);
inline Value ToValue(const native_media_save_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_media_save_result_t* out, Arena& arena);
inline Value ToValue(const native_media_pick_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_media_pick_options_t* out, Arena& arena);
inline Value ToValue(const native_camera_capture_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_camera_capture_options_t* out, Arena& arena);
inline Value ToValue(const native_camera_capture_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_camera_capture_result_t* out, Arena& arena);
inline Value ToValue(const native_permission_request_item_t& value);
inline bool FromJs(napi_env env, napi_value value, native_permission_request_item_t* out, Arena& arena);
inline Value ToValue(const native_permission_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_permission_result_t* out, Arena& arena);
inline Value ToValue(const native_view_capture_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_view_capture_options_t* out, Arena& arena);
inline Value ToValue(const native_view_capture_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_view_capture_result_t* out, Arena& arena);
inline Value ToValue(const native_capture_source_selection_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_capture_source_selection_options_t* out, Arena& arena);
inline Value ToValue(const native_screen_capture_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_screen_capture_options_t* out, Arena& arena);
inline Value ToValue(const native_screen_recording_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_screen_recording_options_t* out, Arena& arena);
inline Value ToValue(const native_screen_recording_event_t& event);
inline Value ToValue(const native_audio_capture_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_audio_capture_options_t* out, Arena& arena);
inline Value ToValue(const native_audio_capture_event_t& event);
inline Value ToValue(const native_audio_session_event_t& event);
inline Value ToValue(const native_audio_player_event_t& event);
inline Value ToValue(const native_audio_file_record_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_audio_file_record_options_t* out, Arena& arena);
inline Value ToValue(const native_audio_stream_record_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_audio_stream_record_options_t* out, Arena& arena);
inline Value ToValue(const native_audio_recorder_event_t& event);
inline Value ToValue(const native_speech_synthesis_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_speech_synthesis_options_t* out, Arena& arena);
inline Value ToValue(const native_speech_synthesizer_event_t& event);
inline Value ToValue(const native_speech_authorization_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_speech_authorization_result_t* out, Arena& arena);
inline Value ToValue(const native_speech_recognition_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_speech_recognition_options_t* out, Arena& arena);
inline Value ToValue(const native_speech_recognizer_event_t& event);
inline Value ToValue(const native_share_content_t& value);
inline bool FromJs(napi_env env, napi_value value, native_share_content_t* out, Arena& arena);
inline Value ToValue(const native_share_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_share_result_t* out, Arena& arena);
inline Value ToValue(const native_now_playing_metadata_t& value);
inline bool FromJs(napi_env env, napi_value value, native_now_playing_metadata_t* out, Arena& arena);
inline Value ToValue(const native_media_session_event_t& event);
inline Value ToValue(const native_ble_peripheral_event_t& event);
inline Value ToValue(const native_ble_event_t& event);
inline Value ToValue(const native_nfc_ndef_record_t& value);
inline bool FromJs(napi_env env, napi_value value, native_nfc_ndef_record_t* out, Arena& arena);
inline Value ToValue(const native_nfc_event_t& event);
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
inline Value ToValue(const native_text_layout_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_text_layout_options_t* out, Arena& arena);
inline Value ToValue(const native_text_layout_metrics_t& value);
inline bool FromJs(napi_env env, napi_value value, native_text_layout_metrics_t* out, Arena& arena);
inline Value ToValue(const native_text_metrics_t& value);
inline bool FromJs(napi_env env, napi_value value, native_text_metrics_t* out, Arena& arena);
inline Value ToValue(const native_view_text_diagnostics_t& value);
inline bool FromJs(napi_env env, napi_value value, native_view_text_diagnostics_t* out, Arena& arena);
inline Value ToValue(const native_view_diagnostics_t& value);
inline bool FromJs(napi_env env, napi_value value, native_view_diagnostics_t* out, Arena& arena);
inline Value ToValue(const native_control_measure_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_control_measure_options_t* out, Arena& arena);
inline Value ToValue(const native_control_measure_result_t& value);
inline bool FromJs(napi_env env, napi_value value, native_control_measure_result_t* out, Arena& arena);
inline Value ToValue(const native_view_interaction_state_t& value);
inline bool FromJs(napi_env env, napi_value value, native_view_interaction_state_t* out, Arena& arena);
inline Value ToValue(const native_view_event_t& event);
inline Value ToValue(const native_path_command_t& value);
inline bool FromJs(napi_env env, napi_value value, native_path_command_t* out, Arena& arena);
inline Value ToValue(const native_gradient_stop_t& value);
inline bool FromJs(napi_env env, napi_value value, native_gradient_stop_t* out, Arena& arena);
inline Value ToValue(const native_stroke_dash_t& value);
inline bool FromJs(napi_env env, napi_value value, native_stroke_dash_t* out, Arena& arena);
inline Value ToValue(const native_canvas_stroke_style_t& value);
inline bool FromJs(napi_env env, napi_value value, native_canvas_stroke_style_t* out, Arena& arena);
inline Value ToValue(const native_taskbar_flash_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_taskbar_flash_options_t* out, Arena& arena);
inline Value ToValue(const native_taskbar_event_t& event);
inline Value ToValue(const native_popup_window_options_t& value);
inline bool FromJs(napi_env env, napi_value value, native_popup_window_options_t* out, Arena& arena);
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
inline Value ToValue(const native_application_metadata_t& value);
inline bool FromJs(napi_env env, napi_value value, native_application_metadata_t* out, Arena& arena);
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

inline Value ToValue(const native_file_import_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("localPath", Value::String(value.local_path));
  result.Set("displayName", Value::String(value.display_name));
  result.Set("mimeType", Value::String(value.mime_type));
  result.Set("byteSize", Value::Number(static_cast<double>(value.byte_size)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_file_import_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FileImportResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "localPath", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->local_path)) return false;
  if (!GetField(env, value, "displayName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->display_name)) return false;
  if (!GetField(env, value, "mimeType", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->mime_type)) return false;
  if (!GetField(env, value, "byteSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->byte_size)) return false;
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

inline Value ToValue(const native_timer_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_TIMER_EVENT_TYPE_TICK:
      result.Set("type", Value::String("tick"));
      break;
    default:
      return Value::Null();
  }
  result.Set("timerId", Value::Number(static_cast<double>(event.timer_id)));
  return result;
}

inline Value ToValue(const native_frame_clock_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_FRAME_CLOCK_EVENT_TYPE_TICK:
      result.Set("type", Value::String("tick"));
      break;
    default:
      return Value::Null();
  }
  result.Set("frameClockId", Value::Number(static_cast<double>(event.frame_clock_id)));
  result.Set("frameCount", Value::Number(static_cast<double>(event.frame_count)));
  result.Set("deltaSeconds", Value::Number(static_cast<double>(event.delta_seconds)));
  return result;
}

inline Value ToValue(const native_http_request_options_t& value) {
  Value result = Value::Object();
  result.Set("method", Value::Number(static_cast<double>(value.method)));
  result.Set("headers", CopyStringMap(value.headers));
  result.Set("rangeStart", Value::Number(static_cast<double>(value.range_start)));
  result.Set("rangeEnd", Value::Number(static_cast<double>(value.range_end)));
  result.Set("timeoutMs", Value::Number(static_cast<double>(value.timeout_ms)));
  result.Set("maxResponseBytes", Value::Number(static_cast<double>(value.max_response_bytes)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_http_request_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "HttpRequestOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "method", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->method)) return false;
  if (!GetField(env, value, "headers", &field)) return false;
  if (field != nullptr && !GetStringMap(env, field, arena, &out->headers)) return false;
  if (!GetField(env, value, "rangeStart", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->range_start)) return false;
  if (!GetField(env, value, "rangeEnd", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->range_end)) return false;
  if (!GetField(env, value, "timeoutMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->timeout_ms)) return false;
  if (!GetField(env, value, "maxResponseBytes", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->max_response_bytes)) return false;
  return true;
}

inline Value ToValue(const native_http_response_t& value) {
  Value result = Value::Object();
  result.Set("statusCode", Value::Number(static_cast<double>(value.status_code)));
  result.Set("headers", CopyStringMap(value.headers));
  result.Set("body", CopyBytes(value.body));
  result.Set("contentLength", Value::Number(static_cast<double>(value.content_length)));
  result.Set("bytesReceived", Value::Number(static_cast<double>(value.bytes_received)));
  result.Set("error", Value::Number(static_cast<double>(value.error)));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_http_response_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "HttpResponse")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "statusCode", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status_code)) return false;
  if (!GetField(env, value, "headers", &field)) return false;
  if (field != nullptr && !GetStringMap(env, field, arena, &out->headers)) return false;
  if (!GetField(env, value, "body", &field)) return false;
  if (field != nullptr && !GetBytes(env, field, arena, &out->body)) return false;
  if (!GetField(env, value, "contentLength", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->content_length)) return false;
  if (!GetField(env, value, "bytesReceived", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->bytes_received)) return false;
  if (!GetField(env, value, "error", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->error)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_http_client_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_HTTP_CLIENT_EVENT_TYPE_PROGRESS:
      result.Set("type", Value::String("progress"));
      result.Set("bytesReceived", Value::Number(static_cast<double>(event.data.progress.bytes_received)));
      result.Set("contentLength", Value::Number(static_cast<double>(event.data.progress.content_length)));
      break;
    case NATIVE_HTTP_CLIENT_EVENT_TYPE_RESPONSE:
      result.Set("type", Value::String("response"));
      result.Set("statusCode", Value::Number(static_cast<double>(event.data.response.status_code)));
      result.Set("headers", CopyStringMap(event.data.response.headers));
      result.Set("body", CopyBytes(event.data.response.body));
      result.Set("contentLength", Value::Number(static_cast<double>(event.data.response.content_length)));
      result.Set("bytesReceived", Value::Number(static_cast<double>(event.data.response.bytes_received)));
      result.Set("error", Value::Number(static_cast<double>(event.data.response.error)));
      result.Set("errorMessage", Value::String(event.data.response.error_message));
      result.Set("response", ToValue(event.data.response.response));
      break;
    default:
      return Value::Null();
  }
  result.Set("clientId", Value::Number(static_cast<double>(event.client_id)));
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

inline Value ToValue(const native_system_color_entry_t& value) {
  Value result = Value::Object();
  result.Set("available", Value::Bool(value.available));
  result.Set("color", ToValue(value.color));
  result.Set("source", Value::Number(static_cast<double>(value.source)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_system_color_entry_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SystemColorEntry")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "available", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->available)) return false;
  if (!GetField(env, value, "color", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->color, arena)) return false;
  if (!GetField(env, value, "source", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->source)) return false;
  return true;
}

inline Value ToValue(const native_system_colors_snapshot_t& value) {
  Value result = Value::Object();
  result.Set("valid", Value::Bool(value.valid));
  result.Set("windowId", Value::Number(static_cast<double>(value.window_id)));
  result.Set("backend", Value::Number(static_cast<double>(value.backend)));
  result.Set("colorSpace", Value::Number(static_cast<double>(value.color_space)));
  result.Set("effectiveBrightness", Value::Number(static_cast<double>(value.effective_brightness)));
  result.Set("highContrast", Value::Bool(value.high_contrast));
  result.Set("windowActive", Value::Bool(value.window_active));
  result.Set("perWindowAppearanceSupported", Value::Bool(value.per_window_appearance_supported));
  result.Set("primaryText", ToValue(value.primary_text));
  result.Set("secondaryText", ToValue(value.secondary_text));
  result.Set("disabledText", ToValue(value.disabled_text));
  result.Set("windowBackground", ToValue(value.window_background));
  result.Set("controlBackground", ToValue(value.control_background));
  result.Set("separator", ToValue(value.separator));
  result.Set("accent", ToValue(value.accent));
  result.Set("selectedBackground", ToValue(value.selected_background));
  result.Set("selectedText", ToValue(value.selected_text));
  result.Set("unfocusedSelectedBackground", ToValue(value.unfocused_selected_background));
  result.Set("unfocusedSelectedText", ToValue(value.unfocused_selected_text));
  result.Set("focusRing", ToValue(value.focus_ring));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_system_colors_snapshot_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SystemColorsSnapshot")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "valid", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->valid)) return false;
  if (!GetField(env, value, "windowId", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->window_id)) return false;
  if (!GetField(env, value, "backend", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->backend)) return false;
  if (!GetField(env, value, "colorSpace", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->color_space)) return false;
  if (!GetField(env, value, "effectiveBrightness", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->effective_brightness)) return false;
  if (!GetField(env, value, "highContrast", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->high_contrast)) return false;
  if (!GetField(env, value, "windowActive", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->window_active)) return false;
  if (!GetField(env, value, "perWindowAppearanceSupported", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->per_window_appearance_supported)) return false;
  if (!GetField(env, value, "primaryText", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->primary_text, arena)) return false;
  if (!GetField(env, value, "secondaryText", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->secondary_text, arena)) return false;
  if (!GetField(env, value, "disabledText", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->disabled_text, arena)) return false;
  if (!GetField(env, value, "windowBackground", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->window_background, arena)) return false;
  if (!GetField(env, value, "controlBackground", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->control_background, arena)) return false;
  if (!GetField(env, value, "separator", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->separator, arena)) return false;
  if (!GetField(env, value, "accent", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->accent, arena)) return false;
  if (!GetField(env, value, "selectedBackground", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->selected_background, arena)) return false;
  if (!GetField(env, value, "selectedText", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->selected_text, arena)) return false;
  if (!GetField(env, value, "unfocusedSelectedBackground", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->unfocused_selected_background, arena)) return false;
  if (!GetField(env, value, "unfocusedSelectedText", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->unfocused_selected_text, arena)) return false;
  if (!GetField(env, value, "focusRing", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->focus_ring, arena)) return false;
  return true;
}

inline Value ToValue(const native_system_colors_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_SYSTEM_COLORS_EVENT_TYPE_CHANGED:
      result.Set("type", Value::String("changed"));
      result.Set("windowId", Value::Number(static_cast<double>(event.data.changed.window_id)));
      result.Set("changeReason", Value::Number(static_cast<double>(event.data.changed.change_reason)));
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

inline Value ToValue(const native_font_match_options_t& value) {
  Value result = Value::Object();
  result.Set("fontFamily", Value::String(value.font_family));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("fontWeight", Value::Number(static_cast<double>(value.font_weight)));
  result.Set("italic", Value::Bool(value.italic));
  result.Set("sampleText", Value::String(value.sample_text));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_font_match_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FontMatchOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "fontFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->font_family)) return false;
  if (!GetField(env, value, "fontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_size)) return false;
  if (!GetField(env, value, "fontWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_weight)) return false;
  if (!GetField(env, value, "italic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->italic)) return false;
  if (!GetField(env, value, "sampleText", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->sample_text)) return false;
  return true;
}

inline Value ToValue(const native_font_match_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("isAvailable", Value::Bool(value.is_available));
  result.Set("backend", Value::String(value.backend));
  result.Set("requestedFamily", Value::String(value.requested_family));
  result.Set("resolvedFamily", Value::String(value.resolved_family));
  result.Set("resolvedFace", Value::String(value.resolved_face));
  result.Set("postscriptName", Value::String(value.postscript_name));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("requestedWeight", Value::Number(static_cast<double>(value.requested_weight)));
  result.Set("resolvedWeight", Value::Number(static_cast<double>(value.resolved_weight)));
  result.Set("requestedItalic", Value::Bool(value.requested_italic));
  result.Set("resolvedItalic", Value::Bool(value.resolved_italic));
  result.Set("isVariableFont", Value::Bool(value.is_variable_font));
  result.Set("isSyntheticBold", Value::Bool(value.is_synthetic_bold));
  result.Set("isSyntheticItalic", Value::Bool(value.is_synthetic_italic));
  result.Set("isFamilyFallback", Value::Bool(value.is_family_fallback));
  result.Set("isWeightApproximated", Value::Bool(value.is_weight_approximated));
  result.Set("isGlyphFallback", Value::Bool(value.is_glyph_fallback));
  result.Set("isFallback", Value::Bool(value.is_fallback));
  result.Set("fallbackGranularity", Value::Number(static_cast<double>(value.fallback_granularity)));
  result.Set("glyphFallbackFamilies", CopyStringList(value.glyph_fallback_families));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_font_match_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FontMatchResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "isAvailable", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_available)) return false;
  if (!GetField(env, value, "backend", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->backend)) return false;
  if (!GetField(env, value, "requestedFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->requested_family)) return false;
  if (!GetField(env, value, "resolvedFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->resolved_family)) return false;
  if (!GetField(env, value, "resolvedFace", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->resolved_face)) return false;
  if (!GetField(env, value, "postscriptName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->postscript_name)) return false;
  if (!GetField(env, value, "fontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->font_size)) return false;
  if (!GetField(env, value, "requestedWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->requested_weight)) return false;
  if (!GetField(env, value, "resolvedWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->resolved_weight)) return false;
  if (!GetField(env, value, "requestedItalic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->requested_italic)) return false;
  if (!GetField(env, value, "resolvedItalic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->resolved_italic)) return false;
  if (!GetField(env, value, "isVariableFont", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_variable_font)) return false;
  if (!GetField(env, value, "isSyntheticBold", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_synthetic_bold)) return false;
  if (!GetField(env, value, "isSyntheticItalic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_synthetic_italic)) return false;
  if (!GetField(env, value, "isFamilyFallback", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_family_fallback)) return false;
  if (!GetField(env, value, "isWeightApproximated", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_weight_approximated)) return false;
  if (!GetField(env, value, "isGlyphFallback", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_glyph_fallback)) return false;
  if (!GetField(env, value, "isFallback", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_fallback)) return false;
  if (!GetField(env, value, "fallbackGranularity", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->fallback_granularity)) return false;
  if (!GetOptionalField(env, value, "glyphFallbackFamilies", &field)) return false;
  if (field != nullptr && !GetStringList(env, field, arena, &out->glyph_fallback_families)) return false;
  return true;
}

inline Value ToValue(const native_font_face_info_t& value) {
  Value result = Value::Object();
  result.Set("isAvailable", Value::Bool(value.is_available));
  result.Set("familyName", Value::String(value.family_name));
  result.Set("faceName", Value::String(value.face_name));
  result.Set("postscriptName", Value::String(value.postscript_name));
  result.Set("weight", Value::Number(static_cast<double>(value.weight)));
  result.Set("italic", Value::Bool(value.italic));
  result.Set("isVariable", Value::Bool(value.is_variable));
  result.Set("minWeight", Value::Number(static_cast<double>(value.min_weight)));
  result.Set("maxWeight", Value::Number(static_cast<double>(value.max_weight)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_font_face_info_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FontFaceInfo")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "isAvailable", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_available)) return false;
  if (!GetField(env, value, "familyName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->family_name)) return false;
  if (!GetField(env, value, "faceName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->face_name)) return false;
  if (!GetField(env, value, "postscriptName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->postscript_name)) return false;
  if (!GetField(env, value, "weight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->weight)) return false;
  if (!GetField(env, value, "italic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->italic)) return false;
  if (!GetField(env, value, "isVariable", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_variable)) return false;
  if (!GetField(env, value, "minWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->min_weight)) return false;
  if (!GetField(env, value, "maxWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->max_weight)) return false;
  return true;
}

inline Value ToValue(const native_font_family_capabilities_t& value) {
  Value result = Value::Object();
  result.Set("isAvailable", Value::Bool(value.is_available));
  result.Set("backend", Value::String(value.backend));
  result.Set("requestedFamily", Value::String(value.requested_family));
  result.Set("resolvedFamily", Value::String(value.resolved_family));
  result.Set("weightMatchingMode", Value::Number(static_cast<double>(value.weight_matching_mode)));
  result.Set("isVariableWeight", Value::Bool(value.is_variable_weight));
  result.Set("minWeight", Value::Number(static_cast<double>(value.min_weight)));
  result.Set("maxWeight", Value::Number(static_cast<double>(value.max_weight)));
  result.Set("supportsItalic", Value::Bool(value.supports_italic));
  result.Set("fallbackGranularity", Value::Number(static_cast<double>(value.fallback_granularity)));
  result.Set("faceCount", Value::Number(static_cast<double>(value.face_count)));
  result.Set("faceNames", CopyStringList(value.face_names));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_font_family_capabilities_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "FontFamilyCapabilities")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "isAvailable", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_available)) return false;
  if (!GetField(env, value, "backend", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->backend)) return false;
  if (!GetField(env, value, "requestedFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->requested_family)) return false;
  if (!GetField(env, value, "resolvedFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->resolved_family)) return false;
  if (!GetField(env, value, "weightMatchingMode", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->weight_matching_mode)) return false;
  if (!GetField(env, value, "isVariableWeight", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_variable_weight)) return false;
  if (!GetField(env, value, "minWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->min_weight)) return false;
  if (!GetField(env, value, "maxWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->max_weight)) return false;
  if (!GetField(env, value, "supportsItalic", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->supports_italic)) return false;
  if (!GetField(env, value, "fallbackGranularity", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->fallback_granularity)) return false;
  if (!GetField(env, value, "faceCount", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->face_count)) return false;
  if (!GetOptionalField(env, value, "faceNames", &field)) return false;
  if (field != nullptr && !GetStringList(env, field, arena, &out->face_names)) return false;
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

inline Value ToValue(const native_barcode_scan_options_t& value) {
  Value result = Value::Object();
  result.Set("formatMask", Value::Number(static_cast<double>(value.format_mask)));
  result.Set("allowGalleryImport", Value::Bool(value.allow_gallery_import));
  result.Set("enableAutoZoom", Value::Bool(value.enable_auto_zoom));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_barcode_scan_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "BarcodeScanOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "formatMask", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->format_mask)) return false;
  if (!GetField(env, value, "allowGalleryImport", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_gallery_import)) return false;
  if (!GetField(env, value, "enableAutoZoom", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->enable_auto_zoom)) return false;
  return true;
}

inline Value ToValue(const native_location_options_t& value) {
  Value result = Value::Object();
  result.Set("accuracy", Value::Number(static_cast<double>(value.accuracy)));
  result.Set("distanceFilterMeters", Value::Number(static_cast<double>(value.distance_filter_meters)));
  result.Set("intervalMs", Value::Number(static_cast<double>(value.interval_ms)));
  result.Set("timeoutMs", Value::Number(static_cast<double>(value.timeout_ms)));
  result.Set("allowBackground", Value::Bool(value.allow_background));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_location_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "LocationOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "accuracy", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->accuracy)) return false;
  if (!GetField(env, value, "distanceFilterMeters", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->distance_filter_meters)) return false;
  if (!GetField(env, value, "intervalMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->interval_ms)) return false;
  if (!GetField(env, value, "timeoutMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->timeout_ms)) return false;
  if (!GetField(env, value, "allowBackground", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->allow_background)) return false;
  return true;
}

inline Value ToValue(const native_location_t& value) {
  Value result = Value::Object();
  result.Set("latitude", Value::Number(static_cast<double>(value.latitude)));
  result.Set("longitude", Value::Number(static_cast<double>(value.longitude)));
  result.Set("altitude", Value::Number(static_cast<double>(value.altitude)));
  result.Set("horizontalAccuracy", Value::Number(static_cast<double>(value.horizontal_accuracy)));
  result.Set("verticalAccuracy", Value::Number(static_cast<double>(value.vertical_accuracy)));
  result.Set("speedMps", Value::Number(static_cast<double>(value.speed_mps)));
  result.Set("courseDegrees", Value::Number(static_cast<double>(value.course_degrees)));
  result.Set("timestampMs", Value::Number(static_cast<double>(value.timestamp_ms)));
  result.Set("isMock", Value::Bool(value.is_mock));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_location_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "Location")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "latitude", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->latitude)) return false;
  if (!GetField(env, value, "longitude", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->longitude)) return false;
  if (!GetField(env, value, "altitude", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->altitude)) return false;
  if (!GetField(env, value, "horizontalAccuracy", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->horizontal_accuracy)) return false;
  if (!GetField(env, value, "verticalAccuracy", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->vertical_accuracy)) return false;
  if (!GetField(env, value, "speedMps", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->speed_mps)) return false;
  if (!GetField(env, value, "courseDegrees", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->course_degrees)) return false;
  if (!GetField(env, value, "timestampMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->timestamp_ms)) return false;
  if (!GetField(env, value, "isMock", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_mock)) return false;
  return true;
}

inline Value ToValue(const native_location_query_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("location", ToValue(value.location));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_location_query_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "LocationQueryResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "location", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->location, arena)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_location_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_LOCATION_EVENT_TYPE_UPDATED:
      result.Set("type", Value::String("updated"));
      result.Set("location", ToValue(event.data.updated.location));
      break;
    case NATIVE_LOCATION_EVENT_TYPE_FAILED:
      result.Set("type", Value::String("failed"));
      result.Set("status", Value::Number(static_cast<double>(event.data.failed.status)));
      result.Set("message", Value::String(event.data.failed.message));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_sensor_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_SENSOR_EVENT_TYPE_VECTOR:
      result.Set("type", Value::String("vector"));
      result.Set("x", Value::Number(static_cast<double>(event.data.vector.x)));
      result.Set("y", Value::Number(static_cast<double>(event.data.vector.y)));
      result.Set("z", Value::Number(static_cast<double>(event.data.vector.z)));
      break;
    case NATIVE_SENSOR_EVENT_TYPE_PROXIMITY:
      result.Set("type", Value::String("proximity"));
      result.Set("isNear", Value::Bool(event.data.proximity.is_near));
      result.Set("distanceCm", Value::Number(static_cast<double>(event.data.proximity.distance_cm)));
      break;
    case NATIVE_SENSOR_EVENT_TYPE_SCALAR:
      result.Set("type", Value::String("scalar"));
      result.Set("value", Value::Number(static_cast<double>(event.data.scalar.value)));
      break;
    default:
      return Value::Null();
  }
  result.Set("sensorType", Value::Number(static_cast<double>(event.sensor_type)));
  result.Set("sensorTimestampNs", Value::Number(static_cast<double>(event.sensor_timestamp_ns)));
  return result;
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

inline Value ToValue(const native_image_rgba_buffer_t& value) {
  Value result = Value::Object();
  result.Set("width", Value::Number(static_cast<double>(value.width)));
  result.Set("height", Value::Number(static_cast<double>(value.height)));
  result.Set("pixels", CopyBytes(value.pixels));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_image_rgba_buffer_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ImageRGBABuffer")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "width", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->width)) return false;
  if (!GetField(env, value, "height", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->height)) return false;
  if (!GetField(env, value, "pixels", &field)) return false;
  if (field != nullptr && !GetBytes(env, field, arena, &out->pixels)) return false;
  return true;
}

inline Value ToValue(const native_media_save_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("assetUri", Value::String(value.asset_uri));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_media_save_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "MediaSaveResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "assetUri", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->asset_uri)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_media_pick_options_t& value) {
  Value result = Value::Object();
  result.Set("filter", Value::Number(static_cast<double>(value.filter)));
  result.Set("maxSelection", Value::Number(static_cast<double>(value.max_selection)));
  result.Set("includeLivePhoto", Value::Bool(value.include_live_photo));
  result.Set("maxDimensionPx", Value::Number(static_cast<double>(value.max_dimension_px)));
  result.Set("imageQuality", Value::Number(static_cast<double>(value.image_quality)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_media_pick_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "MediaPickOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "filter", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->filter)) return false;
  if (!GetField(env, value, "maxSelection", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->max_selection)) return false;
  if (!GetField(env, value, "includeLivePhoto", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->include_live_photo)) return false;
  if (!GetField(env, value, "maxDimensionPx", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->max_dimension_px)) return false;
  if (!GetField(env, value, "imageQuality", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->image_quality)) return false;
  return true;
}

inline Value ToValue(const native_camera_capture_options_t& value) {
  Value result = Value::Object();
  result.Set("captureType", Value::Number(static_cast<double>(value.capture_type)));
  result.Set("preferredCamera", Value::Number(static_cast<double>(value.preferred_camera)));
  result.Set("maxVideoDurationSeconds", Value::Number(static_cast<double>(value.max_video_duration_seconds)));
  result.Set("imageQuality", Value::Number(static_cast<double>(value.image_quality)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_camera_capture_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "CameraCaptureOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "captureType", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->capture_type)) return false;
  if (!GetField(env, value, "preferredCamera", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->preferred_camera)) return false;
  if (!GetField(env, value, "maxVideoDurationSeconds", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->max_video_duration_seconds)) return false;
  if (!GetField(env, value, "imageQuality", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->image_quality)) return false;
  return true;
}

inline Value ToValue(const native_camera_capture_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("asset", Value::BigInt(value.asset));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_camera_capture_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "CameraCaptureResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetOptionalField(env, value, "asset", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->asset)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_permission_request_item_t& value) {
  Value result = Value::Object();
  result.Set("permission", Value::Number(static_cast<double>(value.permission)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_permission_request_item_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "PermissionRequestItem")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "permission", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->permission)) return false;
  return true;
}

inline Value ToValue(const native_permission_result_t& value) {
  Value result = Value::Object();
  result.Set("permission", Value::Number(static_cast<double>(value.permission)));
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_permission_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "PermissionResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "permission", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->permission)) return false;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_view_capture_options_t& value) {
  Value result = Value::Object();
  result.Set("method", Value::Number(static_cast<double>(value.method)));
  result.Set("windowSource", Value::BigInt(value.window_source));
  result.Set("clipToAncestors", Value::Bool(value.clip_to_ancestors));
  result.Set("preserveTransparency", Value::Bool(value.preserve_transparency));
  result.Set("includeCursor", Value::Bool(value.include_cursor));
  result.Set("regionEnabled", Value::Bool(value.region_enabled));
  result.Set("region", ToValue(value.region));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_view_capture_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ViewCaptureOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "method", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->method)) return false;
  if (!GetOptionalField(env, value, "windowSource", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->window_source)) return false;
  if (!GetField(env, value, "clipToAncestors", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->clip_to_ancestors)) return false;
  if (!GetField(env, value, "preserveTransparency", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->preserve_transparency)) return false;
  if (!GetField(env, value, "includeCursor", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->include_cursor)) return false;
  if (!GetField(env, value, "regionEnabled", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->region_enabled)) return false;
  if (!GetField(env, value, "region", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->region, arena)) return false;
  return true;
}

inline Value ToValue(const native_view_capture_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("method", Value::Number(static_cast<double>(value.method)));
  result.Set("viewBackend", Value::Number(static_cast<double>(value.view_backend)));
  result.Set("image", Value::BigInt(value.image));
  result.Set("pixelSize", ToValue(value.pixel_size));
  result.Set("scaleFactor", Value::Number(static_cast<double>(value.scale_factor)));
  result.Set("pixelFormat", Value::Number(static_cast<double>(value.pixel_format)));
  result.Set("colorSpace", Value::Number(static_cast<double>(value.color_space)));
  result.Set("occlusionBehavior", Value::Number(static_cast<double>(value.occlusion_behavior)));
  result.Set("logicalBounds", ToValue(value.logical_bounds));
  result.Set("pixelBounds", ToValue(value.pixel_bounds));
  result.Set("preservesTransparency", Value::Bool(value.preserves_transparency));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_view_capture_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ViewCaptureResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "method", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->method)) return false;
  if (!GetField(env, value, "viewBackend", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->view_backend)) return false;
  if (!GetOptionalField(env, value, "image", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->image)) return false;
  if (!GetField(env, value, "pixelSize", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->pixel_size, arena)) return false;
  if (!GetField(env, value, "scaleFactor", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->scale_factor)) return false;
  if (!GetField(env, value, "pixelFormat", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->pixel_format)) return false;
  if (!GetField(env, value, "colorSpace", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->color_space)) return false;
  if (!GetField(env, value, "occlusionBehavior", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->occlusion_behavior)) return false;
  if (!GetField(env, value, "logicalBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->logical_bounds, arena)) return false;
  if (!GetField(env, value, "pixelBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->pixel_bounds, arena)) return false;
  if (!GetField(env, value, "preservesTransparency", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->preserves_transparency)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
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

inline Value ToValue(const native_audio_capture_options_t& value) {
  Value result = Value::Object();
  result.Set("processId", Value::Number(static_cast<double>(value.process_id)));
  result.Set("applicationIdentifier", Value::String(value.application_identifier));
  result.Set("excludeOwnAudio", Value::Bool(value.exclude_own_audio));
  result.Set("sampleRate", Value::Number(static_cast<double>(value.sample_rate)));
  result.Set("channelCount", Value::Number(static_cast<double>(value.channel_count)));
  result.Set("deliverOnAudioThread", Value::Bool(value.deliver_on_audio_thread));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_audio_capture_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "AudioCaptureOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "processId", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->process_id)) return false;
  if (!GetField(env, value, "applicationIdentifier", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->application_identifier)) return false;
  if (!GetField(env, value, "excludeOwnAudio", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->exclude_own_audio)) return false;
  if (!GetField(env, value, "sampleRate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->sample_rate)) return false;
  if (!GetField(env, value, "channelCount", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->channel_count)) return false;
  if (!GetField(env, value, "deliverOnAudioThread", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->deliver_on_audio_thread)) return false;
  return true;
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

inline Value ToValue(const native_audio_session_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_AUDIO_SESSION_EVENT_TYPE_INTERRUPTED:
      result.Set("type", Value::String("interrupted"));
      result.Set("interruptionType", Value::Number(static_cast<double>(event.data.interrupted.interruption_type)));
      result.Set("shouldResume", Value::Bool(event.data.interrupted.should_resume));
      break;
    case NATIVE_AUDIO_SESSION_EVENT_TYPE_ROUTE_CHANGED:
      result.Set("type", Value::String("routeChanged"));
      result.Set("reason", Value::Number(static_cast<double>(event.data.route_changed.reason)));
      result.Set("currentRoute", Value::Number(static_cast<double>(event.data.route_changed.current_route)));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_audio_player_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_AUDIO_PLAYER_EVENT_TYPE_STATE_CHANGED:
      result.Set("type", Value::String("stateChanged"));
      result.Set("state", Value::Number(static_cast<double>(event.data.state_changed.state)));
      break;
    case NATIVE_AUDIO_PLAYER_EVENT_TYPE_COMPLETED:
      result.Set("type", Value::String("completed"));
      break;
    case NATIVE_AUDIO_PLAYER_EVENT_TYPE_FAILED:
      result.Set("type", Value::String("failed"));
      result.Set("message", Value::String(event.data.failed.message));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_audio_file_record_options_t& value) {
  Value result = Value::Object();
  result.Set("outputPath", Value::String(value.output_path));
  result.Set("format", Value::Number(static_cast<double>(value.format)));
  result.Set("sampleRate", Value::Number(static_cast<double>(value.sample_rate)));
  result.Set("channels", Value::Number(static_cast<double>(value.channels)));
  result.Set("bitRate", Value::Number(static_cast<double>(value.bit_rate)));
  result.Set("meterIntervalMs", Value::Number(static_cast<double>(value.meter_interval_ms)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_audio_file_record_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "AudioFileRecordOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "outputPath", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->output_path)) return false;
  if (!GetField(env, value, "format", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->format)) return false;
  if (!GetField(env, value, "sampleRate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->sample_rate)) return false;
  if (!GetField(env, value, "channels", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->channels)) return false;
  if (!GetField(env, value, "bitRate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->bit_rate)) return false;
  if (!GetField(env, value, "meterIntervalMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->meter_interval_ms)) return false;
  return true;
}

inline Value ToValue(const native_audio_stream_record_options_t& value) {
  Value result = Value::Object();
  result.Set("sampleRate", Value::Number(static_cast<double>(value.sample_rate)));
  result.Set("channels", Value::Number(static_cast<double>(value.channels)));
  result.Set("frameDurationMs", Value::Number(static_cast<double>(value.frame_duration_ms)));
  result.Set("meterIntervalMs", Value::Number(static_cast<double>(value.meter_interval_ms)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_audio_stream_record_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "AudioStreamRecordOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "sampleRate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->sample_rate)) return false;
  if (!GetField(env, value, "channels", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->channels)) return false;
  if (!GetField(env, value, "frameDurationMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->frame_duration_ms)) return false;
  if (!GetField(env, value, "meterIntervalMs", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->meter_interval_ms)) return false;
  return true;
}

inline Value ToValue(const native_audio_recorder_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_AUDIO_RECORDER_EVENT_TYPE_STARTED:
      result.Set("type", Value::String("started"));
      break;
    case NATIVE_AUDIO_RECORDER_EVENT_TYPE_SAMPLES:
      result.Set("type", Value::String("samples"));
      result.Set("pcmBase64", Value::String(event.data.samples.pcm_base64));
      result.Set("sampleRate", Value::Number(static_cast<double>(event.data.samples.sample_rate)));
      result.Set("channels", Value::Number(static_cast<double>(event.data.samples.channels)));
      result.Set("frameCount", Value::Number(static_cast<double>(event.data.samples.frame_count)));
      break;
    case NATIVE_AUDIO_RECORDER_EVENT_TYPE_METER:
      result.Set("type", Value::String("meter"));
      result.Set("peakDecibels", Value::Number(static_cast<double>(event.data.meter.peak_decibels)));
      result.Set("rmsDecibels", Value::Number(static_cast<double>(event.data.meter.rms_decibels)));
      break;
    case NATIVE_AUDIO_RECORDER_EVENT_TYPE_COMPLETED:
      result.Set("type", Value::String("completed"));
      result.Set("filePath", Value::String(event.data.completed.file_path));
      result.Set("duration", Value::Number(static_cast<double>(event.data.completed.duration)));
      break;
    case NATIVE_AUDIO_RECORDER_EVENT_TYPE_CANCELLED:
      result.Set("type", Value::String("cancelled"));
      break;
    case NATIVE_AUDIO_RECORDER_EVENT_TYPE_FAILED:
      result.Set("type", Value::String("failed"));
      result.Set("message", Value::String(event.data.failed.message));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_speech_synthesis_options_t& value) {
  Value result = Value::Object();
  result.Set("language", Value::String(value.language));
  result.Set("voiceId", Value::String(value.voice_id));
  result.Set("rate", Value::Number(static_cast<double>(value.rate)));
  result.Set("pitch", Value::Number(static_cast<double>(value.pitch)));
  result.Set("volume", Value::Number(static_cast<double>(value.volume)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_speech_synthesis_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SpeechSynthesisOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "language", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->language)) return false;
  if (!GetField(env, value, "voiceId", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->voice_id)) return false;
  if (!GetField(env, value, "rate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->rate)) return false;
  if (!GetField(env, value, "pitch", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->pitch)) return false;
  if (!GetField(env, value, "volume", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->volume)) return false;
  return true;
}

inline Value ToValue(const native_speech_synthesizer_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_STATE_CHANGED:
      result.Set("type", Value::String("stateChanged"));
      result.Set("state", Value::Number(static_cast<double>(event.data.state_changed.state)));
      break;
    case NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_COMPLETED:
      result.Set("type", Value::String("completed"));
      break;
    case NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_CANCELLED:
      result.Set("type", Value::String("cancelled"));
      break;
    case NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_FAILED:
      result.Set("type", Value::String("failed"));
      result.Set("message", Value::String(event.data.failed.message));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_speech_authorization_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_speech_authorization_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SpeechAuthorizationResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  return true;
}

inline Value ToValue(const native_speech_recognition_options_t& value) {
  Value result = Value::Object();
  result.Set("language", Value::String(value.language));
  result.Set("reportPartialResults", Value::Bool(value.report_partial_results));
  result.Set("enableAudioLevel", Value::Bool(value.enable_audio_level));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_speech_recognition_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "SpeechRecognitionOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "language", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->language)) return false;
  if (!GetField(env, value, "reportPartialResults", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->report_partial_results)) return false;
  if (!GetField(env, value, "enableAudioLevel", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->enable_audio_level)) return false;
  return true;
}

inline Value ToValue(const native_speech_recognizer_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_PARTIAL:
      result.Set("type", Value::String("speechRecognitionPartial"));
      result.Set("transcript", Value::String(event.data.speech_recognition_partial.transcript));
      break;
    case NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FINAL:
      result.Set("type", Value::String("speechRecognitionFinal"));
      result.Set("transcript", Value::String(event.data.speech_recognition_final.transcript));
      break;
    case NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_AUDIO_LEVEL:
      result.Set("type", Value::String("speechRecognitionAudioLevel"));
      result.Set("level", Value::Number(static_cast<double>(event.data.speech_recognition_audio_level.level)));
      break;
    case NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_INTERRUPTED:
      result.Set("type", Value::String("speechRecognitionInterrupted"));
      result.Set("partialTranscript", Value::String(event.data.speech_recognition_interrupted.partial_transcript));
      break;
    case NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FAILED:
      result.Set("type", Value::String("speechRecognitionFailed"));
      result.Set("errorCode", Value::Number(static_cast<double>(event.data.speech_recognition_failed.error_code)));
      result.Set("errorMessage", Value::String(event.data.speech_recognition_failed.error_message));
      result.Set("partialTranscript", Value::String(event.data.speech_recognition_failed.partial_transcript));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_share_content_t& value) {
  Value result = Value::Object();
  result.Set("text", Value::String(value.text));
  result.Set("url", Value::String(value.url));
  result.Set("title", Value::String(value.title));
  result.Set("image", Value::BigInt(value.image));
  result.Set("filePaths", CopyStringList(value.file_paths));
  result.Set("mimeType", Value::String(value.mime_type));
  result.Set("parentWindow", Value::BigInt(value.parent_window));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_share_content_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ShareContent")) return false;
  napi_value field = nullptr;
  if (!GetOptionalField(env, value, "text", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->text)) return false;
  if (!GetOptionalField(env, value, "url", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->url)) return false;
  if (!GetOptionalField(env, value, "title", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->title)) return false;
  if (!GetOptionalField(env, value, "image", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->image)) return false;
  if (!GetOptionalField(env, value, "filePaths", &field)) return false;
  if (field != nullptr && !GetStringList(env, field, arena, &out->file_paths)) return false;
  if (!GetField(env, value, "mimeType", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->mime_type)) return false;
  if (!GetOptionalField(env, value, "parentWindow", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->parent_window)) return false;
  return true;
}

inline Value ToValue(const native_share_result_t& value) {
  Value result = Value::Object();
  result.Set("status", Value::Number(static_cast<double>(value.status)));
  result.Set("chosenTarget", Value::String(value.chosen_target));
  result.Set("errorMessage", Value::String(value.error_message));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_share_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ShareResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "status", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->status)) return false;
  if (!GetField(env, value, "chosenTarget", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->chosen_target)) return false;
  if (!GetField(env, value, "errorMessage", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->error_message)) return false;
  return true;
}

inline Value ToValue(const native_now_playing_metadata_t& value) {
  Value result = Value::Object();
  result.Set("title", Value::String(value.title));
  result.Set("artist", Value::String(value.artist));
  result.Set("album", Value::String(value.album));
  result.Set("durationSeconds", Value::Number(static_cast<double>(value.duration_seconds)));
  result.Set("elapsedSeconds", Value::Number(static_cast<double>(value.elapsed_seconds)));
  result.Set("playbackRate", Value::Number(static_cast<double>(value.playback_rate)));
  result.Set("artwork", Value::BigInt(value.artwork));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_now_playing_metadata_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "NowPlayingMetadata")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "title", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->title)) return false;
  if (!GetField(env, value, "artist", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->artist)) return false;
  if (!GetField(env, value, "album", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->album)) return false;
  if (!GetField(env, value, "durationSeconds", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->duration_seconds)) return false;
  if (!GetField(env, value, "elapsedSeconds", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->elapsed_seconds)) return false;
  if (!GetField(env, value, "playbackRate", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->playback_rate)) return false;
  if (!GetOptionalField(env, value, "artwork", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->artwork)) return false;
  return true;
}

inline Value ToValue(const native_media_session_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_MEDIA_SESSION_EVENT_TYPE_MEDIA_REMOTE_COMMAND:
      result.Set("type", Value::String("mediaRemoteCommand"));
      result.Set("command", Value::Number(static_cast<double>(event.data.media_remote_command.command)));
      result.Set("seekPositionSeconds", Value::Number(static_cast<double>(event.data.media_remote_command.seek_position_seconds)));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_ble_peripheral_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CONNECTION_STATE_CHANGED:
      result.Set("type", Value::String("bleConnectionStateChanged"));
      result.Set("state", Value::Number(static_cast<double>(event.data.ble_connection_state_changed.state)));
      break;
    case NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CHARACTERISTIC_CHANGED:
      result.Set("type", Value::String("bleCharacteristicChanged"));
      result.Set("serviceUuid", Value::String(event.data.ble_characteristic_changed.service_uuid));
      result.Set("characteristicUuid", Value::String(event.data.ble_characteristic_changed.characteristic_uuid));
      result.Set("valueBase64", Value::String(event.data.ble_characteristic_changed.value_base64));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_ble_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_BLE_EVENT_TYPE_STATE_CHANGED:
      result.Set("type", Value::String("stateChanged"));
      result.Set("state", Value::Number(static_cast<double>(event.data.state_changed.state)));
      break;
    case NATIVE_BLE_EVENT_TYPE_PERIPHERAL_DISCOVERED:
      result.Set("type", Value::String("peripheralDiscovered"));
      result.Set("peripheral", Value::BigInt(event.data.peripheral_discovered.peripheral));
      result.Set("rssi", Value::Number(static_cast<double>(event.data.peripheral_discovered.rssi)));
      result.Set("serviceUuids", CopyStringList(event.data.peripheral_discovered.service_uuids));
      break;
    default:
      return Value::Null();
  }
  return result;
}

inline Value ToValue(const native_nfc_ndef_record_t& value) {
  Value result = Value::Object();
  result.Set("tnf", Value::Number(static_cast<double>(value.tnf)));
  result.Set("typeBase64", Value::String(value.type_base64));
  result.Set("idBase64", Value::String(value.id_base64));
  result.Set("payloadBase64", Value::String(value.payload_base64));
  result.Set("decodedTextOrUri", Value::String(value.decoded_text_or_uri));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_nfc_ndef_record_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "NfcNdefRecord")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "tnf", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->tnf)) return false;
  if (!GetField(env, value, "typeBase64", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->type_base64)) return false;
  if (!GetField(env, value, "idBase64", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->id_base64)) return false;
  if (!GetField(env, value, "payloadBase64", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->payload_base64)) return false;
  if (!GetField(env, value, "decodedTextOrUri", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->decoded_text_or_uri)) return false;
  return true;
}

inline Value ToValue(const native_nfc_event_t& event) {
  Value result = Value::Object();
  switch (event.type) {
    case NATIVE_NFC_EVENT_TYPE_TAG_DISCOVERED:
      result.Set("type", Value::String("tagDiscovered"));
      result.Set("tag", Value::BigInt(event.data.tag_discovered.tag));
      break;
    case NATIVE_NFC_EVENT_TYPE_SESSION_STOPPED:
      result.Set("type", Value::String("sessionStopped"));
      result.Set("reason", Value::Number(static_cast<double>(event.data.session_stopped.reason)));
      result.Set("message", Value::String(event.data.session_stopped.message));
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
  result.Set("truncationMode", Value::Number(static_cast<double>(value.truncation_mode)));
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
  if (!GetField(env, value, "truncationMode", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->truncation_mode)) return false;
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

inline Value ToValue(const native_text_layout_options_t& value) {
  Value result = Value::Object();
  result.Set("fontFamily", Value::String(value.font_family));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("fontWeight", Value::Number(static_cast<double>(value.font_weight)));
  result.Set("italic", Value::Bool(value.italic));
  result.Set("maxWidth", Value::Number(static_cast<double>(value.max_width)));
  result.Set("lineLimit", Value::Number(static_cast<double>(value.line_limit)));
  result.Set("lineHeight", Value::Number(static_cast<double>(value.line_height)));
  result.Set("lineSpacing", Value::Number(static_cast<double>(value.line_spacing)));
  result.Set("tracking", Value::Number(static_cast<double>(value.tracking)));
  result.Set("scaleFactor", Value::Number(static_cast<double>(value.scale_factor)));
  result.Set("textAlignment", Value::Number(static_cast<double>(value.text_alignment)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_text_layout_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "TextLayoutOptions")) return false;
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
  if (!GetField(env, value, "lineHeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_height)) return false;
  if (!GetField(env, value, "lineSpacing", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_spacing)) return false;
  if (!GetField(env, value, "tracking", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->tracking)) return false;
  if (!GetField(env, value, "scaleFactor", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->scale_factor)) return false;
  if (!GetField(env, value, "textAlignment", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->text_alignment)) return false;
  return true;
}

inline Value ToValue(const native_text_layout_metrics_t& value) {
  Value result = Value::Object();
  result.Set("valid", Value::Bool(value.valid));
  result.Set("backend", Value::Number(static_cast<double>(value.backend)));
  result.Set("scaleFactor", Value::Number(static_cast<double>(value.scale_factor)));
  result.Set("size", ToValue(value.size));
  result.Set("lineCount", Value::Number(static_cast<double>(value.line_count)));
  result.Set("firstBaseline", Value::Number(static_cast<double>(value.first_baseline)));
  result.Set("lastBaseline", Value::Number(static_cast<double>(value.last_baseline)));
  result.Set("logicalBounds", ToValue(value.logical_bounds));
  result.Set("inkBounds", ToValue(value.ink_bounds));
  result.Set("contentInsets", ToValue(value.content_insets));
  result.Set("clipMargins", ToValue(value.clip_margins));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_text_layout_metrics_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "TextLayoutMetrics")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "valid", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->valid)) return false;
  if (!GetField(env, value, "backend", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->backend)) return false;
  if (!GetField(env, value, "scaleFactor", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->scale_factor)) return false;
  if (!GetField(env, value, "size", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->size, arena)) return false;
  if (!GetField(env, value, "lineCount", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_count)) return false;
  if (!GetField(env, value, "firstBaseline", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->first_baseline)) return false;
  if (!GetField(env, value, "lastBaseline", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->last_baseline)) return false;
  if (!GetField(env, value, "logicalBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->logical_bounds, arena)) return false;
  if (!GetField(env, value, "inkBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->ink_bounds, arena)) return false;
  if (!GetField(env, value, "contentInsets", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->content_insets, arena)) return false;
  if (!GetField(env, value, "clipMargins", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->clip_margins, arena)) return false;
  return true;
}

inline Value ToValue(const native_text_metrics_t& value) {
  Value result = Value::Object();
  result.Set("valid", Value::Bool(value.valid));
  result.Set("backend", Value::Number(static_cast<double>(value.backend)));
  result.Set("inkSource", Value::Number(static_cast<double>(value.ink_source)));
  result.Set("hasInk", Value::Bool(value.has_ink));
  result.Set("isTruncated", Value::Bool(value.is_truncated));
  result.Set("lineCount", Value::Number(static_cast<double>(value.line_count)));
  result.Set("firstBaseline", Value::Number(static_cast<double>(value.first_baseline)));
  result.Set("lastBaseline", Value::Number(static_cast<double>(value.last_baseline)));
  result.Set("layoutBounds", ToValue(value.layout_bounds));
  result.Set("inkBounds", ToValue(value.ink_bounds));
  result.Set("clippedInkBounds", ToValue(value.clipped_ink_bounds));
  result.Set("inkOverhang", ToValue(value.ink_overhang));
  result.Set("safetyMargin", ToValue(value.safety_margin));
  result.Set("measuredSize", ToValue(value.measured_size));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_text_metrics_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "TextMetrics")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "valid", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->valid)) return false;
  if (!GetField(env, value, "backend", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->backend)) return false;
  if (!GetField(env, value, "inkSource", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->ink_source)) return false;
  if (!GetField(env, value, "hasInk", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_ink)) return false;
  if (!GetField(env, value, "isTruncated", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_truncated)) return false;
  if (!GetField(env, value, "lineCount", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_count)) return false;
  if (!GetField(env, value, "firstBaseline", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->first_baseline)) return false;
  if (!GetField(env, value, "lastBaseline", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->last_baseline)) return false;
  if (!GetField(env, value, "layoutBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->layout_bounds, arena)) return false;
  if (!GetField(env, value, "inkBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->ink_bounds, arena)) return false;
  if (!GetField(env, value, "clippedInkBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->clipped_ink_bounds, arena)) return false;
  if (!GetField(env, value, "inkOverhang", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->ink_overhang, arena)) return false;
  if (!GetField(env, value, "safetyMargin", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->safety_margin, arena)) return false;
  if (!GetField(env, value, "measuredSize", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->measured_size, arena)) return false;
  return true;
}

inline Value ToValue(const native_view_text_diagnostics_t& value) {
  Value result = Value::Object();
  result.Set("isTextControl", Value::Bool(value.is_text_control));
  result.Set("available", Value::Bool(value.available));
  result.Set("isSecure", Value::Bool(value.is_secure));
  result.Set("requestedFontFamily", Value::String(value.requested_font_family));
  result.Set("hasActualFontFamily", Value::Bool(value.has_actual_font_family));
  result.Set("actualFontFamily", Value::String(value.actual_font_family));
  result.Set("hasFontFallback", Value::Bool(value.has_font_fallback));
  result.Set("isFontFallback", Value::Bool(value.is_font_fallback));
  result.Set("hasActualFontWeight", Value::Bool(value.has_actual_font_weight));
  result.Set("actualFontWeight", Value::Number(static_cast<double>(value.actual_font_weight)));
  result.Set("hasActualFontSize", Value::Bool(value.has_actual_font_size));
  result.Set("actualFontSize", Value::Number(static_cast<double>(value.actual_font_size)));
  result.Set("hasLineCount", Value::Bool(value.has_line_count));
  result.Set("lineCount", Value::Number(static_cast<double>(value.line_count)));
  result.Set("hasBaselines", Value::Bool(value.has_baselines));
  result.Set("firstBaseline", Value::Number(static_cast<double>(value.first_baseline)));
  result.Set("lastBaseline", Value::Number(static_cast<double>(value.last_baseline)));
  result.Set("hasInkBounds", Value::Bool(value.has_ink_bounds));
  result.Set("inkBounds", ToValue(value.ink_bounds));
  result.Set("hasLayoutBounds", Value::Bool(value.has_layout_bounds));
  result.Set("layoutBounds", ToValue(value.layout_bounds));
  result.Set("hasTruncation", Value::Bool(value.has_truncation));
  result.Set("isTruncated", Value::Bool(value.is_truncated));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_view_text_diagnostics_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ViewTextDiagnostics")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "isTextControl", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_text_control)) return false;
  if (!GetField(env, value, "available", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->available)) return false;
  if (!GetField(env, value, "isSecure", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_secure)) return false;
  if (!GetField(env, value, "requestedFontFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->requested_font_family)) return false;
  if (!GetField(env, value, "hasActualFontFamily", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_actual_font_family)) return false;
  if (!GetField(env, value, "actualFontFamily", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->actual_font_family)) return false;
  if (!GetField(env, value, "hasFontFallback", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_font_fallback)) return false;
  if (!GetField(env, value, "isFontFallback", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_font_fallback)) return false;
  if (!GetField(env, value, "hasActualFontWeight", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_actual_font_weight)) return false;
  if (!GetField(env, value, "actualFontWeight", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->actual_font_weight)) return false;
  if (!GetField(env, value, "hasActualFontSize", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_actual_font_size)) return false;
  if (!GetField(env, value, "actualFontSize", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->actual_font_size)) return false;
  if (!GetField(env, value, "hasLineCount", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_line_count)) return false;
  if (!GetField(env, value, "lineCount", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_count)) return false;
  if (!GetField(env, value, "hasBaselines", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_baselines)) return false;
  if (!GetField(env, value, "firstBaseline", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->first_baseline)) return false;
  if (!GetField(env, value, "lastBaseline", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->last_baseline)) return false;
  if (!GetField(env, value, "hasInkBounds", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_ink_bounds)) return false;
  if (!GetField(env, value, "inkBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->ink_bounds, arena)) return false;
  if (!GetField(env, value, "hasLayoutBounds", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_layout_bounds)) return false;
  if (!GetField(env, value, "layoutBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->layout_bounds, arena)) return false;
  if (!GetField(env, value, "hasTruncation", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_truncation)) return false;
  if (!GetField(env, value, "isTruncated", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_truncated)) return false;
  return true;
}

inline Value ToValue(const native_view_diagnostics_t& value) {
  Value result = Value::Object();
  result.Set("valid", Value::Bool(value.valid));
  result.Set("mounted", Value::Bool(value.mounted));
  result.Set("isVisible", Value::Bool(value.is_visible));
  result.Set("viewId", Value::Number(static_cast<double>(value.view_id)));
  result.Set("requestedBackend", Value::Number(static_cast<double>(value.requested_backend)));
  result.Set("actualBackend", Value::Number(static_cast<double>(value.actual_backend)));
  result.Set("backendFellBack", Value::Bool(value.backend_fell_back));
  result.Set("backendName", Value::String(value.backend_name));
  result.Set("hasWindowScaleFactor", Value::Bool(value.has_window_scale_factor));
  result.Set("windowScaleFactor", Value::Number(static_cast<double>(value.window_scale_factor)));
  result.Set("hasRequestedFrame", Value::Bool(value.has_requested_frame));
  result.Set("requestedFrame", ToValue(value.requested_frame));
  result.Set("hasActualFrame", Value::Bool(value.has_actual_frame));
  result.Set("actualFrame", ToValue(value.actual_frame));
  result.Set("hasBoundsInRoot", Value::Bool(value.has_bounds_in_root));
  result.Set("boundsInRoot", ToValue(value.bounds_in_root));
  result.Set("hasVisibleBounds", Value::Bool(value.has_visible_bounds));
  result.Set("visibleBoundsInRoot", ToValue(value.visible_bounds_in_root));
  result.Set("hasScreenBounds", Value::Bool(value.has_screen_bounds));
  result.Set("screenBounds", ToValue(value.screen_bounds));
  result.Set("hasVisibleScreenBounds", Value::Bool(value.has_visible_screen_bounds));
  result.Set("visibleScreenBounds", ToValue(value.visible_screen_bounds));
  result.Set("clippedByParent", Value::Bool(value.clipped_by_parent));
  result.Set("hasParentClipBounds", Value::Bool(value.has_parent_clip_bounds));
  result.Set("parentClipBoundsInRoot", ToValue(value.parent_clip_bounds_in_root));
  result.Set("insideScrollViewport", Value::Bool(value.inside_scroll_viewport));
  result.Set("scrollViewportDepth", Value::Number(static_cast<double>(value.scroll_viewport_depth)));
  result.Set("clippedByScrollViewport", Value::Bool(value.clipped_by_scroll_viewport));
  result.Set("hasScrollViewportBounds", Value::Bool(value.has_scroll_viewport_bounds));
  result.Set("scrollViewportBoundsInRoot", ToValue(value.scroll_viewport_bounds_in_root));
  result.Set("hasContentOverflow", Value::Bool(value.has_content_overflow));
  result.Set("clippedBySelfOverflow", Value::Bool(value.clipped_by_self_overflow));
  result.Set("overflowsHorizontally", Value::Bool(value.overflows_horizontally));
  result.Set("overflowsVertically", Value::Bool(value.overflows_vertically));
  result.Set("text", ToValue(value.text));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_view_diagnostics_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ViewDiagnostics")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "valid", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->valid)) return false;
  if (!GetField(env, value, "mounted", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->mounted)) return false;
  if (!GetField(env, value, "isVisible", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->is_visible)) return false;
  if (!GetField(env, value, "viewId", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->view_id)) return false;
  if (!GetField(env, value, "requestedBackend", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->requested_backend)) return false;
  if (!GetField(env, value, "actualBackend", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->actual_backend)) return false;
  if (!GetField(env, value, "backendFellBack", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->backend_fell_back)) return false;
  if (!GetField(env, value, "backendName", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->backend_name)) return false;
  if (!GetField(env, value, "hasWindowScaleFactor", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_window_scale_factor)) return false;
  if (!GetField(env, value, "windowScaleFactor", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->window_scale_factor)) return false;
  if (!GetField(env, value, "hasRequestedFrame", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_requested_frame)) return false;
  if (!GetField(env, value, "requestedFrame", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->requested_frame, arena)) return false;
  if (!GetField(env, value, "hasActualFrame", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_actual_frame)) return false;
  if (!GetField(env, value, "actualFrame", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->actual_frame, arena)) return false;
  if (!GetField(env, value, "hasBoundsInRoot", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_bounds_in_root)) return false;
  if (!GetField(env, value, "boundsInRoot", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->bounds_in_root, arena)) return false;
  if (!GetField(env, value, "hasVisibleBounds", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_visible_bounds)) return false;
  if (!GetField(env, value, "visibleBoundsInRoot", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->visible_bounds_in_root, arena)) return false;
  if (!GetField(env, value, "hasScreenBounds", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_screen_bounds)) return false;
  if (!GetField(env, value, "screenBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->screen_bounds, arena)) return false;
  if (!GetField(env, value, "hasVisibleScreenBounds", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_visible_screen_bounds)) return false;
  if (!GetField(env, value, "visibleScreenBounds", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->visible_screen_bounds, arena)) return false;
  if (!GetField(env, value, "clippedByParent", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->clipped_by_parent)) return false;
  if (!GetField(env, value, "hasParentClipBounds", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_parent_clip_bounds)) return false;
  if (!GetField(env, value, "parentClipBoundsInRoot", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->parent_clip_bounds_in_root, arena)) return false;
  if (!GetField(env, value, "insideScrollViewport", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->inside_scroll_viewport)) return false;
  if (!GetField(env, value, "scrollViewportDepth", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->scroll_viewport_depth)) return false;
  if (!GetField(env, value, "clippedByScrollViewport", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->clipped_by_scroll_viewport)) return false;
  if (!GetField(env, value, "hasScrollViewportBounds", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_scroll_viewport_bounds)) return false;
  if (!GetField(env, value, "scrollViewportBoundsInRoot", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->scroll_viewport_bounds_in_root, arena)) return false;
  if (!GetField(env, value, "hasContentOverflow", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_content_overflow)) return false;
  if (!GetField(env, value, "clippedBySelfOverflow", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->clipped_by_self_overflow)) return false;
  if (!GetField(env, value, "overflowsHorizontally", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->overflows_horizontally)) return false;
  if (!GetField(env, value, "overflowsVertically", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->overflows_vertically)) return false;
  if (!GetField(env, value, "text", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->text, arena)) return false;
  return true;
}

inline Value ToValue(const native_control_measure_options_t& value) {
  Value result = Value::Object();
  result.Set("kind", Value::Number(static_cast<double>(value.kind)));
  result.Set("text", Value::String(value.text));
  result.Set("fontFamily", Value::String(value.font_family));
  result.Set("fontSize", Value::Number(static_cast<double>(value.font_size)));
  result.Set("fontWeight", Value::Number(static_cast<double>(value.font_weight)));
  result.Set("italic", Value::Bool(value.italic));
  result.Set("checked", Value::Bool(value.checked));
  result.Set("selectedIndex", Value::Number(static_cast<double>(value.selected_index)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_control_measure_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ControlMeasureOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "kind", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->kind)) return false;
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
  if (!GetField(env, value, "checked", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->checked)) return false;
  if (!GetField(env, value, "selectedIndex", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->selected_index)) return false;
  return true;
}

inline Value ToValue(const native_control_measure_result_t& value) {
  Value result = Value::Object();
  result.Set("valid", Value::Bool(value.valid));
  result.Set("backend", Value::Number(static_cast<double>(value.backend)));
  result.Set("naturalSize", ToValue(value.natural_size));
  result.Set("hasMinimumSize", Value::Bool(value.has_minimum_size));
  result.Set("minimumSize", ToValue(value.minimum_size));
  result.Set("hasContentInsets", Value::Bool(value.has_content_insets));
  result.Set("contentInsets", ToValue(value.content_insets));
  result.Set("hasBaseline", Value::Bool(value.has_baseline));
  result.Set("baselineFromTop", Value::Number(static_cast<double>(value.baseline_from_top)));
  result.Set("scaleFactor", Value::Number(static_cast<double>(value.scale_factor)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_control_measure_result_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ControlMeasureResult")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "valid", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->valid)) return false;
  if (!GetField(env, value, "backend", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->backend)) return false;
  if (!GetField(env, value, "naturalSize", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->natural_size, arena)) return false;
  if (!GetField(env, value, "hasMinimumSize", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_minimum_size)) return false;
  if (!GetField(env, value, "minimumSize", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->minimum_size, arena)) return false;
  if (!GetField(env, value, "hasContentInsets", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_content_insets)) return false;
  if (!GetField(env, value, "contentInsets", &field)) return false;
  if (field != nullptr && !FromJs(env, field, &out->content_insets, arena)) return false;
  if (!GetField(env, value, "hasBaseline", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_baseline)) return false;
  if (!GetField(env, value, "baselineFromTop", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->baseline_from_top)) return false;
  if (!GetField(env, value, "scaleFactor", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->scale_factor)) return false;
  return true;
}

inline Value ToValue(const native_view_interaction_state_t& value) {
  Value result = Value::Object();
  result.Set("hovered", Value::Number(static_cast<double>(value.hovered)));
  result.Set("pressed", Value::Number(static_cast<double>(value.pressed)));
  result.Set("disabled", Value::Number(static_cast<double>(value.disabled)));
  result.Set("focused", Value::Number(static_cast<double>(value.focused)));
  result.Set("windowFocused", Value::Number(static_cast<double>(value.window_focused)));
  result.Set("checked", Value::Number(static_cast<double>(value.checked)));
  result.Set("selected", Value::Number(static_cast<double>(value.selected)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_view_interaction_state_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ViewInteractionState")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "hovered", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->hovered)) return false;
  if (!GetField(env, value, "pressed", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->pressed)) return false;
  if (!GetField(env, value, "disabled", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->disabled)) return false;
  if (!GetField(env, value, "focused", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->focused)) return false;
  if (!GetField(env, value, "windowFocused", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->window_focused)) return false;
  if (!GetField(env, value, "checked", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->checked)) return false;
  if (!GetField(env, value, "selected", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->selected)) return false;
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
    case NATIVE_VIEW_EVENT_TYPE_INTERACTION_STATE_CHANGED:
      result.Set("type", Value::String("interactionStateChanged"));
      result.Set("state", ToValue(event.data.interaction_state_changed.state));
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
    case NATIVE_VIEW_EVENT_TYPE_FRAME_NOTIFICATION:
      result.Set("type", Value::String("frameNotification"));
      result.Set("updateId", Value::Number(static_cast<double>(event.data.frame_notification.update_id)));
      result.Set("presentedUpdateId", Value::Number(static_cast<double>(event.data.frame_notification.presented_update_id)));
      result.Set("backend", Value::Number(static_cast<double>(event.data.frame_notification.backend)));
      result.Set("requestedStage", Value::Number(static_cast<double>(event.data.frame_notification.requested_stage)));
      result.Set("reachedStage", Value::Number(static_cast<double>(event.data.frame_notification.reached_stage)));
      result.Set("status", Value::Number(static_cast<double>(event.data.frame_notification.status)));
      break;
    case NATIVE_VIEW_EVENT_TYPE_MOUSE_ENTERED:
      result.Set("type", Value::String("mouseEntered"));
      break;
    case NATIVE_VIEW_EVENT_TYPE_MOUSE_EXITED:
      result.Set("type", Value::String("mouseExited"));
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

inline Value ToValue(const native_stroke_dash_t& value) {
  Value result = Value::Object();
  result.Set("length", Value::Number(static_cast<double>(value.length)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_stroke_dash_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "StrokeDash")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "length", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->length)) return false;
  return true;
}

inline Value ToValue(const native_canvas_stroke_style_t& value) {
  Value result = Value::Object();
  result.Set("width", Value::Number(static_cast<double>(value.width)));
  result.Set("lineCap", Value::Number(static_cast<double>(value.line_cap)));
  result.Set("lineJoin", Value::Number(static_cast<double>(value.line_join)));
  result.Set("miterLimit", Value::Number(static_cast<double>(value.miter_limit)));
  result.Set("dashPhase", Value::Number(static_cast<double>(value.dash_phase)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_canvas_stroke_style_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "CanvasStrokeStyle")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "width", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->width)) return false;
  if (!GetField(env, value, "lineCap", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_cap)) return false;
  if (!GetField(env, value, "lineJoin", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->line_join)) return false;
  if (!GetField(env, value, "miterLimit", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->miter_limit)) return false;
  if (!GetField(env, value, "dashPhase", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->dash_phase)) return false;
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

inline Value ToValue(const native_popup_window_options_t& value) {
  Value result = Value::Object();
  result.Set("nonActivating", Value::Bool(value.non_activating));
  result.Set("frameless", Value::Bool(value.frameless));
  result.Set("visibleInTaskbar", Value::Bool(value.visible_in_taskbar));
  result.Set("lightDismiss", Value::Bool(value.light_dismiss));
  result.Set("hasShadow", Value::Bool(value.has_shadow));
  result.Set("level", Value::Number(static_cast<double>(value.level)));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_popup_window_options_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "PopupWindowOptions")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "nonActivating", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->non_activating)) return false;
  if (!GetField(env, value, "frameless", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->frameless)) return false;
  if (!GetField(env, value, "visibleInTaskbar", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->visible_in_taskbar)) return false;
  if (!GetField(env, value, "lightDismiss", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->light_dismiss)) return false;
  if (!GetField(env, value, "hasShadow", &field)) return false;
  if (field != nullptr && !GetBool(env, field, &out->has_shadow)) return false;
  if (!GetField(env, value, "level", &field)) return false;
  if (field != nullptr && !GetNumber(env, field, &out->level)) return false;
  return true;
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
    case NATIVE_WINDOW_EVENT_TYPE_BECAME_KEY:
      result.Set("type", Value::String("becameKey"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_RESIGNED_KEY:
      result.Set("type", Value::String("resignedKey"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_BECAME_MAIN:
      result.Set("type", Value::String("becameMain"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_RESIGNED_MAIN:
      result.Set("type", Value::String("resignedMain"));
      break;
    case NATIVE_WINDOW_EVENT_TYPE_PASTE_REQUESTED:
      result.Set("type", Value::String("pasteRequested"));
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

inline Value ToValue(const native_application_metadata_t& value) {
  Value result = Value::Object();
  result.Set("identifier", Value::String(value.identifier));
  result.Set("name", Value::String(value.name));
  result.Set("icon", Value::BigInt(value.icon));
  return result;
}

inline bool FromJs(napi_env env, napi_value value, native_application_metadata_t* out, Arena& arena) {
  if (!ExpectObject(env, value, "ApplicationMetadata")) return false;
  napi_value field = nullptr;
  if (!GetField(env, value, "identifier", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->identifier)) return false;
  if (!GetField(env, value, "name", &field)) return false;
  if (field != nullptr && !GetString(env, field, arena, &out->name)) return false;
  if (!GetOptionalField(env, value, "icon", &field)) return false;
  if (field != nullptr && !GetHandle(env, field, &out->icon)) return false;
  return true;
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
    case NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_LAUNCHED:
      result.Set("type", Value::String("runningApplicationLaunched"));
      result.Set("application", Value::BigInt(event.data.running_application_launched.application));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_TERMINATED:
      result.Set("type", Value::String("runningApplicationTerminated"));
      result.Set("application", Value::BigInt(event.data.running_application_terminated.application));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_LIFECYCLE_PHASE_CHANGED:
      result.Set("type", Value::String("lifecyclePhaseChanged"));
      result.Set("phase", Value::Number(static_cast<double>(event.data.lifecycle_phase_changed.phase)));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_MEMORY_WARNING:
      result.Set("type", Value::String("memoryWarning"));
      result.Set("level", Value::Number(static_cast<double>(event.data.memory_warning.level)));
      break;
    case NATIVE_APPLICATION_EVENT_TYPE_LOCALE_CHANGED:
      result.Set("type", Value::String("localeChanged"));
      result.Set("locale", Value::String(event.data.locale_changed.locale));
      break;
    default:
      return Value::Null();
  }
  return result;
}

}  // namespace nativeapi_js
