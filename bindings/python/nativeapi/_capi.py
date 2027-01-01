# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""The C ABI as ctypes declarations, one to one. Application code should use
the public modules instead."""

from ctypes import (
    CFUNCTYPE,
    POINTER,
    Structure,
    Union,
    c_bool,
    c_char_p,
    c_double,
    c_float,
    c_int,
    c_long,
    c_longlong,
    c_size_t,
    c_ubyte,
    c_uint,
    c_uint64,
    c_ulong,
    c_void_p,
)

from ._library import constant, function

# --- string & binary containers (common_c.h / string_utils_c.h) ---


class native_bytes_view_t(Structure):
    _fields_ = [("data", POINTER(c_ubyte)), ("length", c_size_t)]


class native_bytes_t(Structure):
    _fields_ = [("data", POINTER(c_ubyte)), ("length", c_size_t)]


class native_string_list_t(Structure):
    _fields_ = [("items", POINTER(c_char_p)), ("count", c_long)]


class native_string_map_t(Structure):
    _fields_ = [
        ("keys", POINTER(c_char_p)),
        ("values", POINTER(c_char_p)),
        ("count", c_long),
    ]


free_native_bytes = function("free_native_bytes", None, [native_bytes_t])
free_c_str = function("free_c_str", None, [c_void_p])
native_string_list_free = function("native_string_list_free", None, [POINTER(native_string_list_t)])
native_string_map_free = function("native_string_map_free", None, [POINTER(native_string_map_t)])
native_handle_finalize_u64 = function("native_handle_finalize_u64", None, [c_uint64])

# --- structures ---


class native_clipboard_data_t(Structure):
    pass


class native_clipboard_event_t(Structure):
    pass


class native_point_t(Structure):
    pass


class native_size_t(Structure):
    pass


class native_rectangle_t(Structure):
    pass


class native_edge_insets_t(Structure):
    pass


class native_color_t(Structure):
    pass


class native_keyboard_accelerator_t(Structure):
    pass


class native_keyboard_event_modifier_keys_changed_t(Structure):
    pass


class native_keyboard_event_data_t(Union):
    pass


class native_keyboard_event_t(Structure):
    pass


class native_accessibility_display_preferences_t(Structure):
    pass


class native_accessibility_event_display_preferences_changed_t(Structure):
    pass


class native_accessibility_event_data_t(Union):
    pass


class native_accessibility_event_t(Structure):
    pass


class native_display_event_t(Structure):
    pass


class native_url_open_result_t(Structure):
    pass


class native_file_read_text_result_t(Structure):
    pass


class native_disk_space_t(Structure):
    pass


class native_file_import_result_t(Structure):
    pass


class native_file_watch_event_t(Structure):
    pass


class native_timer_event_t(Structure):
    pass


class native_frame_clock_event_t(Structure):
    pass


class native_http_request_options_t(Structure):
    pass


class native_http_response_t(Structure):
    pass


class native_http_client_event_progress_t(Structure):
    pass


class native_http_client_event_response_t(Structure):
    pass


class native_http_client_event_data_t(Union):
    pass


class native_http_client_event_t(Structure):
    pass


class native_protocol_handler_event_protocol_url_received_t(Structure):
    pass


class native_protocol_handler_event_data_t(Union):
    pass


class native_protocol_handler_event_t(Structure):
    pass


class native_network_state_t(Structure):
    pass


class native_network_event_changed_t(Structure):
    pass


class native_network_event_data_t(Union):
    pass


class native_network_event_t(Structure):
    pass


class native_power_event_battery_changed_t(Structure):
    pass


class native_power_event_save_mode_changed_t(Structure):
    pass


class native_power_event_thermal_state_changed_t(Structure):
    pass


class native_power_event_data_t(Union):
    pass


class native_power_event_t(Structure):
    pass


class native_system_font_info_t(Structure):
    pass


class native_control_sizing_metrics_t(Structure):
    pass


class native_system_typography_snapshot_t(Structure):
    pass


class native_system_typography_event_changed_t(Structure):
    pass


class native_system_typography_event_data_t(Union):
    pass


class native_system_typography_event_t(Structure):
    pass


class native_system_color_entry_t(Structure):
    pass


class native_system_colors_snapshot_t(Structure):
    pass


class native_system_colors_event_changed_t(Structure):
    pass


class native_system_colors_event_data_t(Union):
    pass


class native_system_colors_event_t(Structure):
    pass


class native_font_family_info_t(Structure):
    pass


class native_font_match_options_t(Structure):
    pass


class native_font_match_result_t(Structure):
    pass


class native_font_face_info_t(Structure):
    pass


class native_font_family_capabilities_t(Structure):
    pass


class native_font_manager_event_font_list_changed_t(Structure):
    pass


class native_font_manager_event_data_t(Union):
    pass


class native_font_manager_event_t(Structure):
    pass


class native_secure_read_result_t(Structure):
    pass


class native_biometric_auth_options_t(Structure):
    pass


class native_biometric_auth_result_t(Structure):
    pass


class native_barcode_scan_options_t(Structure):
    pass


class native_location_options_t(Structure):
    pass


class native_location_t(Structure):
    pass


class native_location_query_result_t(Structure):
    pass


class native_location_event_updated_t(Structure):
    pass


class native_location_event_failed_t(Structure):
    pass


class native_location_event_data_t(Union):
    pass


class native_location_event_t(Structure):
    pass


class native_sensor_event_vector_t(Structure):
    pass


class native_sensor_event_proximity_t(Structure):
    pass


class native_sensor_event_scalar_t(Structure):
    pass


class native_sensor_event_data_t(Union):
    pass


class native_sensor_event_t(Structure):
    pass


class native_notification_permission_options_t(Structure):
    pass


class native_notification_permission_result_t(Structure):
    pass


class native_notification_channel_t(Structure):
    pass


class native_notification_request_t(Structure):
    pass


class native_notification_event_activated_t(Structure):
    pass


class native_notification_event_shown_t(Structure):
    pass


class native_notification_event_closed_t(Structure):
    pass


class native_notification_event_failed_t(Structure):
    pass


class native_notification_event_data_t(Union):
    pass


class native_notification_event_t(Structure):
    pass


class native_image_rgba_buffer_t(Structure):
    pass


class native_media_save_result_t(Structure):
    pass


class native_media_pick_options_t(Structure):
    pass


class native_camera_capture_options_t(Structure):
    pass


class native_camera_capture_result_t(Structure):
    pass


class native_permission_request_item_t(Structure):
    pass


class native_permission_result_t(Structure):
    pass


class native_view_capture_options_t(Structure):
    pass


class native_view_capture_result_t(Structure):
    pass


class native_capture_source_selection_options_t(Structure):
    pass


class native_screen_capture_options_t(Structure):
    pass


class native_screen_recording_options_t(Structure):
    pass


class native_screen_recording_event_completed_t(Structure):
    pass


class native_screen_recording_event_failed_t(Structure):
    pass


class native_screen_recording_event_data_t(Union):
    pass


class native_screen_recording_event_t(Structure):
    pass


class native_audio_capture_options_t(Structure):
    pass


class native_audio_capture_event_samples_t(Structure):
    pass


class native_audio_capture_event_stopped_t(Structure):
    pass


class native_audio_capture_event_data_t(Union):
    pass


class native_audio_capture_event_t(Structure):
    pass


class native_audio_session_event_interrupted_t(Structure):
    pass


class native_audio_session_event_route_changed_t(Structure):
    pass


class native_audio_session_event_data_t(Union):
    pass


class native_audio_session_event_t(Structure):
    pass


class native_audio_player_event_state_changed_t(Structure):
    pass


class native_audio_player_event_failed_t(Structure):
    pass


class native_audio_player_event_data_t(Union):
    pass


class native_audio_player_event_t(Structure):
    pass


class native_audio_file_record_options_t(Structure):
    pass


class native_audio_stream_record_options_t(Structure):
    pass


class native_audio_recorder_event_samples_t(Structure):
    pass


class native_audio_recorder_event_meter_t(Structure):
    pass


class native_audio_recorder_event_completed_t(Structure):
    pass


class native_audio_recorder_event_failed_t(Structure):
    pass


class native_audio_recorder_event_data_t(Union):
    pass


class native_audio_recorder_event_t(Structure):
    pass


class native_speech_synthesis_options_t(Structure):
    pass


class native_speech_synthesizer_event_state_changed_t(Structure):
    pass


class native_speech_synthesizer_event_failed_t(Structure):
    pass


class native_speech_synthesizer_event_data_t(Union):
    pass


class native_speech_synthesizer_event_t(Structure):
    pass


class native_speech_authorization_result_t(Structure):
    pass


class native_speech_recognition_options_t(Structure):
    pass


class native_speech_recognizer_event_speech_recognition_partial_t(Structure):
    pass


class native_speech_recognizer_event_speech_recognition_final_t(Structure):
    pass


class native_speech_recognizer_event_speech_recognition_audio_level_t(Structure):
    pass


class native_speech_recognizer_event_speech_recognition_interrupted_t(Structure):
    pass


class native_speech_recognizer_event_speech_recognition_failed_t(Structure):
    pass


class native_speech_recognizer_event_data_t(Union):
    pass


class native_speech_recognizer_event_t(Structure):
    pass


class native_share_content_t(Structure):
    pass


class native_share_result_t(Structure):
    pass


class native_now_playing_metadata_t(Structure):
    pass


class native_media_session_event_media_remote_command_t(Structure):
    pass


class native_media_session_event_data_t(Union):
    pass


class native_media_session_event_t(Structure):
    pass


class native_ble_peripheral_event_ble_connection_state_changed_t(Structure):
    pass


class native_ble_peripheral_event_ble_characteristic_changed_t(Structure):
    pass


class native_ble_peripheral_event_data_t(Union):
    pass


class native_ble_peripheral_event_t(Structure):
    pass


class native_ble_event_state_changed_t(Structure):
    pass


class native_ble_event_peripheral_discovered_t(Structure):
    pass


class native_ble_event_data_t(Union):
    pass


class native_ble_event_t(Structure):
    pass


class native_nfc_ndef_record_t(Structure):
    pass


class native_nfc_event_tag_discovered_t(Structure):
    pass


class native_nfc_event_session_stopped_t(Structure):
    pass


class native_nfc_event_data_t(Union):
    pass


class native_nfc_event_t(Structure):
    pass


class native_text_range_t(Structure):
    pass


class native_text_measure_options_t(Structure):
    pass


class native_font_metrics_options_t(Structure):
    pass


class native_font_metrics_t(Structure):
    pass


class native_view_frame_update_t(Structure):
    pass


class native_text_run_t(Structure):
    pass


class native_text_layout_options_t(Structure):
    pass


class native_text_layout_metrics_t(Structure):
    pass


class native_text_metrics_t(Structure):
    pass


class native_view_text_diagnostics_t(Structure):
    pass


class native_view_diagnostics_t(Structure):
    pass


class native_control_measure_options_t(Structure):
    pass


class native_control_measure_result_t(Structure):
    pass


class native_view_interaction_state_t(Structure):
    pass


class native_view_event_interaction_state_changed_t(Structure):
    pass


class native_view_event_text_field_changed_t(Structure):
    pass


class native_view_event_resized_t(Structure):
    pass


class native_view_event_pointer_t(Structure):
    pass


class native_view_event_scroll_t(Structure):
    pass


class native_view_event_key_t(Structure):
    pass


class native_view_event_text_view_changed_t(Structure):
    pass


class native_view_event_text_view_content_height_changed_t(Structure):
    pass


class native_view_event_text_view_paste_requested_t(Structure):
    pass


class native_view_event_frame_notification_t(Structure):
    pass


class native_view_event_data_t(Union):
    pass


class native_view_event_t(Structure):
    pass


class native_path_command_t(Structure):
    pass


class native_gradient_stop_t(Structure):
    pass


class native_stroke_dash_t(Structure):
    pass


class native_canvas_stroke_style_t(Structure):
    pass


class native_taskbar_flash_options_t(Structure):
    pass


class native_taskbar_event_thumbnail_button_clicked_t(Structure):
    pass


class native_taskbar_event_data_t(Union):
    pass


class native_taskbar_event_t(Structure):
    pass


class native_popup_window_options_t(Structure):
    pass


class native_window_event_moved_t(Structure):
    pass


class native_window_event_resized_t(Structure):
    pass


class native_window_event_close_requested_t(Structure):
    pass


class native_window_event_property_changed_t(Structure):
    pass


class native_window_event_occlusion_changed_t(Structure):
    pass


class native_window_event_docked_t(Structure):
    pass


class native_window_event_scale_factor_changed_t(Structure):
    pass


class native_window_event_modifiers_changed_t(Structure):
    pass


class native_window_event_safe_area_insets_changed_t(Structure):
    pass


class native_window_event_data_t(Union):
    pass


class native_window_event_t(Structure):
    pass


class native_web_auth_result_t(Structure):
    pass


class native_window_drag_event_t(Structure):
    pass


class native_drag_source_event_ended_t(Structure):
    pass


class native_drag_source_event_data_t(Union):
    pass


class native_drag_source_event_t(Structure):
    pass


class native_drop_target_event_dropped_t(Structure):
    pass


class native_drop_target_event_failed_t(Structure):
    pass


class native_drop_target_event_data_t(Union):
    pass


class native_drop_target_event_t(Structure):
    pass


class native_popup_layout_result_t(Structure):
    pass


class native_menu_event_opened_t(Structure):
    pass


class native_menu_event_closed_t(Structure):
    pass


class native_menu_event_item_clicked_t(Structure):
    pass


class native_menu_event_item_submenu_opened_t(Structure):
    pass


class native_menu_event_item_submenu_closed_t(Structure):
    pass


class native_menu_event_item_validating_t(Structure):
    pass


class native_menu_event_data_t(Union):
    pass


class native_menu_event_t(Structure):
    pass


class native_tray_icon_event_clicked_t(Structure):
    pass


class native_tray_icon_event_right_clicked_t(Structure):
    pass


class native_tray_icon_event_double_clicked_t(Structure):
    pass


class native_tray_icon_event_data_t(Union):
    pass


class native_tray_icon_event_t(Structure):
    pass


class native_shortcut_options_t(Structure):
    pass


class native_shortcut_event_registration_failed_t(Structure):
    pass


class native_shortcut_event_data_t(Union):
    pass


class native_shortcut_event_t(Structure):
    pass


class native_application_metadata_t(Structure):
    pass


class native_frontmost_application_t(Structure):
    pass


class native_application_event_exiting_t(Structure):
    pass


class native_application_event_quit_requested_t(Structure):
    pass


class native_application_event_system_brightness_changed_t(Structure):
    pass


class native_application_event_second_instance_t(Structure):
    pass


class native_application_event_reopened_t(Structure):
    pass


class native_application_event_system_shutdown_t(Structure):
    pass


class native_application_event_system_session_changed_t(Structure):
    pass


class native_application_event_running_application_launched_t(Structure):
    pass


class native_application_event_running_application_terminated_t(Structure):
    pass


class native_application_event_lifecycle_phase_changed_t(Structure):
    pass


class native_application_event_memory_warning_t(Structure):
    pass


class native_application_event_locale_changed_t(Structure):
    pass


class native_application_event_data_t(Union):
    pass


class native_application_event_t(Structure):
    pass


class native_biometric_type_list_t(Structure):
    pass


class native_control_size_list_t(Structure):
    pass


class native_network_transport_list_t(Structure):
    pass


class native_permission_list_t(Structure):
    pass


class native_permission_status_list_t(Structure):
    pass


class native_barcode_list_t(Structure):
    pass


class native_ble_peripheral_list_t(Structure):
    pass


class native_display_list_t(Structure):
    pass


class native_geo_place_list_t(Structure):
    pass


class native_media_asset_list_t(Structure):
    pass


class native_menu_item_list_t(Structure):
    pass


class native_picked_contact_list_t(Structure):
    pass


class native_running_application_list_t(Structure):
    pass


class native_shortcut_list_t(Structure):
    pass


class native_speech_voice_list_t(Structure):
    pass


class native_taskbar_thumbnail_button_list_t(Structure):
    pass


class native_tray_icon_list_t(Structure):
    pass


class native_view_list_t(Structure):
    pass


class native_window_list_t(Structure):
    pass


# --- callbacks ---

native_accessibility_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_accessibility_event_t),
    c_void_p,
)
native_application_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_application_event_t),
    c_void_p,
)
native_audio_capture_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_audio_capture_event_t),
    c_void_p,
)
native_audio_player_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_audio_player_event_t),
    c_void_p,
)
native_audio_recorder_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_audio_recorder_event_t),
    c_void_p,
)
native_audio_session_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_audio_session_event_t),
    c_void_p,
)
native_ble_event_callback_t = CFUNCTYPE(None, POINTER(native_ble_event_t), c_void_p)
native_ble_peripheral_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_ble_peripheral_event_t),
    c_void_p,
)
native_bool_callback_t = CFUNCTYPE(None, c_bool, c_void_p)
native_callback_barcode_scan_session_payload_t = CFUNCTYPE(
    None,
    c_uint64,
    c_uint64,
    c_void_p,
)
native_callback_biometric_auth_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_biometric_auth_result_t),
    c_uint64,
    c_void_p,
)
native_callback_bool_capture_source_payload_t = CFUNCTYPE(
    None,
    c_bool,
    c_uint64,
    c_uint64,
    c_void_p,
)
native_callback_bool_clipboard_data_payload_t = CFUNCTYPE(
    None,
    c_bool,
    POINTER(native_clipboard_data_t),
    c_uint64,
    c_void_p,
)
native_callback_bool_image_payload_t = CFUNCTYPE(
    None,
    c_bool,
    c_uint64,
    c_uint64,
    c_void_p,
)
native_callback_bool_std_optional_std_string_payload_t = CFUNCTYPE(
    None,
    c_bool,
    c_char_p,
    c_uint64,
    c_void_p,
)
native_callback_bool_std_string_payload_t = CFUNCTYPE(
    None,
    c_bool,
    c_char_p,
    c_uint64,
    c_void_p,
)
native_callback_bool_std_vector_std_string_payload_t = CFUNCTYPE(
    None,
    c_bool,
    POINTER(native_string_list_t),
    c_uint64,
    c_void_p,
)
native_callback_camera_capture_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_camera_capture_result_t),
    c_uint64,
    c_void_p,
)
native_callback_contact_pick_session_payload_t = CFUNCTYPE(
    None,
    c_uint64,
    c_uint64,
    c_void_p,
)
native_callback_file_import_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_file_import_result_t),
    c_uint64,
    c_void_p,
)
native_callback_geocode_session_payload_t = CFUNCTYPE(
    None,
    c_uint64,
    c_uint64,
    c_void_p,
)
native_callback_location_query_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_location_query_result_t),
    c_uint64,
    c_void_p,
)
native_callback_media_pick_session_payload_t = CFUNCTYPE(
    None,
    c_uint64,
    c_uint64,
    c_void_p,
)
native_callback_media_save_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_media_save_result_t),
    c_uint64,
    c_void_p,
)
native_callback_notification_permission_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_notification_permission_result_t),
    c_uint64,
    c_void_p,
)
native_callback_permission_batch_result_payload_t = CFUNCTYPE(
    None,
    c_uint64,
    c_uint64,
    c_void_p,
)
native_callback_permission_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_permission_result_t),
    c_uint64,
    c_void_p,
)
native_callback_share_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_share_result_t),
    c_uint64,
    c_void_p,
)
native_callback_speech_authorization_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_speech_authorization_result_t),
    c_uint64,
    c_void_p,
)
native_callback_std_vector_uint8_t_payload_t = CFUNCTYPE(
    None,
    native_bytes_view_t,
    c_uint64,
    c_void_p,
)
native_callback_url_open_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_url_open_result_t),
    c_uint64,
    c_void_p,
)
native_callback_view_capture_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_view_capture_result_t),
    c_uint64,
    c_void_p,
)
native_callback_web_auth_result_payload_t = CFUNCTYPE(
    None,
    POINTER(native_web_auth_result_t),
    c_uint64,
    c_void_p,
)
native_clipboard_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_clipboard_event_t),
    c_void_p,
)
native_display_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_display_event_t),
    c_void_p,
)
native_double_callback_t = CFUNCTYPE(None, c_double, c_void_p)
native_double_double_callback_t = CFUNCTYPE(None, c_double, c_double, c_void_p)
native_drag_source_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_drag_source_event_t),
    c_void_p,
)
native_drop_target_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_drop_target_event_t),
    c_void_p,
)
native_file_watch_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_file_watch_event_t),
    c_void_p,
)
native_font_manager_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_font_manager_event_t),
    c_void_p,
)
native_frame_clock_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_frame_clock_event_t),
    c_void_p,
)
native_http_client_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_http_client_event_t),
    c_void_p,
)
native_int_callback_t = CFUNCTYPE(None, c_int, c_void_p)
native_keyboard_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_keyboard_event_t),
    c_void_p,
)
native_location_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_location_event_t),
    c_void_p,
)
native_longlong_callback_t = CFUNCTYPE(None, c_longlong, c_void_p)
native_longlong_int_callback_t = CFUNCTYPE(None, c_longlong, c_int, c_void_p)
native_media_session_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_media_session_event_t),
    c_void_p,
)
native_menu_event_callback_t = CFUNCTYPE(None, POINTER(native_menu_event_t), c_void_p)
native_network_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_network_event_t),
    c_void_p,
)
native_nfc_event_callback_t = CFUNCTYPE(None, POINTER(native_nfc_event_t), c_void_p)
native_notification_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_notification_event_t),
    c_void_p,
)
native_power_event_callback_t = CFUNCTYPE(None, POINTER(native_power_event_t), c_void_p)
native_protocol_handler_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_protocol_handler_event_t),
    c_void_p,
)
native_release_user_data_t = CFUNCTYPE(None, c_void_p)
native_screen_recording_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_screen_recording_event_t),
    c_void_p,
)
native_sensor_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_sensor_event_t),
    c_void_p,
)
native_shortcut_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_shortcut_event_t),
    c_void_p,
)
native_speech_recognizer_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_speech_recognizer_event_t),
    c_void_p,
)
native_speech_synthesizer_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_speech_synthesizer_event_t),
    c_void_p,
)
native_system_colors_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_system_colors_event_t),
    c_void_p,
)
native_system_typography_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_system_typography_event_t),
    c_void_p,
)
native_taskbar_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_taskbar_event_t),
    c_void_p,
)
native_timer_event_callback_t = CFUNCTYPE(None, POINTER(native_timer_event_t), c_void_p)
native_tray_icon_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_tray_icon_event_t),
    c_void_p,
)
native_uint_callback_t = CFUNCTYPE(None, c_uint, c_void_p)
native_view_event_callback_t = CFUNCTYPE(None, POINTER(native_view_event_t), c_void_p)
native_void_callback_t = CFUNCTYPE(None, c_void_p)
native_window_drag_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_window_drag_event_t),
    c_void_p,
)
native_window_event_callback_t = CFUNCTYPE(
    None,
    POINTER(native_window_event_t),
    c_void_p,
)

# --- structure layouts, in dependency order ---

native_clipboard_data_t._fields_ = [
    ("text", c_char_p),
    ("html", c_char_p),
    ("rtf", c_char_p),
    ("image", c_uint64),
    ("file_paths", native_string_list_t),
    ("is_concealed", c_bool),
    ("is_local_only", c_bool),
]
native_clipboard_event_t._fields_ = [
    ("type", c_int),
]
native_point_t._fields_ = [
    ("x", c_double),
    ("y", c_double),
]
native_size_t._fields_ = [
    ("width", c_double),
    ("height", c_double),
]
native_rectangle_t._fields_ = [
    ("x", c_double),
    ("y", c_double),
    ("width", c_double),
    ("height", c_double),
]
native_edge_insets_t._fields_ = [
    ("top", c_double),
    ("right", c_double),
    ("bottom", c_double),
    ("left", c_double),
]
native_color_t._fields_ = [
    ("r", c_ubyte),
    ("g", c_ubyte),
    ("b", c_ubyte),
    ("a", c_ubyte),
]
native_keyboard_accelerator_t._fields_ = [
    ("modifiers", c_int),
    ("key", c_char_p),
]
native_keyboard_event_modifier_keys_changed_t._fields_ = [
    ("modifier_keys", c_uint),
]
native_keyboard_event_data_t._fields_ = [
    ("modifier_keys_changed", native_keyboard_event_modifier_keys_changed_t),
]
native_keyboard_event_t._fields_ = [
    ("type", c_int),
    ("keycode", c_int),
    ("data", native_keyboard_event_data_t),
]
native_accessibility_display_preferences_t._fields_ = [
    ("increase_contrast", c_int),
    ("reduce_transparency", c_int),
    ("reduce_motion", c_int),
    ("has_text_scale", c_bool),
    ("text_scale", c_double),
]
native_accessibility_event_display_preferences_changed_t._fields_ = [
    ("preferences", native_accessibility_display_preferences_t),
]
native_accessibility_event_data_t._fields_ = [
    (
        "display_preferences_changed",
        native_accessibility_event_display_preferences_changed_t,
    ),
]
native_accessibility_event_t._fields_ = [
    ("type", c_int),
    ("data", native_accessibility_event_data_t),
]
native_display_event_t._fields_ = [
    ("type", c_int),
    ("display", c_uint64),
]
native_url_open_result_t._fields_ = [
    ("success", c_bool),
    ("error_code", c_int),
    ("error_message", c_char_p),
]
native_file_read_text_result_t._fields_ = [
    ("status", c_int),
    ("content", c_char_p),
]
native_disk_space_t._fields_ = [
    ("success", c_bool),
    ("total_bytes", c_uint64),
    ("used_bytes", c_uint64),
    ("available_bytes", c_uint64),
]
native_file_import_result_t._fields_ = [
    ("status", c_int),
    ("local_path", c_char_p),
    ("display_name", c_char_p),
    ("mime_type", c_char_p),
    ("byte_size", c_longlong),
]
native_file_watch_event_t._fields_ = [
    ("type", c_int),
    ("watch_id", c_uint),
    ("path", c_char_p),
]
native_timer_event_t._fields_ = [
    ("type", c_int),
    ("timer_id", c_uint),
]
native_frame_clock_event_t._fields_ = [
    ("type", c_int),
    ("frame_clock_id", c_uint),
    ("frame_count", c_uint64),
    ("delta_seconds", c_double),
]
native_http_request_options_t._fields_ = [
    ("method", c_int),
    ("headers", native_string_map_t),
    ("range_start", c_longlong),
    ("range_end", c_longlong),
    ("timeout_ms", c_longlong),
    ("max_response_bytes", c_longlong),
]
native_http_response_t._fields_ = [
    ("status_code", c_longlong),
    ("headers", native_string_map_t),
    ("body", native_bytes_t),
    ("content_length", c_longlong),
    ("bytes_received", c_longlong),
    ("error", c_int),
    ("error_message", c_char_p),
]
native_http_client_event_progress_t._fields_ = [
    ("bytes_received", c_longlong),
    ("content_length", c_longlong),
]
native_http_client_event_response_t._fields_ = [
    ("status_code", c_longlong),
    ("headers", native_string_map_t),
    ("body", native_bytes_t),
    ("content_length", c_longlong),
    ("bytes_received", c_longlong),
    ("error", c_int),
    ("error_message", c_char_p),
    ("response", native_http_response_t),
]
native_http_client_event_data_t._fields_ = [
    ("progress", native_http_client_event_progress_t),
    ("response", native_http_client_event_response_t),
]
native_http_client_event_t._fields_ = [
    ("type", c_int),
    ("client_id", c_uint),
    ("data", native_http_client_event_data_t),
]
native_protocol_handler_event_protocol_url_received_t._fields_ = [
    ("url", c_char_p),
]
native_protocol_handler_event_data_t._fields_ = [
    ("protocol_url_received", native_protocol_handler_event_protocol_url_received_t),
]
native_protocol_handler_event_t._fields_ = [
    ("type", c_int),
    ("data", native_protocol_handler_event_data_t),
]
native_network_state_t._fields_ = [
    ("connectivity", c_int),
    ("primary_transport", c_int),
    ("cellular_generation", c_int),
    ("is_online", c_bool),
    ("is_metered", c_bool),
    ("is_constrained", c_bool),
    ("is_vpn_active", c_bool),
]
native_network_event_changed_t._fields_ = [
    ("state", native_network_state_t),
]
native_network_event_data_t._fields_ = [
    ("changed", native_network_event_changed_t),
]
native_network_event_t._fields_ = [
    ("type", c_int),
    ("data", native_network_event_data_t),
]
native_power_event_battery_changed_t._fields_ = [
    ("battery_level", c_int),
    ("battery_state", c_int),
]
native_power_event_save_mode_changed_t._fields_ = [
    ("is_power_save_mode", c_bool),
]
native_power_event_thermal_state_changed_t._fields_ = [
    ("thermal_state", c_int),
]
native_power_event_data_t._fields_ = [
    ("battery_changed", native_power_event_battery_changed_t),
    ("save_mode_changed", native_power_event_save_mode_changed_t),
    ("thermal_state_changed", native_power_event_thermal_state_changed_t),
]
native_power_event_t._fields_ = [
    ("type", c_int),
    ("data", native_power_event_data_t),
]
native_system_font_info_t._fields_ = [
    ("family_name", c_char_p),
    ("size", c_double),
    ("weight", c_int),
    ("italic", c_bool),
]
native_control_sizing_metrics_t._fields_ = [
    ("control_size", c_int),
    ("is_native_tier", c_bool),
    ("font_size", c_double),
    ("standard_height", c_double),
    ("min_height", c_double),
]
native_system_typography_snapshot_t._fields_ = [
    ("valid", c_bool),
    ("body_font", native_system_font_info_t),
    ("label_font", native_system_font_info_t),
    ("monospace_font", native_system_font_info_t),
    ("text_scale_factor", c_double),
    ("display_scale_factor", c_double),
]
native_system_typography_event_changed_t._fields_ = [
    ("snapshot", native_system_typography_snapshot_t),
]
native_system_typography_event_data_t._fields_ = [
    ("changed", native_system_typography_event_changed_t),
]
native_system_typography_event_t._fields_ = [
    ("type", c_int),
    ("data", native_system_typography_event_data_t),
]
native_system_color_entry_t._fields_ = [
    ("available", c_bool),
    ("color", native_color_t),
    ("source", c_int),
]
native_system_colors_snapshot_t._fields_ = [
    ("valid", c_bool),
    ("window_id", c_uint),
    ("backend", c_int),
    ("color_space", c_int),
    ("effective_brightness", c_int),
    ("high_contrast", c_bool),
    ("window_active", c_bool),
    ("per_window_appearance_supported", c_bool),
    ("primary_text", native_system_color_entry_t),
    ("secondary_text", native_system_color_entry_t),
    ("disabled_text", native_system_color_entry_t),
    ("window_background", native_system_color_entry_t),
    ("control_background", native_system_color_entry_t),
    ("separator", native_system_color_entry_t),
    ("accent", native_system_color_entry_t),
    ("selected_background", native_system_color_entry_t),
    ("selected_text", native_system_color_entry_t),
    ("unfocused_selected_background", native_system_color_entry_t),
    ("unfocused_selected_text", native_system_color_entry_t),
    ("focus_ring", native_system_color_entry_t),
]
native_system_colors_event_changed_t._fields_ = [
    ("window_id", c_uint),
    ("change_reason", c_int),
    ("snapshot", native_system_colors_snapshot_t),
]
native_system_colors_event_data_t._fields_ = [
    ("changed", native_system_colors_event_changed_t),
]
native_system_colors_event_t._fields_ = [
    ("type", c_int),
    ("data", native_system_colors_event_data_t),
]
native_font_family_info_t._fields_ = [
    ("name", c_char_p),
    ("display_name", c_char_p),
    ("is_monospace", c_bool),
    ("is_available", c_bool),
]
native_font_match_options_t._fields_ = [
    ("font_family", c_char_p),
    ("font_size", c_double),
    ("font_weight", c_int),
    ("italic", c_bool),
    ("sample_text", c_char_p),
]
native_font_match_result_t._fields_ = [
    ("status", c_int),
    ("is_available", c_bool),
    ("backend", c_char_p),
    ("requested_family", c_char_p),
    ("resolved_family", c_char_p),
    ("resolved_face", c_char_p),
    ("postscript_name", c_char_p),
    ("font_size", c_double),
    ("requested_weight", c_int),
    ("resolved_weight", c_int),
    ("requested_italic", c_bool),
    ("resolved_italic", c_bool),
    ("is_variable_font", c_bool),
    ("is_synthetic_bold", c_bool),
    ("is_synthetic_italic", c_bool),
    ("is_family_fallback", c_bool),
    ("is_weight_approximated", c_bool),
    ("is_glyph_fallback", c_bool),
    ("is_fallback", c_bool),
    ("fallback_granularity", c_int),
    ("glyph_fallback_families", native_string_list_t),
]
native_font_face_info_t._fields_ = [
    ("is_available", c_bool),
    ("family_name", c_char_p),
    ("face_name", c_char_p),
    ("postscript_name", c_char_p),
    ("weight", c_int),
    ("italic", c_bool),
    ("is_variable", c_bool),
    ("min_weight", c_int),
    ("max_weight", c_int),
]
native_font_family_capabilities_t._fields_ = [
    ("is_available", c_bool),
    ("backend", c_char_p),
    ("requested_family", c_char_p),
    ("resolved_family", c_char_p),
    ("weight_matching_mode", c_int),
    ("is_variable_weight", c_bool),
    ("min_weight", c_int),
    ("max_weight", c_int),
    ("supports_italic", c_bool),
    ("fallback_granularity", c_int),
    ("face_count", c_ulong),
    ("face_names", native_string_list_t),
]
native_font_manager_event_font_list_changed_t._fields_ = [
    ("added_families", native_string_list_t),
    ("removed_families", native_string_list_t),
]
native_font_manager_event_data_t._fields_ = [
    ("font_list_changed", native_font_manager_event_font_list_changed_t),
]
native_font_manager_event_t._fields_ = [
    ("type", c_int),
    ("data", native_font_manager_event_data_t),
]
native_secure_read_result_t._fields_ = [
    ("status", c_int),
    ("value", c_char_p),
]
native_biometric_auth_options_t._fields_ = [
    ("title", c_char_p),
    ("subtitle", c_char_p),
    ("fallback_button_title", c_char_p),
    ("allow_device_credential", c_bool),
    ("is_confirmation_required", c_bool),
]
native_biometric_auth_result_t._fields_ = [
    ("status", c_int),
    ("is_authenticated", c_bool),
    ("error_message", c_char_p),
]
native_barcode_scan_options_t._fields_ = [
    ("format_mask", c_uint),
    ("allow_gallery_import", c_bool),
    ("enable_auto_zoom", c_bool),
]
native_location_options_t._fields_ = [
    ("accuracy", c_int),
    ("distance_filter_meters", c_double),
    ("interval_ms", c_longlong),
    ("timeout_ms", c_longlong),
    ("allow_background", c_bool),
]
native_location_t._fields_ = [
    ("latitude", c_double),
    ("longitude", c_double),
    ("altitude", c_double),
    ("horizontal_accuracy", c_double),
    ("vertical_accuracy", c_double),
    ("speed_mps", c_double),
    ("course_degrees", c_double),
    ("timestamp_ms", c_longlong),
    ("is_mock", c_bool),
]
native_location_query_result_t._fields_ = [
    ("status", c_int),
    ("location", native_location_t),
    ("error_message", c_char_p),
]
native_location_event_updated_t._fields_ = [
    ("location", native_location_t),
]
native_location_event_failed_t._fields_ = [
    ("status", c_int),
    ("message", c_char_p),
]
native_location_event_data_t._fields_ = [
    ("updated", native_location_event_updated_t),
    ("failed", native_location_event_failed_t),
]
native_location_event_t._fields_ = [
    ("type", c_int),
    ("data", native_location_event_data_t),
]
native_sensor_event_vector_t._fields_ = [
    ("x", c_double),
    ("y", c_double),
    ("z", c_double),
]
native_sensor_event_proximity_t._fields_ = [
    ("is_near", c_bool),
    ("distance_cm", c_double),
]
native_sensor_event_scalar_t._fields_ = [
    ("value", c_double),
]
native_sensor_event_data_t._fields_ = [
    ("vector", native_sensor_event_vector_t),
    ("proximity", native_sensor_event_proximity_t),
    ("scalar", native_sensor_event_scalar_t),
]
native_sensor_event_t._fields_ = [
    ("type", c_int),
    ("sensor_type", c_int),
    ("sensor_timestamp_ns", c_longlong),
    ("data", native_sensor_event_data_t),
]
native_notification_permission_options_t._fields_ = [
    ("allow_alert", c_bool),
    ("allow_sound", c_bool),
    ("allow_badge", c_bool),
    ("allow_provisional", c_bool),
]
native_notification_permission_result_t._fields_ = [
    ("status", c_int),
]
native_notification_channel_t._fields_ = [
    ("id", c_char_p),
    ("name", c_char_p),
    ("description", c_char_p),
    ("importance", c_int),
    ("enable_sound", c_bool),
    ("enable_vibration", c_bool),
    ("show_badge", c_bool),
]
native_notification_request_t._fields_ = [
    ("tag", c_char_p),
    ("title", c_char_p),
    ("subtitle", c_char_p),
    ("body", c_char_p),
    ("channel_id", c_char_p),
    ("payload", c_char_p),
    ("actions", native_string_list_t),
    ("is_silent", c_bool),
    ("badge_number", c_int),
    ("delay_ms", c_longlong),
]
native_notification_event_activated_t._fields_ = [
    ("argument", c_char_p),
    ("tag", c_char_p),
    ("action_index", c_int),
    ("payload", c_char_p),
]
native_notification_event_shown_t._fields_ = [
    ("tag", c_char_p),
]
native_notification_event_closed_t._fields_ = [
    ("tag", c_char_p),
    ("reason", c_int),
]
native_notification_event_failed_t._fields_ = [
    ("tag", c_char_p),
    ("message", c_char_p),
]
native_notification_event_data_t._fields_ = [
    ("activated", native_notification_event_activated_t),
    ("shown", native_notification_event_shown_t),
    ("closed", native_notification_event_closed_t),
    ("failed", native_notification_event_failed_t),
]
native_notification_event_t._fields_ = [
    ("type", c_int),
    ("data", native_notification_event_data_t),
]
native_image_rgba_buffer_t._fields_ = [
    ("width", c_int),
    ("height", c_int),
    ("pixels", native_bytes_t),
]
native_media_save_result_t._fields_ = [
    ("status", c_int),
    ("asset_uri", c_char_p),
    ("error_message", c_char_p),
]
native_media_pick_options_t._fields_ = [
    ("filter", c_int),
    ("max_selection", c_int),
    ("include_live_photo", c_bool),
    ("max_dimension_px", c_int),
    ("image_quality", c_double),
]
native_camera_capture_options_t._fields_ = [
    ("capture_type", c_int),
    ("preferred_camera", c_int),
    ("max_video_duration_seconds", c_double),
    ("image_quality", c_double),
]
native_camera_capture_result_t._fields_ = [
    ("status", c_int),
    ("asset", c_uint64),
    ("error_message", c_char_p),
]
native_permission_request_item_t._fields_ = [
    ("permission", c_int),
]
native_permission_result_t._fields_ = [
    ("permission", c_int),
    ("status", c_int),
    ("error_message", c_char_p),
]
native_view_capture_options_t._fields_ = [
    ("method", c_int),
    ("window_source", c_uint64),
    ("clip_to_ancestors", c_bool),
    ("preserve_transparency", c_bool),
    ("include_cursor", c_bool),
    ("region_enabled", c_bool),
    ("region", native_rectangle_t),
]
native_view_capture_result_t._fields_ = [
    ("status", c_int),
    ("method", c_int),
    ("view_backend", c_int),
    ("image", c_uint64),
    ("pixel_size", native_size_t),
    ("scale_factor", c_double),
    ("pixel_format", c_int),
    ("color_space", c_int),
    ("occlusion_behavior", c_int),
    ("logical_bounds", native_rectangle_t),
    ("pixel_bounds", native_rectangle_t),
    ("preserves_transparency", c_bool),
    ("error_message", c_char_p),
]
native_capture_source_selection_options_t._fields_ = [
    ("allow_displays", c_bool),
    ("allow_windows", c_bool),
    ("parent_window", c_uint64),
]
native_screen_capture_options_t._fields_ = [
    ("include_cursor", c_bool),
    ("exclude_own_windows", c_bool),
    ("crop_enabled", c_bool),
    ("crop", native_rectangle_t),
]
native_screen_recording_options_t._fields_ = [
    ("capture", native_screen_capture_options_t),
    ("frame_rate", c_double),
    ("video_bitrate", c_ulong),
]
native_screen_recording_event_completed_t._fields_ = [
    ("file_path", c_char_p),
    ("duration", c_double),
]
native_screen_recording_event_failed_t._fields_ = [
    ("message", c_char_p),
]
native_screen_recording_event_data_t._fields_ = [
    ("completed", native_screen_recording_event_completed_t),
    ("failed", native_screen_recording_event_failed_t),
]
native_screen_recording_event_t._fields_ = [
    ("type", c_int),
    ("data", native_screen_recording_event_data_t),
]
native_audio_capture_options_t._fields_ = [
    ("process_id", c_ulong),
    ("application_identifier", c_char_p),
    ("exclude_own_audio", c_bool),
    ("sample_rate", c_int),
    ("channel_count", c_int),
    ("deliver_on_audio_thread", c_bool),
]
native_audio_capture_event_samples_t._fields_ = [
    ("pcm_base64", c_char_p),
]
native_audio_capture_event_stopped_t._fields_ = [
    ("message", c_char_p),
]
native_audio_capture_event_data_t._fields_ = [
    ("samples", native_audio_capture_event_samples_t),
    ("stopped", native_audio_capture_event_stopped_t),
]
native_audio_capture_event_t._fields_ = [
    ("type", c_int),
    ("data", native_audio_capture_event_data_t),
]
native_audio_session_event_interrupted_t._fields_ = [
    ("interruption_type", c_int),
    ("should_resume", c_bool),
]
native_audio_session_event_route_changed_t._fields_ = [
    ("reason", c_int),
    ("current_route", c_int),
]
native_audio_session_event_data_t._fields_ = [
    ("interrupted", native_audio_session_event_interrupted_t),
    ("route_changed", native_audio_session_event_route_changed_t),
]
native_audio_session_event_t._fields_ = [
    ("type", c_int),
    ("data", native_audio_session_event_data_t),
]
native_audio_player_event_state_changed_t._fields_ = [
    ("state", c_int),
]
native_audio_player_event_failed_t._fields_ = [
    ("message", c_char_p),
]
native_audio_player_event_data_t._fields_ = [
    ("state_changed", native_audio_player_event_state_changed_t),
    ("failed", native_audio_player_event_failed_t),
]
native_audio_player_event_t._fields_ = [
    ("type", c_int),
    ("data", native_audio_player_event_data_t),
]
native_audio_file_record_options_t._fields_ = [
    ("output_path", c_char_p),
    ("format", c_int),
    ("sample_rate", c_int),
    ("channels", c_int),
    ("bit_rate", c_int),
    ("meter_interval_ms", c_int),
]
native_audio_stream_record_options_t._fields_ = [
    ("sample_rate", c_int),
    ("channels", c_int),
    ("frame_duration_ms", c_int),
    ("meter_interval_ms", c_int),
]
native_audio_recorder_event_samples_t._fields_ = [
    ("pcm_base64", c_char_p),
    ("sample_rate", c_int),
    ("channels", c_int),
    ("frame_count", c_int),
]
native_audio_recorder_event_meter_t._fields_ = [
    ("peak_decibels", c_double),
    ("rms_decibels", c_double),
]
native_audio_recorder_event_completed_t._fields_ = [
    ("file_path", c_char_p),
    ("duration", c_double),
]
native_audio_recorder_event_failed_t._fields_ = [
    ("message", c_char_p),
]
native_audio_recorder_event_data_t._fields_ = [
    ("samples", native_audio_recorder_event_samples_t),
    ("meter", native_audio_recorder_event_meter_t),
    ("completed", native_audio_recorder_event_completed_t),
    ("failed", native_audio_recorder_event_failed_t),
]
native_audio_recorder_event_t._fields_ = [
    ("type", c_int),
    ("data", native_audio_recorder_event_data_t),
]
native_speech_synthesis_options_t._fields_ = [
    ("language", c_char_p),
    ("voice_id", c_char_p),
    ("rate", c_double),
    ("pitch", c_double),
    ("volume", c_double),
]
native_speech_synthesizer_event_state_changed_t._fields_ = [
    ("state", c_int),
]
native_speech_synthesizer_event_failed_t._fields_ = [
    ("message", c_char_p),
]
native_speech_synthesizer_event_data_t._fields_ = [
    ("state_changed", native_speech_synthesizer_event_state_changed_t),
    ("failed", native_speech_synthesizer_event_failed_t),
]
native_speech_synthesizer_event_t._fields_ = [
    ("type", c_int),
    ("data", native_speech_synthesizer_event_data_t),
]
native_speech_authorization_result_t._fields_ = [
    ("status", c_int),
]
native_speech_recognition_options_t._fields_ = [
    ("language", c_char_p),
    ("report_partial_results", c_bool),
    ("enable_audio_level", c_bool),
]
native_speech_recognizer_event_speech_recognition_partial_t._fields_ = [
    ("transcript", c_char_p),
]
native_speech_recognizer_event_speech_recognition_final_t._fields_ = [
    ("transcript", c_char_p),
]
native_speech_recognizer_event_speech_recognition_audio_level_t._fields_ = [
    ("level", c_double),
]
native_speech_recognizer_event_speech_recognition_interrupted_t._fields_ = [
    ("partial_transcript", c_char_p),
]
native_speech_recognizer_event_speech_recognition_failed_t._fields_ = [
    ("error_code", c_int),
    ("error_message", c_char_p),
    ("partial_transcript", c_char_p),
]
native_speech_recognizer_event_data_t._fields_ = [
    (
        "speech_recognition_partial",
        native_speech_recognizer_event_speech_recognition_partial_t,
    ),
    (
        "speech_recognition_final",
        native_speech_recognizer_event_speech_recognition_final_t,
    ),
    (
        "speech_recognition_audio_level",
        native_speech_recognizer_event_speech_recognition_audio_level_t,
    ),
    (
        "speech_recognition_interrupted",
        native_speech_recognizer_event_speech_recognition_interrupted_t,
    ),
    (
        "speech_recognition_failed",
        native_speech_recognizer_event_speech_recognition_failed_t,
    ),
]
native_speech_recognizer_event_t._fields_ = [
    ("type", c_int),
    ("data", native_speech_recognizer_event_data_t),
]
native_share_content_t._fields_ = [
    ("text", c_char_p),
    ("url", c_char_p),
    ("title", c_char_p),
    ("image", c_uint64),
    ("file_paths", native_string_list_t),
    ("mime_type", c_char_p),
    ("parent_window", c_uint64),
]
native_share_result_t._fields_ = [
    ("status", c_int),
    ("chosen_target", c_char_p),
    ("error_message", c_char_p),
]
native_now_playing_metadata_t._fields_ = [
    ("title", c_char_p),
    ("artist", c_char_p),
    ("album", c_char_p),
    ("duration_seconds", c_double),
    ("elapsed_seconds", c_double),
    ("playback_rate", c_double),
    ("artwork", c_uint64),
]
native_media_session_event_media_remote_command_t._fields_ = [
    ("command", c_int),
    ("seek_position_seconds", c_double),
]
native_media_session_event_data_t._fields_ = [
    ("media_remote_command", native_media_session_event_media_remote_command_t),
]
native_media_session_event_t._fields_ = [
    ("type", c_int),
    ("data", native_media_session_event_data_t),
]
native_ble_peripheral_event_ble_connection_state_changed_t._fields_ = [
    ("state", c_int),
]
native_ble_peripheral_event_ble_characteristic_changed_t._fields_ = [
    ("service_uuid", c_char_p),
    ("characteristic_uuid", c_char_p),
    ("value_base64", c_char_p),
]
native_ble_peripheral_event_data_t._fields_ = [
    (
        "ble_connection_state_changed",
        native_ble_peripheral_event_ble_connection_state_changed_t,
    ),
    (
        "ble_characteristic_changed",
        native_ble_peripheral_event_ble_characteristic_changed_t,
    ),
]
native_ble_peripheral_event_t._fields_ = [
    ("type", c_int),
    ("data", native_ble_peripheral_event_data_t),
]
native_ble_event_state_changed_t._fields_ = [
    ("state", c_int),
]
native_ble_event_peripheral_discovered_t._fields_ = [
    ("peripheral", c_uint64),
    ("rssi", c_int),
    ("service_uuids", native_string_list_t),
]
native_ble_event_data_t._fields_ = [
    ("state_changed", native_ble_event_state_changed_t),
    ("peripheral_discovered", native_ble_event_peripheral_discovered_t),
]
native_ble_event_t._fields_ = [
    ("type", c_int),
    ("data", native_ble_event_data_t),
]
native_nfc_ndef_record_t._fields_ = [
    ("tnf", c_int),
    ("type_base64", c_char_p),
    ("id_base64", c_char_p),
    ("payload_base64", c_char_p),
    ("decoded_text_or_uri", c_char_p),
]
native_nfc_event_tag_discovered_t._fields_ = [
    ("tag", c_uint64),
]
native_nfc_event_session_stopped_t._fields_ = [
    ("reason", c_int),
    ("message", c_char_p),
]
native_nfc_event_data_t._fields_ = [
    ("tag_discovered", native_nfc_event_tag_discovered_t),
    ("session_stopped", native_nfc_event_session_stopped_t),
]
native_nfc_event_t._fields_ = [
    ("type", c_int),
    ("data", native_nfc_event_data_t),
]
native_text_range_t._fields_ = [
    ("start", c_ulong),
    ("length", c_ulong),
]
native_text_measure_options_t._fields_ = [
    ("font_family", c_char_p),
    ("font_size", c_double),
    ("font_weight", c_int),
    ("italic", c_bool),
    ("max_width", c_double),
    ("line_limit", c_int),
    ("line_spacing", c_double),
    ("tracking", c_double),
    ("truncation_mode", c_int),
]
native_font_metrics_options_t._fields_ = [
    ("font_family", c_char_p),
    ("font_size", c_double),
    ("font_weight", c_int),
    ("italic", c_bool),
]
native_font_metrics_t._fields_ = [
    ("valid", c_bool),
    ("is_fallback", c_bool),
    ("resolved_family", c_char_p),
    ("font_size", c_double),
    ("ascent", c_double),
    ("descent", c_double),
    ("leading", c_double),
    ("line_height", c_double),
    ("cap_height", c_double),
    ("x_height", c_double),
]
native_view_frame_update_t._fields_ = [
    ("view_id", c_uint),
    ("frame", native_rectangle_t),
]
native_text_run_t._fields_ = [
    ("text", c_char_p),
    ("font_family", c_char_p),
    ("font_size", c_double),
    ("font_weight", c_int),
    ("italic", c_bool),
    ("underline", c_bool),
    ("strikethrough", c_bool),
    ("has_foreground", c_bool),
    ("foreground", native_color_t),
    ("tracking", c_double),
    ("link_index", c_int),
]
native_text_layout_options_t._fields_ = [
    ("font_family", c_char_p),
    ("font_size", c_double),
    ("font_weight", c_int),
    ("italic", c_bool),
    ("max_width", c_double),
    ("line_limit", c_int),
    ("line_height", c_double),
    ("line_spacing", c_double),
    ("tracking", c_double),
    ("scale_factor", c_double),
    ("text_alignment", c_int),
]
native_text_layout_metrics_t._fields_ = [
    ("valid", c_bool),
    ("backend", c_int),
    ("scale_factor", c_double),
    ("size", native_size_t),
    ("line_count", c_int),
    ("first_baseline", c_double),
    ("last_baseline", c_double),
    ("logical_bounds", native_rectangle_t),
    ("ink_bounds", native_rectangle_t),
    ("content_insets", native_edge_insets_t),
    ("clip_margins", native_edge_insets_t),
]
native_text_metrics_t._fields_ = [
    ("valid", c_bool),
    ("backend", c_int),
    ("ink_source", c_int),
    ("has_ink", c_bool),
    ("is_truncated", c_bool),
    ("line_count", c_int),
    ("first_baseline", c_double),
    ("last_baseline", c_double),
    ("layout_bounds", native_rectangle_t),
    ("ink_bounds", native_rectangle_t),
    ("clipped_ink_bounds", native_rectangle_t),
    ("ink_overhang", native_edge_insets_t),
    ("safety_margin", native_edge_insets_t),
    ("measured_size", native_size_t),
]
native_view_text_diagnostics_t._fields_ = [
    ("is_text_control", c_bool),
    ("available", c_bool),
    ("is_secure", c_bool),
    ("requested_font_family", c_char_p),
    ("has_actual_font_family", c_bool),
    ("actual_font_family", c_char_p),
    ("has_font_fallback", c_bool),
    ("is_font_fallback", c_bool),
    ("has_actual_font_weight", c_bool),
    ("actual_font_weight", c_int),
    ("has_actual_font_size", c_bool),
    ("actual_font_size", c_double),
    ("has_line_count", c_bool),
    ("line_count", c_int),
    ("has_baselines", c_bool),
    ("first_baseline", c_double),
    ("last_baseline", c_double),
    ("has_ink_bounds", c_bool),
    ("ink_bounds", native_rectangle_t),
    ("has_layout_bounds", c_bool),
    ("layout_bounds", native_rectangle_t),
    ("has_truncation", c_bool),
    ("is_truncated", c_bool),
]
native_view_diagnostics_t._fields_ = [
    ("valid", c_bool),
    ("mounted", c_bool),
    ("is_visible", c_bool),
    ("view_id", c_uint),
    ("requested_backend", c_int),
    ("actual_backend", c_int),
    ("backend_fell_back", c_bool),
    ("backend_name", c_char_p),
    ("has_window_scale_factor", c_bool),
    ("window_scale_factor", c_double),
    ("has_requested_frame", c_bool),
    ("requested_frame", native_rectangle_t),
    ("has_actual_frame", c_bool),
    ("actual_frame", native_rectangle_t),
    ("has_bounds_in_root", c_bool),
    ("bounds_in_root", native_rectangle_t),
    ("has_visible_bounds", c_bool),
    ("visible_bounds_in_root", native_rectangle_t),
    ("has_screen_bounds", c_bool),
    ("screen_bounds", native_rectangle_t),
    ("has_visible_screen_bounds", c_bool),
    ("visible_screen_bounds", native_rectangle_t),
    ("clipped_by_parent", c_bool),
    ("has_parent_clip_bounds", c_bool),
    ("parent_clip_bounds_in_root", native_rectangle_t),
    ("inside_scroll_viewport", c_bool),
    ("scroll_viewport_depth", c_int),
    ("clipped_by_scroll_viewport", c_bool),
    ("has_scroll_viewport_bounds", c_bool),
    ("scroll_viewport_bounds_in_root", native_rectangle_t),
    ("has_content_overflow", c_bool),
    ("clipped_by_self_overflow", c_bool),
    ("overflows_horizontally", c_bool),
    ("overflows_vertically", c_bool),
    ("text", native_view_text_diagnostics_t),
]
native_control_measure_options_t._fields_ = [
    ("kind", c_int),
    ("text", c_char_p),
    ("font_family", c_char_p),
    ("font_size", c_double),
    ("font_weight", c_int),
    ("italic", c_bool),
    ("checked", c_bool),
    ("selected_index", c_int),
]
native_control_measure_result_t._fields_ = [
    ("valid", c_bool),
    ("backend", c_int),
    ("natural_size", native_size_t),
    ("has_minimum_size", c_bool),
    ("minimum_size", native_size_t),
    ("has_content_insets", c_bool),
    ("content_insets", native_edge_insets_t),
    ("has_baseline", c_bool),
    ("baseline_from_top", c_double),
    ("scale_factor", c_double),
]
native_view_interaction_state_t._fields_ = [
    ("hovered", c_int),
    ("pressed", c_int),
    ("disabled", c_int),
    ("focused", c_int),
    ("window_focused", c_int),
    ("checked", c_int),
    ("selected", c_int),
]
native_view_event_interaction_state_changed_t._fields_ = [
    ("state", native_view_interaction_state_t),
]
native_view_event_text_field_changed_t._fields_ = [
    ("text", c_char_p),
]
native_view_event_resized_t._fields_ = [
    ("new_size", native_size_t),
]
native_view_event_pointer_t._fields_ = [
    ("kind", c_int),
    ("root_x", c_double),
    ("root_y", c_double),
    ("modifiers", c_int),
    ("click_count", c_int),
]
native_view_event_scroll_t._fields_ = [
    ("root_x", c_double),
    ("root_y", c_double),
    ("delta_x", c_double),
    ("delta_y", c_double),
    ("modifiers", c_int),
]
native_view_event_key_t._fields_ = [
    ("key_code", c_int),
    ("key_down", c_bool),
    ("modifiers", c_int),
    ("characters", c_char_p),
    ("request", c_uint64),
]
native_view_event_text_view_changed_t._fields_ = [
    ("text", c_char_p),
]
native_view_event_text_view_content_height_changed_t._fields_ = [
    ("content_height", c_double),
]
native_view_event_text_view_paste_requested_t._fields_ = [
    ("request", c_uint64),
]
native_view_event_frame_notification_t._fields_ = [
    ("update_id", c_uint64),
    ("presented_update_id", c_uint64),
    ("backend", c_int),
    ("requested_stage", c_int),
    ("reached_stage", c_int),
    ("status", c_int),
]
native_view_event_data_t._fields_ = [
    ("interaction_state_changed", native_view_event_interaction_state_changed_t),
    ("text_field_changed", native_view_event_text_field_changed_t),
    ("resized", native_view_event_resized_t),
    ("pointer", native_view_event_pointer_t),
    ("scroll", native_view_event_scroll_t),
    ("key", native_view_event_key_t),
    ("text_view_changed", native_view_event_text_view_changed_t),
    (
        "text_view_content_height_changed",
        native_view_event_text_view_content_height_changed_t,
    ),
    ("text_view_paste_requested", native_view_event_text_view_paste_requested_t),
    ("frame_notification", native_view_event_frame_notification_t),
]
native_view_event_t._fields_ = [
    ("type", c_int),
    ("view_id", c_uint),
    ("data", native_view_event_data_t),
]
native_path_command_t._fields_ = [
    ("op", c_int),
    ("x1", c_double),
    ("y1", c_double),
    ("x2", c_double),
    ("y2", c_double),
    ("x3", c_double),
    ("y3", c_double),
]
native_gradient_stop_t._fields_ = [
    ("color", native_color_t),
    ("location", c_double),
]
native_stroke_dash_t._fields_ = [
    ("length", c_double),
]
native_canvas_stroke_style_t._fields_ = [
    ("width", c_double),
    ("line_cap", c_int),
    ("line_join", c_int),
    ("miter_limit", c_double),
    ("dash_phase", c_double),
]
native_taskbar_flash_options_t._fields_ = [
    ("target", c_int),
    ("count", c_int),
    ("timeout_ms", c_int),
    ("stop_on_foreground", c_bool),
]
native_taskbar_event_thumbnail_button_clicked_t._fields_ = [
    ("button_id", c_uint),
]
native_taskbar_event_data_t._fields_ = [
    ("thumbnail_button_clicked", native_taskbar_event_thumbnail_button_clicked_t),
]
native_taskbar_event_t._fields_ = [
    ("type", c_int),
    ("data", native_taskbar_event_data_t),
]
native_popup_window_options_t._fields_ = [
    ("non_activating", c_bool),
    ("frameless", c_bool),
    ("visible_in_taskbar", c_bool),
    ("light_dismiss", c_bool),
    ("has_shadow", c_bool),
    ("level", c_int),
]
native_window_event_moved_t._fields_ = [
    ("new_position", native_point_t),
]
native_window_event_resized_t._fields_ = [
    ("new_size", native_size_t),
]
native_window_event_close_requested_t._fields_ = [
    ("request", c_uint64),
]
native_window_event_property_changed_t._fields_ = [
    ("property", c_int),
]
native_window_event_occlusion_changed_t._fields_ = [
    ("occlusion_state", c_int),
]
native_window_event_docked_t._fields_ = [
    ("side", c_int),
]
native_window_event_scale_factor_changed_t._fields_ = [
    ("scale_factor", c_double),
]
native_window_event_modifiers_changed_t._fields_ = [
    ("modifiers", c_uint),
]
native_window_event_safe_area_insets_changed_t._fields_ = [
    ("safe_area_insets", native_edge_insets_t),
    ("keyboard_insets", native_edge_insets_t),
]
native_window_event_data_t._fields_ = [
    ("moved", native_window_event_moved_t),
    ("resized", native_window_event_resized_t),
    ("close_requested", native_window_event_close_requested_t),
    ("property_changed", native_window_event_property_changed_t),
    ("occlusion_changed", native_window_event_occlusion_changed_t),
    ("docked", native_window_event_docked_t),
    ("scale_factor_changed", native_window_event_scale_factor_changed_t),
    ("modifiers_changed", native_window_event_modifiers_changed_t),
    ("safe_area_insets_changed", native_window_event_safe_area_insets_changed_t),
]
native_window_event_t._fields_ = [
    ("type", c_int),
    ("window_id", c_uint),
    ("data", native_window_event_data_t),
]
native_web_auth_result_t._fields_ = [
    ("status", c_int),
    ("callback_url", c_char_p),
    ("error_message", c_char_p),
]
native_window_drag_event_t._fields_ = [
    ("type", c_int),
    ("window_id", c_uint),
    ("cursor_position", native_point_t),
]
native_drag_source_event_ended_t._fields_ = [
    ("operation", c_int),
]
native_drag_source_event_data_t._fields_ = [
    ("ended", native_drag_source_event_ended_t),
]
native_drag_source_event_t._fields_ = [
    ("type", c_int),
    ("window_id", c_uint),
    ("position", native_point_t),
    ("data", native_drag_source_event_data_t),
]
native_drop_target_event_dropped_t._fields_ = [
    ("file_paths", native_string_list_t),
    ("text", c_char_p),
]
native_drop_target_event_failed_t._fields_ = [
    ("message", c_char_p),
]
native_drop_target_event_data_t._fields_ = [
    ("dropped", native_drop_target_event_dropped_t),
    ("failed", native_drop_target_event_failed_t),
]
native_drop_target_event_t._fields_ = [
    ("type", c_int),
    ("window_id", c_uint),
    ("position", native_point_t),
    ("data", native_drop_target_event_data_t),
]
native_popup_layout_result_t._fields_ = [
    ("bounds", native_rectangle_t),
    ("resolved_edge", c_int),
    ("arrow_offset", c_double),
    ("flipped", c_bool),
]
native_menu_event_opened_t._fields_ = [
    ("menu_id", c_uint),
]
native_menu_event_closed_t._fields_ = [
    ("menu_id", c_uint),
]
native_menu_event_item_clicked_t._fields_ = [
    ("item_id", c_uint),
]
native_menu_event_item_submenu_opened_t._fields_ = [
    ("item_id", c_uint),
]
native_menu_event_item_submenu_closed_t._fields_ = [
    ("item_id", c_uint),
]
native_menu_event_item_validating_t._fields_ = [
    ("item_id", c_uint),
]
native_menu_event_data_t._fields_ = [
    ("opened", native_menu_event_opened_t),
    ("closed", native_menu_event_closed_t),
    ("item_clicked", native_menu_event_item_clicked_t),
    ("item_submenu_opened", native_menu_event_item_submenu_opened_t),
    ("item_submenu_closed", native_menu_event_item_submenu_closed_t),
    ("item_validating", native_menu_event_item_validating_t),
]
native_menu_event_t._fields_ = [
    ("type", c_int),
    ("data", native_menu_event_data_t),
]
native_tray_icon_event_clicked_t._fields_ = [
    ("tray_icon_id", c_uint),
]
native_tray_icon_event_right_clicked_t._fields_ = [
    ("tray_icon_id", c_uint),
]
native_tray_icon_event_double_clicked_t._fields_ = [
    ("tray_icon_id", c_uint),
]
native_tray_icon_event_data_t._fields_ = [
    ("clicked", native_tray_icon_event_clicked_t),
    ("right_clicked", native_tray_icon_event_right_clicked_t),
    ("double_clicked", native_tray_icon_event_double_clicked_t),
]
native_tray_icon_event_t._fields_ = [
    ("type", c_int),
    ("data", native_tray_icon_event_data_t),
]
native_shortcut_options_t._fields_ = [
    ("accelerator", c_char_p),
    ("callback", native_void_callback_t),
    ("callback_user_data", c_void_p),
    ("callback_release_user_data", native_release_user_data_t),
    ("description", c_char_p),
    ("scope", c_int),
    ("enabled", c_bool),
]
native_shortcut_event_registration_failed_t._fields_ = [
    ("error_message", c_char_p),
]
native_shortcut_event_data_t._fields_ = [
    ("registration_failed", native_shortcut_event_registration_failed_t),
]
native_shortcut_event_t._fields_ = [
    ("type", c_int),
    ("shortcut_id", c_uint),
    ("accelerator", c_char_p),
    ("data", native_shortcut_event_data_t),
]
native_application_metadata_t._fields_ = [
    ("identifier", c_char_p),
    ("name", c_char_p),
    ("icon", c_uint64),
]
native_frontmost_application_t._fields_ = [
    ("process_id", c_ulong),
    ("identifier", c_char_p),
    ("name", c_char_p),
]
native_application_event_exiting_t._fields_ = [
    ("exit_code", c_int),
]
native_application_event_quit_requested_t._fields_ = [
    ("request", c_uint64),
]
native_application_event_system_brightness_changed_t._fields_ = [
    ("brightness", c_int),
]
native_application_event_second_instance_t._fields_ = [
    ("arguments", native_string_list_t),
    ("working_directory", c_char_p),
]
native_application_event_reopened_t._fields_ = [
    ("has_visible_windows", c_bool),
]
native_application_event_system_shutdown_t._fields_ = [
    ("shutdown_reason", c_int),
]
native_application_event_system_session_changed_t._fields_ = [
    ("session_change_reason", c_int),
    ("session_id", c_int),
]
native_application_event_running_application_launched_t._fields_ = [
    ("application", c_uint64),
]
native_application_event_running_application_terminated_t._fields_ = [
    ("application", c_uint64),
]
native_application_event_lifecycle_phase_changed_t._fields_ = [
    ("phase", c_int),
]
native_application_event_memory_warning_t._fields_ = [
    ("level", c_int),
]
native_application_event_locale_changed_t._fields_ = [
    ("locale", c_char_p),
]
native_application_event_data_t._fields_ = [
    ("exiting", native_application_event_exiting_t),
    ("quit_requested", native_application_event_quit_requested_t),
    ("system_brightness_changed", native_application_event_system_brightness_changed_t),
    ("second_instance", native_application_event_second_instance_t),
    ("reopened", native_application_event_reopened_t),
    ("system_shutdown", native_application_event_system_shutdown_t),
    ("system_session_changed", native_application_event_system_session_changed_t),
    (
        "running_application_launched",
        native_application_event_running_application_launched_t,
    ),
    (
        "running_application_terminated",
        native_application_event_running_application_terminated_t,
    ),
    ("lifecycle_phase_changed", native_application_event_lifecycle_phase_changed_t),
    ("memory_warning", native_application_event_memory_warning_t),
    ("locale_changed", native_application_event_locale_changed_t),
]
native_application_event_t._fields_ = [
    ("type", c_int),
    ("data", native_application_event_data_t),
]
native_biometric_type_list_t._fields_ = [
    ("values", POINTER(c_int)),
    ("count", c_long),
]
native_control_size_list_t._fields_ = [
    ("values", POINTER(c_int)),
    ("count", c_long),
]
native_network_transport_list_t._fields_ = [
    ("values", POINTER(c_int)),
    ("count", c_long),
]
native_permission_list_t._fields_ = [
    ("values", POINTER(c_int)),
    ("count", c_long),
]
native_permission_status_list_t._fields_ = [
    ("values", POINTER(c_int)),
    ("count", c_long),
]
native_barcode_list_t._fields_ = [
    ("barcodes", POINTER(c_uint64)),
    ("count", c_long),
]
native_ble_peripheral_list_t._fields_ = [
    ("ble_peripherals", POINTER(c_uint64)),
    ("count", c_long),
]
native_display_list_t._fields_ = [
    ("displays", POINTER(c_uint64)),
    ("count", c_long),
]
native_geo_place_list_t._fields_ = [
    ("geo_places", POINTER(c_uint64)),
    ("count", c_long),
]
native_media_asset_list_t._fields_ = [
    ("media_assets", POINTER(c_uint64)),
    ("count", c_long),
]
native_menu_item_list_t._fields_ = [
    ("menu_items", POINTER(c_uint64)),
    ("count", c_long),
]
native_picked_contact_list_t._fields_ = [
    ("picked_contacts", POINTER(c_uint64)),
    ("count", c_long),
]
native_running_application_list_t._fields_ = [
    ("running_applications", POINTER(c_uint64)),
    ("count", c_long),
]
native_shortcut_list_t._fields_ = [
    ("shortcuts", POINTER(c_uint64)),
    ("count", c_long),
]
native_speech_voice_list_t._fields_ = [
    ("speech_voices", POINTER(c_uint64)),
    ("count", c_long),
]
native_taskbar_thumbnail_button_list_t._fields_ = [
    ("taskbar_thumbnail_buttons", POINTER(c_uint64)),
    ("count", c_long),
]
native_tray_icon_list_t._fields_ = [
    ("tray_icons", POINTER(c_uint64)),
    ("count", c_long),
]
native_view_list_t._fields_ = [
    ("views", POINTER(c_uint64)),
    ("count", c_long),
]
native_window_list_t._fields_ = [
    ("windows", POINTER(c_uint64)),
    ("count", c_long),
]

# --- constants ---

NATIVE_COLOR_TRANSPARENT = constant("NATIVE_COLOR_TRANSPARENT", native_color_t)
NATIVE_COLOR_BLACK = constant("NATIVE_COLOR_BLACK", native_color_t)
NATIVE_COLOR_WHITE = constant("NATIVE_COLOR_WHITE", native_color_t)
NATIVE_COLOR_RED = constant("NATIVE_COLOR_RED", native_color_t)
NATIVE_COLOR_GREEN = constant("NATIVE_COLOR_GREEN", native_color_t)
NATIVE_COLOR_BLUE = constant("NATIVE_COLOR_BLUE", native_color_t)
NATIVE_COLOR_YELLOW = constant("NATIVE_COLOR_YELLOW", native_color_t)
NATIVE_COLOR_CYAN = constant("NATIVE_COLOR_CYAN", native_color_t)
NATIVE_COLOR_MAGENTA = constant("NATIVE_COLOR_MAGENTA", native_color_t)

# --- functions ---

# clipboard.h

native_clipboard_data_free = function("native_clipboard_data_free", None, [POINTER(native_clipboard_data_t)])
native_clipboard_is_supported = function("native_clipboard_is_supported", c_bool, [])
native_clipboard_is_change_monitoring_supported = function("native_clipboard_is_change_monitoring_supported", c_bool, [])
native_clipboard_read = function("native_clipboard_read", None, [native_callback_bool_clipboard_data_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_read_text = function("native_clipboard_read_text", None, [native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_read_html = function("native_clipboard_read_html", None, [native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_read_rtf = function("native_clipboard_read_rtf", None, [native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_read_image = function("native_clipboard_read_image", None, [native_callback_bool_image_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_read_file_paths = function("native_clipboard_read_file_paths", None, [native_callback_bool_std_vector_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_read_format_base64 = function("native_clipboard_read_format_base64", None, [c_char_p, native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_write = function("native_clipboard_write", c_bool, [native_clipboard_data_t])
native_clipboard_write_text = function("native_clipboard_write_text", c_bool, [c_char_p])
native_clipboard_write_async = function("native_clipboard_write_async", None, [native_clipboard_data_t, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_clipboard_write_text_async = function("native_clipboard_write_text_async", None, [c_char_p, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_clipboard_write_html = function("native_clipboard_write_html", c_bool, [c_char_p])
native_clipboard_write_rtf = function("native_clipboard_write_rtf", c_bool, [c_char_p])
native_clipboard_write_image = function("native_clipboard_write_image", c_bool, [c_uint64])
native_clipboard_write_file_paths = function("native_clipboard_write_file_paths", c_bool, [native_string_list_t])
native_clipboard_write_format_base64 = function("native_clipboard_write_format_base64", c_bool, [c_char_p, c_char_p])
native_clipboard_clear = function("native_clipboard_clear", c_bool, [])
native_clipboard_get_change_count = function("native_clipboard_get_change_count", c_longlong, [])
native_clipboard_is_concealed = function("native_clipboard_is_concealed", c_bool, [])
native_clipboard_has_text = function("native_clipboard_has_text", c_bool, [])
native_clipboard_has_html = function("native_clipboard_has_html", c_bool, [])
native_clipboard_has_rtf = function("native_clipboard_has_rtf", c_bool, [])
native_clipboard_has_image = function("native_clipboard_has_image", c_bool, [])
native_clipboard_has_file_paths = function("native_clipboard_has_file_paths", c_bool, [])
native_clipboard_has_image_file = function("native_clipboard_has_image_file", c_bool, [])
native_clipboard_has_format = function("native_clipboard_has_format", c_bool, [c_char_p])
native_clipboard_is_monitoring = function("native_clipboard_is_monitoring", c_bool, [])
native_clipboard_add_listener = function("native_clipboard_add_listener", c_uint64, [native_clipboard_event_callback_t, c_void_p, native_release_user_data_t])
native_clipboard_remove_listener = function("native_clipboard_remove_listener", c_bool, [c_uint64])
native_clipboard_scope_free = function("native_clipboard_scope_free", None, [c_uint64])
native_clipboard_scope_is_supported = function("native_clipboard_scope_is_supported", c_bool, [])
native_clipboard_scope_create_unique = function("native_clipboard_scope_create_unique", c_uint64, [])
native_clipboard_scope_from_name = function("native_clipboard_scope_from_name", c_uint64, [c_char_p])
native_clipboard_scope_get_name = function("native_clipboard_scope_get_name", c_void_p, [c_uint64])
native_clipboard_scope_is_unique = function("native_clipboard_scope_is_unique", c_bool, [c_uint64])
native_clipboard_scope_is_released = function("native_clipboard_scope_is_released", c_bool, [c_uint64])
native_clipboard_scope_release = function("native_clipboard_scope_release", None, [c_uint64])
native_clipboard_scope_read = function("native_clipboard_scope_read", None, [c_uint64, native_callback_bool_clipboard_data_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_read_text = function("native_clipboard_scope_read_text", None, [c_uint64, native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_read_html = function("native_clipboard_scope_read_html", None, [c_uint64, native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_read_rtf = function("native_clipboard_scope_read_rtf", None, [c_uint64, native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_read_image = function("native_clipboard_scope_read_image", None, [c_uint64, native_callback_bool_image_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_read_file_paths = function("native_clipboard_scope_read_file_paths", None, [c_uint64, native_callback_bool_std_vector_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_read_format_base64 = function("native_clipboard_scope_read_format_base64", None, [c_uint64, c_char_p, native_callback_bool_std_optional_std_string_payload_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_write = function("native_clipboard_scope_write", c_bool, [c_uint64, native_clipboard_data_t])
native_clipboard_scope_write_text = function("native_clipboard_scope_write_text", c_bool, [c_uint64, c_char_p])
native_clipboard_scope_write_html = function("native_clipboard_scope_write_html", c_bool, [c_uint64, c_char_p])
native_clipboard_scope_write_rtf = function("native_clipboard_scope_write_rtf", c_bool, [c_uint64, c_char_p])
native_clipboard_scope_write_image = function("native_clipboard_scope_write_image", c_bool, [c_uint64, c_uint64])
native_clipboard_scope_write_file_paths = function("native_clipboard_scope_write_file_paths", c_bool, [c_uint64, native_string_list_t])
native_clipboard_scope_write_format_base64 = function("native_clipboard_scope_write_format_base64", c_bool, [c_uint64, c_char_p, c_char_p])
native_clipboard_scope_clear = function("native_clipboard_scope_clear", c_bool, [c_uint64])
native_clipboard_scope_get_change_count = function("native_clipboard_scope_get_change_count", c_longlong, [c_uint64])
native_clipboard_scope_is_concealed = function("native_clipboard_scope_is_concealed", c_bool, [c_uint64])
native_clipboard_scope_has_text = function("native_clipboard_scope_has_text", c_bool, [c_uint64])
native_clipboard_scope_has_html = function("native_clipboard_scope_has_html", c_bool, [c_uint64])
native_clipboard_scope_has_rtf = function("native_clipboard_scope_has_rtf", c_bool, [c_uint64])
native_clipboard_scope_has_image = function("native_clipboard_scope_has_image", c_bool, [c_uint64])
native_clipboard_scope_has_file_paths = function("native_clipboard_scope_has_file_paths", c_bool, [c_uint64])
native_clipboard_scope_has_image_file = function("native_clipboard_scope_has_image_file", c_bool, [c_uint64])
native_clipboard_scope_has_format = function("native_clipboard_scope_has_format", c_bool, [c_uint64, c_char_p])
native_clipboard_scope_is_monitoring = function("native_clipboard_scope_is_monitoring", c_bool, [c_uint64])
native_clipboard_scope_add_listener = function("native_clipboard_scope_add_listener", c_uint64, [c_uint64, native_clipboard_event_callback_t, c_void_p, native_release_user_data_t])
native_clipboard_scope_remove_listener = function("native_clipboard_scope_remove_listener", c_bool, [c_uint64, c_uint64])

# foundation/geometry.h

native_edge_insets_all = function("native_edge_insets_all", native_edge_insets_t, [c_double])
native_edge_insets_symmetric = function("native_edge_insets_symmetric", native_edge_insets_t, [c_double, c_double])

# foundation/color.h

native_color_from_rgba = function("native_color_from_rgba", native_color_t, [c_ubyte, c_ubyte, c_ubyte, c_ubyte])
native_color_from_hex = function("native_color_from_hex", native_color_t, [c_char_p])
native_color_to_rgba = function("native_color_to_rgba", c_uint, [native_color_t])
native_color_to_argb = function("native_color_to_argb", c_uint, [native_color_t])

# foundation/keyboard.h

native_keyboard_accelerator_free = function("native_keyboard_accelerator_free", None, [POINTER(native_keyboard_accelerator_t)])
native_keyboard_accelerator_to_string = function("native_keyboard_accelerator_to_string", c_void_p, [native_keyboard_accelerator_t])
native_keyboard_accelerator_is_empty = function("native_keyboard_accelerator_is_empty", c_bool, [native_keyboard_accelerator_t])

# foundation/event_request.h

native_event_decision_free = function("native_event_decision_free", None, [c_uint64])
native_event_decision_accept = function("native_event_decision_accept", c_bool, [c_uint64])
native_event_decision_cancel = function("native_event_decision_cancel", c_bool, [c_uint64])
native_event_decision_is_pending = function("native_event_decision_is_pending", c_bool, [c_uint64])
native_event_request_free = function("native_event_request_free", None, [c_uint64])
native_event_request_is_cancelable = function("native_event_request_is_cancelable", c_bool, [c_uint64])
native_event_request_is_cancelled = function("native_event_request_is_cancelled", c_bool, [c_uint64])
native_event_request_is_pending = function("native_event_request_is_pending", c_bool, [c_uint64])
native_event_request_cancel = function("native_event_request_cancel", c_bool, [c_uint64])
native_event_request_defer = function("native_event_request_defer", c_uint64, [c_uint64])

# accessibility_manager.h

native_accessibility_manager_enable = function("native_accessibility_manager_enable", None, [])
native_accessibility_manager_is_enabled = function("native_accessibility_manager_is_enabled", c_bool, [])
native_accessibility_manager_open_permission_settings = function("native_accessibility_manager_open_permission_settings", c_bool, [])
native_accessibility_manager_is_display_preferences_supported = function("native_accessibility_manager_is_display_preferences_supported", c_bool, [])
native_accessibility_manager_get_display_preferences = function("native_accessibility_manager_get_display_preferences", native_accessibility_display_preferences_t, [])
native_accessibility_manager_is_announcement_supported = function("native_accessibility_manager_is_announcement_supported", c_bool, [])
native_accessibility_manager_announce = function("native_accessibility_manager_announce", c_bool, [c_char_p, c_int])
native_accessibility_manager_add_listener = function("native_accessibility_manager_add_listener", c_uint64, [native_accessibility_event_callback_t, c_void_p, native_release_user_data_t])
native_accessibility_manager_remove_listener = function("native_accessibility_manager_remove_listener", c_bool, [c_uint64])

# display.h

native_display_list_free = function("native_display_list_free", None, [POINTER(native_display_list_t)])
native_display_list_release = function("native_display_list_release", None, [POINTER(native_display_list_t)])
native_display_free = function("native_display_free", None, [c_uint64])
native_display_get_native_object = function("native_display_get_native_object", c_void_p, [c_uint64])
native_display_create = function("native_display_create", c_uint64, [c_void_p])
native_display_get_id = function("native_display_get_id", c_uint, [c_uint64])
native_display_get_name = function("native_display_get_name", c_void_p, [c_uint64])
native_display_get_position = function("native_display_get_position", native_point_t, [c_uint64])
native_display_get_size = function("native_display_get_size", native_size_t, [c_uint64])
native_display_get_work_area = function("native_display_get_work_area", native_rectangle_t, [c_uint64])
native_display_get_scale_factor = function("native_display_get_scale_factor", c_double, [c_uint64])
native_display_is_primary = function("native_display_is_primary", c_bool, [c_uint64])
native_display_get_orientation = function("native_display_get_orientation", c_int, [c_uint64])
native_display_get_refresh_rate = function("native_display_get_refresh_rate", c_int, [c_uint64])
native_display_get_bit_depth = function("native_display_get_bit_depth", c_int, [c_uint64])

# display_manager.h

native_display_manager_get_all = function("native_display_manager_get_all", native_display_list_t, [])
native_display_manager_get_primary = function("native_display_manager_get_primary", c_uint64, [])
native_display_manager_get_cursor_position = function("native_display_manager_get_cursor_position", native_point_t, [])
native_display_manager_get_display_containing = function("native_display_manager_get_display_containing", c_uint64, [native_point_t])
native_display_manager_get_display_at_cursor = function("native_display_manager_get_display_at_cursor", c_uint64, [])
native_display_manager_add_listener = function("native_display_manager_add_listener", c_uint64, [native_display_event_callback_t, c_void_p, native_release_user_data_t])
native_display_manager_remove_listener = function("native_display_manager_remove_listener", c_bool, [c_uint64])

# url_opener.h

native_url_open_result_free = function("native_url_open_result_free", None, [POINTER(native_url_open_result_t)])
native_url_opener_is_supported = function("native_url_opener_is_supported", c_bool, [])
native_url_opener_can_open = function("native_url_opener_can_open", c_bool, [c_char_p])
native_url_opener_open = function("native_url_opener_open", native_url_open_result_t, [c_char_p])
native_url_opener_open_async = function("native_url_opener_open_async", None, [c_char_p, native_callback_url_open_result_payload_t, c_void_p, native_release_user_data_t])

# in_app_review.h

native_in_app_review_is_supported = function("native_in_app_review_is_supported", c_bool, [])
native_in_app_review_request_review = function("native_in_app_review_request_review", None, [native_bool_callback_t, c_void_p, native_release_user_data_t])
native_in_app_review_open_store_listing = function("native_in_app_review_open_store_listing", None, [c_char_p, native_bool_callback_t, c_void_p, native_release_user_data_t])

# file_manager.h

native_file_read_text_result_free = function("native_file_read_text_result_free", None, [POINTER(native_file_read_text_result_t)])
native_file_import_result_free = function("native_file_import_result_free", None, [POINTER(native_file_import_result_t)])
native_file_manager_is_supported = function("native_file_manager_is_supported", c_bool, [])
native_file_manager_get_path_kind = function("native_file_manager_get_path_kind", c_int, [c_char_p])
native_file_manager_is_disk_space_supported = function("native_file_manager_is_disk_space_supported", c_bool, [])
native_file_manager_get_disk_mount_points = function("native_file_manager_get_disk_mount_points", native_string_list_t, [])
native_file_manager_get_disk_space_for_path = function("native_file_manager_get_disk_space_for_path", native_disk_space_t, [c_char_p])
native_file_manager_is_directory_watching_supported = function("native_file_manager_is_directory_watching_supported", c_bool, [])
native_file_manager_reveal = function("native_file_manager_reveal", c_bool, [c_char_p])
native_file_manager_open_path = function("native_file_manager_open_path", c_bool, [c_char_p])
native_file_manager_move_to_trash = function("native_file_manager_move_to_trash", c_bool, [c_char_p])
native_file_manager_open_path_with_application = function("native_file_manager_open_path_with_application", c_bool, [c_char_p, c_char_p])
native_file_manager_watch_directory = function("native_file_manager_watch_directory", c_uint, [c_char_p])
native_file_manager_unwatch_directory = function("native_file_manager_unwatch_directory", c_bool, [c_uint])
native_file_manager_is_watching_directory = function("native_file_manager_is_watching_directory", c_bool, [c_uint])
native_file_manager_read_utf8_text_file = function("native_file_manager_read_utf8_text_file", native_file_read_text_result_t, [c_char_p, c_ulong])
native_file_manager_write_private_utf8_text_file_atomically = function("native_file_manager_write_private_utf8_text_file_atomically", c_bool, [c_char_p, c_char_p])
native_file_manager_get_user_config_directory = function("native_file_manager_get_user_config_directory", c_void_p, [])
native_file_manager_get_user_state_directory = function("native_file_manager_get_user_state_directory", c_void_p, [])
native_file_manager_get_documents_directory = function("native_file_manager_get_documents_directory", c_void_p, [])
native_file_manager_get_cache_directory = function("native_file_manager_get_cache_directory", c_void_p, [])
native_file_manager_get_temp_directory = function("native_file_manager_get_temp_directory", c_void_p, [])
native_file_manager_import_uri_to_cache_async = function("native_file_manager_import_uri_to_cache_async", None, [c_char_p, native_callback_file_import_result_payload_t, c_void_p, native_release_user_data_t])
native_file_manager_export_file_to_uri_async = function("native_file_manager_export_file_to_uri_async", None, [c_char_p, c_char_p, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_file_manager_add_listener = function("native_file_manager_add_listener", c_uint64, [native_file_watch_event_callback_t, c_void_p, native_release_user_data_t])
native_file_manager_remove_listener = function("native_file_manager_remove_listener", c_bool, [c_uint64])

# file_lock.h

native_file_lock_free = function("native_file_lock_free", None, [c_uint64])
native_file_lock_create = function("native_file_lock_create", c_uint64, [c_char_p])
native_file_lock_is_supported = function("native_file_lock_is_supported", c_bool, [])
native_file_lock_get_id = function("native_file_lock_get_id", c_uint, [c_uint64])
native_file_lock_get_path = function("native_file_lock_get_path", c_void_p, [c_uint64])
native_file_lock_lock = function("native_file_lock_lock", c_bool, [c_uint64])
native_file_lock_try_lock = function("native_file_lock_try_lock", c_bool, [c_uint64])
native_file_lock_unlock = function("native_file_lock_unlock", c_bool, [c_uint64])
native_file_lock_is_locked = function("native_file_lock_is_locked", c_bool, [c_uint64])

# timer.h

native_timer_free = function("native_timer_free", None, [c_uint64])
native_timer_create = function("native_timer_create", c_uint64, [])
native_timer_is_supported = function("native_timer_is_supported", c_bool, [])
native_timer_get_id = function("native_timer_get_id", c_uint, [c_uint64])
native_timer_set_interval = function("native_timer_set_interval", None, [c_uint64, c_double])
native_timer_get_interval = function("native_timer_get_interval", c_double, [c_uint64])
native_timer_set_repeating = function("native_timer_set_repeating", c_bool, [c_uint64, c_bool])
native_timer_is_repeating = function("native_timer_is_repeating", c_bool, [c_uint64])
native_timer_start = function("native_timer_start", c_bool, [c_uint64])
native_timer_stop = function("native_timer_stop", c_bool, [c_uint64])
native_timer_is_active = function("native_timer_is_active", c_bool, [c_uint64])
native_timer_add_listener = function("native_timer_add_listener", c_uint64, [c_uint64, native_timer_event_callback_t, c_void_p, native_release_user_data_t])
native_timer_remove_listener = function("native_timer_remove_listener", c_bool, [c_uint64, c_uint64])
native_frame_clock_free = function("native_frame_clock_free", None, [c_uint64])
native_frame_clock_create = function("native_frame_clock_create", c_uint64, [])
native_frame_clock_is_supported = function("native_frame_clock_is_supported", c_bool, [])
native_frame_clock_get_id = function("native_frame_clock_get_id", c_uint, [c_uint64])
native_frame_clock_set_frame_rate = function("native_frame_clock_set_frame_rate", c_bool, [c_uint64, c_double])
native_frame_clock_get_frame_rate = function("native_frame_clock_get_frame_rate", c_double, [c_uint64])
native_frame_clock_get_interval = function("native_frame_clock_get_interval", c_double, [c_uint64])
native_frame_clock_start = function("native_frame_clock_start", c_bool, [c_uint64])
native_frame_clock_stop = function("native_frame_clock_stop", c_bool, [c_uint64])
native_frame_clock_is_active = function("native_frame_clock_is_active", c_bool, [c_uint64])
native_frame_clock_add_listener = function("native_frame_clock_add_listener", c_uint64, [c_uint64, native_frame_clock_event_callback_t, c_void_p, native_release_user_data_t])
native_frame_clock_remove_listener = function("native_frame_clock_remove_listener", c_bool, [c_uint64, c_uint64])

# http_client.h

native_http_response_free = function("native_http_response_free", None, [POINTER(native_http_response_t)])
native_http_client_free = function("native_http_client_free", None, [c_uint64])
native_http_client_create = function("native_http_client_create", c_uint64, [])
native_http_client_is_supported = function("native_http_client_is_supported", c_bool, [])
native_http_client_get_id = function("native_http_client_get_id", c_uint, [c_uint64])
native_http_client_start = function("native_http_client_start", c_bool, [c_uint64, c_char_p, native_http_request_options_t])
native_http_client_cancel = function("native_http_client_cancel", None, [c_uint64])
native_http_client_is_active = function("native_http_client_is_active", c_bool, [c_uint64])
native_http_client_get_url = function("native_http_client_get_url", c_void_p, [c_uint64])
native_http_client_add_listener = function("native_http_client_add_listener", c_uint64, [c_uint64, native_http_client_event_callback_t, c_void_p, native_release_user_data_t])
native_http_client_remove_listener = function("native_http_client_remove_listener", c_bool, [c_uint64, c_uint64])

# protocol_handler.h

native_protocol_handler_is_supported = function("native_protocol_handler_is_supported", c_bool, [])
native_protocol_handler_register = function("native_protocol_handler_register", c_bool, [c_char_p])
native_protocol_handler_get_initial_url = function("native_protocol_handler_get_initial_url", c_void_p, [])
native_protocol_handler_add_listener = function("native_protocol_handler_add_listener", c_uint64, [native_protocol_handler_event_callback_t, c_void_p, native_release_user_data_t])
native_protocol_handler_remove_listener = function("native_protocol_handler_remove_listener", c_bool, [c_uint64])

# app_info.h

native_app_info_get_name = function("native_app_info_get_name", c_void_p, [])
native_app_info_get_identifier = function("native_app_info_get_identifier", c_void_p, [])
native_app_info_get_version = function("native_app_info_get_version", c_void_p, [])
native_app_info_get_build_number = function("native_app_info_get_build_number", c_void_p, [])

# device_info.h

native_device_info_get_name = function("native_device_info_get_name", c_void_p, [])
native_device_info_get_model = function("native_device_info_get_model", c_void_p, [])
native_device_info_get_manufacturer = function("native_device_info_get_manufacturer", c_void_p, [])
native_device_info_get_os_name = function("native_device_info_get_os_name", c_void_p, [])
native_device_info_get_os_version = function("native_device_info_get_os_version", c_void_p, [])
native_device_info_get_os_api_level = function("native_device_info_get_os_api_level", c_int, [])
native_device_info_get_form_factor = function("native_device_info_get_form_factor", c_int, [])
native_device_info_get_desktop_environment = function("native_device_info_get_desktop_environment", c_int, [])
native_device_info_resolve_desktop_environment = function("native_device_info_resolve_desktop_environment", c_int, [native_string_list_t, c_char_p])
native_device_info_is_touch_input_detection_supported = function("native_device_info_is_touch_input_detection_supported", c_bool, [])
native_device_info_has_touch_input = function("native_device_info_has_touch_input", c_bool, [])
native_device_info_get_kernel_version = function("native_device_info_get_kernel_version", c_void_p, [])
native_device_info_get_architecture = function("native_device_info_get_architecture", c_void_p, [])

# network_monitor.h

native_network_transport_list_free = function("native_network_transport_list_free", None, [POINTER(native_network_transport_list_t)])
native_network_monitor_is_supported = function("native_network_monitor_is_supported", c_bool, [])
native_network_monitor_get_state = function("native_network_monitor_get_state", native_network_state_t, [])
native_network_monitor_get_active_transports = function("native_network_monitor_get_active_transports", native_network_transport_list_t, [])
native_network_monitor_is_online = function("native_network_monitor_is_online", c_bool, [])
native_network_monitor_is_metered = function("native_network_monitor_is_metered", c_bool, [])
native_network_monitor_is_constrained = function("native_network_monitor_is_constrained", c_bool, [])
native_network_monitor_add_listener = function("native_network_monitor_add_listener", c_uint64, [native_network_event_callback_t, c_void_p, native_release_user_data_t])
native_network_monitor_remove_listener = function("native_network_monitor_remove_listener", c_bool, [c_uint64])

# power_monitor.h

native_power_monitor_is_supported = function("native_power_monitor_is_supported", c_bool, [])
native_power_monitor_get_battery_level = function("native_power_monitor_get_battery_level", c_int, [])
native_power_monitor_get_battery_state = function("native_power_monitor_get_battery_state", c_int, [])
native_power_monitor_is_power_save_mode = function("native_power_monitor_is_power_save_mode", c_bool, [])
native_power_monitor_get_thermal_state = function("native_power_monitor_get_thermal_state", c_int, [])
native_power_monitor_add_listener = function("native_power_monitor_add_listener", c_uint64, [native_power_event_callback_t, c_void_p, native_release_user_data_t])
native_power_monitor_remove_listener = function("native_power_monitor_remove_listener", c_bool, [c_uint64])

# system_typography.h

native_system_font_info_free = function("native_system_font_info_free", None, [POINTER(native_system_font_info_t)])
native_system_typography_snapshot_free = function("native_system_typography_snapshot_free", None, [POINTER(native_system_typography_snapshot_t)])
native_control_size_list_free = function("native_control_size_list_free", None, [POINTER(native_control_size_list_t)])
native_system_typography_is_supported = function("native_system_typography_is_supported", c_bool, [])
native_system_typography_get_snapshot = function("native_system_typography_get_snapshot", native_system_typography_snapshot_t, [])
native_system_typography_get_body_font = function("native_system_typography_get_body_font", native_system_font_info_t, [])
native_system_typography_get_control_sizing = function("native_system_typography_get_control_sizing", native_control_sizing_metrics_t, [c_int])
native_system_typography_get_supported_control_sizes = function("native_system_typography_get_supported_control_sizes", native_control_size_list_t, [])
native_system_typography_refresh = function("native_system_typography_refresh", c_bool, [])
native_system_typography_add_listener = function("native_system_typography_add_listener", c_uint64, [native_system_typography_event_callback_t, c_void_p, native_release_user_data_t])
native_system_typography_remove_listener = function("native_system_typography_remove_listener", c_bool, [c_uint64])

# system_colors.h

native_system_color_entry_free = function("native_system_color_entry_free", None, [POINTER(native_system_color_entry_t)])
native_system_colors_snapshot_free = function("native_system_colors_snapshot_free", None, [POINTER(native_system_colors_snapshot_t)])
native_system_colors_snapshot_get_color = function("native_system_colors_snapshot_get_color", native_system_color_entry_t, [native_system_colors_snapshot_t, c_int])
native_system_colors_is_supported = function("native_system_colors_is_supported", c_bool, [])
native_system_colors_is_backend_supported = function("native_system_colors_is_backend_supported", c_bool, [c_int])
native_system_colors_is_per_window_appearance_supported = function("native_system_colors_is_per_window_appearance_supported", c_bool, [c_int])
native_system_colors_get_system_snapshot = function("native_system_colors_get_system_snapshot", native_system_colors_snapshot_t, [c_int])
native_system_colors_get_window_snapshot = function("native_system_colors_get_window_snapshot", native_system_colors_snapshot_t, [c_uint64, c_int])
native_system_colors_get_system_color = function("native_system_colors_get_system_color", native_system_color_entry_t, [c_int, c_int])
native_system_colors_get_window_color = function("native_system_colors_get_window_color", native_system_color_entry_t, [c_uint64, c_int, c_int])
native_system_colors_observe_window = function("native_system_colors_observe_window", c_bool, [c_uint64, c_int])
native_system_colors_unobserve_window = function("native_system_colors_unobserve_window", c_bool, [c_uint])
native_system_colors_is_observing_window = function("native_system_colors_is_observing_window", c_bool, [c_uint])
native_system_colors_refresh = function("native_system_colors_refresh", c_bool, [])
native_system_colors_refresh_window = function("native_system_colors_refresh_window", c_bool, [c_uint64, c_int])
native_system_colors_add_listener = function("native_system_colors_add_listener", c_uint64, [native_system_colors_event_callback_t, c_void_p, native_release_user_data_t])
native_system_colors_remove_listener = function("native_system_colors_remove_listener", c_bool, [c_uint64])

# font_manager.h

native_font_family_info_free = function("native_font_family_info_free", None, [POINTER(native_font_family_info_t)])
native_font_match_options_free = function("native_font_match_options_free", None, [POINTER(native_font_match_options_t)])
native_font_match_result_free = function("native_font_match_result_free", None, [POINTER(native_font_match_result_t)])
native_font_face_info_free = function("native_font_face_info_free", None, [POINTER(native_font_face_info_t)])
native_font_family_capabilities_free = function("native_font_family_capabilities_free", None, [POINTER(native_font_family_capabilities_t)])
native_font_manager_is_supported = function("native_font_manager_is_supported", c_bool, [])
native_font_manager_is_font_matching_supported = function("native_font_manager_is_font_matching_supported", c_bool, [])
native_font_manager_get_families = function("native_font_manager_get_families", native_string_list_t, [])
native_font_manager_get_family_display_names = function("native_font_manager_get_family_display_names", native_string_map_t, [])
native_font_manager_get_family_info = function("native_font_manager_get_family_info", native_font_family_info_t, [c_char_p])
native_font_manager_has_family = function("native_font_manager_has_family", c_bool, [c_char_p])
native_font_manager_resolve_font = function("native_font_manager_resolve_font", native_font_match_result_t, [native_font_match_options_t])
native_font_manager_get_family_capabilities = function("native_font_manager_get_family_capabilities", native_font_family_capabilities_t, [c_char_p])
native_font_manager_get_family_face_at = function("native_font_manager_get_family_face_at", native_font_face_info_t, [c_char_p, c_ulong])
native_font_manager_refresh = function("native_font_manager_refresh", c_bool, [])
native_font_manager_add_listener = function("native_font_manager_add_listener", c_uint64, [native_font_manager_event_callback_t, c_void_p, native_release_user_data_t])
native_font_manager_remove_listener = function("native_font_manager_remove_listener", c_bool, [c_uint64])

# preferences.h

native_preferences_free = function("native_preferences_free", None, [c_uint64])
native_preferences_create = function("native_preferences_create", c_uint64, [])
native_preferences_create_with_scope = function("native_preferences_create_with_scope", c_uint64, [c_char_p])
native_preferences_is_supported = function("native_preferences_is_supported", c_bool, [])
native_preferences_set = function("native_preferences_set", c_bool, [c_uint64, c_char_p, c_char_p])
native_preferences_get = function("native_preferences_get", c_void_p, [c_uint64, c_char_p, c_char_p])
native_preferences_get_optional = function("native_preferences_get_optional", c_void_p, [c_uint64, c_char_p])
native_preferences_remove = function("native_preferences_remove", c_bool, [c_uint64, c_char_p])
native_preferences_clear = function("native_preferences_clear", c_bool, [c_uint64])
native_preferences_contains = function("native_preferences_contains", c_bool, [c_uint64, c_char_p])
native_preferences_get_keys = function("native_preferences_get_keys", native_string_list_t, [c_uint64])
native_preferences_get_size = function("native_preferences_get_size", c_ulong, [c_uint64])
native_preferences_get_all = function("native_preferences_get_all", native_string_map_t, [c_uint64])
native_preferences_get_scope = function("native_preferences_get_scope", c_void_p, [c_uint64])

# secure_storage.h

native_secure_read_result_free = function("native_secure_read_result_free", None, [POINTER(native_secure_read_result_t)])
native_secure_storage_free = function("native_secure_storage_free", None, [c_uint64])
native_secure_storage_create = function("native_secure_storage_create", c_uint64, [])
native_secure_storage_create_with_scope = function("native_secure_storage_create_with_scope", c_uint64, [c_char_p])
native_secure_storage_is_supported = function("native_secure_storage_is_supported", c_bool, [])
native_secure_storage_is_available = function("native_secure_storage_is_available", c_bool, [])
native_secure_storage_set_accessibility = function("native_secure_storage_set_accessibility", None, [c_uint64, c_int])
native_secure_storage_get_accessibility = function("native_secure_storage_get_accessibility", c_int, [c_uint64])
native_secure_storage_set_interaction_allowed = function("native_secure_storage_set_interaction_allowed", None, [c_uint64, c_bool])
native_secure_storage_is_interaction_allowed = function("native_secure_storage_is_interaction_allowed", c_bool, [c_uint64])
native_secure_storage_set = function("native_secure_storage_set", c_bool, [c_uint64, c_char_p, c_char_p])
native_secure_storage_get = function("native_secure_storage_get", c_void_p, [c_uint64, c_char_p, c_char_p])
native_secure_storage_remove = function("native_secure_storage_remove", c_bool, [c_uint64, c_char_p])
native_secure_storage_clear = function("native_secure_storage_clear", c_bool, [c_uint64])
native_secure_storage_contains = function("native_secure_storage_contains", c_bool, [c_uint64, c_char_p])
native_secure_storage_get_keys = function("native_secure_storage_get_keys", native_string_list_t, [c_uint64])
native_secure_storage_get_size = function("native_secure_storage_get_size", c_ulong, [c_uint64])
native_secure_storage_get_all = function("native_secure_storage_get_all", native_string_map_t, [c_uint64])
native_secure_storage_read = function("native_secure_storage_read", native_secure_read_result_t, [c_uint64, c_char_p])
native_secure_storage_write_base64 = function("native_secure_storage_write_base64", c_bool, [c_uint64, c_char_p, c_char_p])
native_secure_storage_read_base64 = function("native_secure_storage_read_base64", native_secure_read_result_t, [c_uint64, c_char_p])
native_secure_storage_get_keys_with_prefix = function("native_secure_storage_get_keys_with_prefix", native_string_list_t, [c_uint64, c_char_p])
native_secure_storage_get_scope = function("native_secure_storage_get_scope", c_void_p, [c_uint64])

# biometric_auth.h

native_biometric_auth_options_free = function("native_biometric_auth_options_free", None, [POINTER(native_biometric_auth_options_t)])
native_biometric_auth_result_free = function("native_biometric_auth_result_free", None, [POINTER(native_biometric_auth_result_t)])
native_biometric_type_list_free = function("native_biometric_type_list_free", None, [POINTER(native_biometric_type_list_t)])
native_biometric_auth_is_supported = function("native_biometric_auth_is_supported", c_bool, [])
native_biometric_auth_get_availability = function("native_biometric_auth_get_availability", c_int, [])
native_biometric_auth_is_device_credential_available = function("native_biometric_auth_is_device_credential_available", c_bool, [])
native_biometric_auth_get_available_types = function("native_biometric_auth_get_available_types", native_biometric_type_list_t, [])
native_biometric_auth_authenticate = function("native_biometric_auth_authenticate", c_uint64, [c_char_p, native_biometric_auth_options_t, native_callback_biometric_auth_result_payload_t, c_void_p, native_release_user_data_t])
native_biometric_auth_cancel_authentication = function("native_biometric_auth_cancel_authentication", c_bool, [c_uint64])
native_biometric_auth_is_authentication_pending = function("native_biometric_auth_is_authentication_pending", c_bool, [c_uint64])

# barcode_scanner.h

native_barcode_list_free = function("native_barcode_list_free", None, [POINTER(native_barcode_list_t)])
native_barcode_list_release = function("native_barcode_list_release", None, [POINTER(native_barcode_list_t)])
native_barcode_free = function("native_barcode_free", None, [c_uint64])
native_barcode_get_format = function("native_barcode_get_format", c_int, [c_uint64])
native_barcode_get_text = function("native_barcode_get_text", c_void_p, [c_uint64])
native_barcode_get_raw_bytes_base64 = function("native_barcode_get_raw_bytes_base64", c_void_p, [c_uint64])
native_barcode_get_bounds = function("native_barcode_get_bounds", native_rectangle_t, [c_uint64])
native_barcode_scan_session_free = function("native_barcode_scan_session_free", None, [c_uint64])
native_barcode_scan_session_get_status = function("native_barcode_scan_session_get_status", c_int, [c_uint64])
native_barcode_scan_session_get_error_message = function("native_barcode_scan_session_get_error_message", c_void_p, [c_uint64])
native_barcode_scan_session_get_barcodes = function("native_barcode_scan_session_get_barcodes", native_barcode_list_t, [c_uint64])
native_barcode_scanner_is_system_scanner_supported = function("native_barcode_scanner_is_system_scanner_supported", c_bool, [])
native_barcode_scanner_is_image_detection_supported = function("native_barcode_scanner_is_image_detection_supported", c_bool, [])
native_barcode_scanner_scan_with_system_ui = function("native_barcode_scanner_scan_with_system_ui", None, [native_barcode_scan_options_t, native_callback_barcode_scan_session_payload_t, c_void_p, native_release_user_data_t])
native_barcode_scanner_detect_in_image = function("native_barcode_scanner_detect_in_image", None, [c_uint64, c_uint, native_callback_barcode_scan_session_payload_t, c_void_p, native_release_user_data_t])
native_barcode_scanner_generate_barcode = function("native_barcode_scanner_generate_barcode", c_uint64, [c_char_p, c_int, native_size_t])

# location_manager.h

native_location_query_result_free = function("native_location_query_result_free", None, [POINTER(native_location_query_result_t)])
native_geo_place_list_free = function("native_geo_place_list_free", None, [POINTER(native_geo_place_list_t)])
native_geo_place_list_release = function("native_geo_place_list_release", None, [POINTER(native_geo_place_list_t)])
native_geo_place_free = function("native_geo_place_free", None, [c_uint64])
native_geo_place_get_name = function("native_geo_place_get_name", c_void_p, [c_uint64])
native_geo_place_get_formatted_address = function("native_geo_place_get_formatted_address", c_void_p, [c_uint64])
native_geo_place_get_country = function("native_geo_place_get_country", c_void_p, [c_uint64])
native_geo_place_get_country_code = function("native_geo_place_get_country_code", c_void_p, [c_uint64])
native_geo_place_get_administrative_area = function("native_geo_place_get_administrative_area", c_void_p, [c_uint64])
native_geo_place_get_locality = function("native_geo_place_get_locality", c_void_p, [c_uint64])
native_geo_place_get_sub_locality = function("native_geo_place_get_sub_locality", c_void_p, [c_uint64])
native_geo_place_get_thoroughfare = function("native_geo_place_get_thoroughfare", c_void_p, [c_uint64])
native_geo_place_get_postal_code = function("native_geo_place_get_postal_code", c_void_p, [c_uint64])
native_geo_place_get_latitude = function("native_geo_place_get_latitude", c_double, [c_uint64])
native_geo_place_get_longitude = function("native_geo_place_get_longitude", c_double, [c_uint64])
native_geocode_session_free = function("native_geocode_session_free", None, [c_uint64])
native_geocode_session_get_status = function("native_geocode_session_get_status", c_int, [c_uint64])
native_geocode_session_get_error_message = function("native_geocode_session_get_error_message", c_void_p, [c_uint64])
native_geocode_session_get_places = function("native_geocode_session_get_places", native_geo_place_list_t, [c_uint64])
native_location_manager_is_supported = function("native_location_manager_is_supported", c_bool, [])
native_location_manager_is_geocoding_supported = function("native_location_manager_is_geocoding_supported", c_bool, [])
native_location_manager_is_location_service_enabled = function("native_location_manager_is_location_service_enabled", c_bool, [])
native_location_manager_request_single_location = function("native_location_manager_request_single_location", c_uint64, [native_location_options_t, native_callback_location_query_result_payload_t, c_void_p, native_release_user_data_t])
native_location_manager_cancel_single_location = function("native_location_manager_cancel_single_location", c_bool, [c_uint64])
native_location_manager_is_single_location_pending = function("native_location_manager_is_single_location_pending", c_bool, [c_uint64])
native_location_manager_start_updating = function("native_location_manager_start_updating", c_bool, [native_location_options_t])
native_location_manager_stop_updating = function("native_location_manager_stop_updating", None, [])
native_location_manager_is_updating = function("native_location_manager_is_updating", c_bool, [])
native_location_manager_reverse_geocode = function("native_location_manager_reverse_geocode", None, [c_double, c_double, c_char_p, native_callback_geocode_session_payload_t, c_void_p, native_release_user_data_t])
native_location_manager_geocode_address = function("native_location_manager_geocode_address", None, [c_char_p, c_char_p, native_callback_geocode_session_payload_t, c_void_p, native_release_user_data_t])
native_location_manager_add_listener = function("native_location_manager_add_listener", c_uint64, [native_location_event_callback_t, c_void_p, native_release_user_data_t])
native_location_manager_remove_listener = function("native_location_manager_remove_listener", c_bool, [c_uint64])

# sensor_manager.h

native_sensor_manager_is_supported = function("native_sensor_manager_is_supported", c_bool, [])
native_sensor_manager_is_sensor_available = function("native_sensor_manager_is_sensor_available", c_bool, [c_int])
native_sensor_manager_start_sensor = function("native_sensor_manager_start_sensor", c_bool, [c_int, c_int])
native_sensor_manager_stop_sensor = function("native_sensor_manager_stop_sensor", c_bool, [c_int])
native_sensor_manager_stop_all_sensors = function("native_sensor_manager_stop_all_sensors", None, [])
native_sensor_manager_is_sensor_active = function("native_sensor_manager_is_sensor_active", c_bool, [c_int])
native_sensor_manager_set_proximity_screen_off_enabled = function("native_sensor_manager_set_proximity_screen_off_enabled", c_bool, [c_bool])
native_sensor_manager_is_proximity_screen_off_enabled = function("native_sensor_manager_is_proximity_screen_off_enabled", c_bool, [])
native_sensor_manager_add_listener = function("native_sensor_manager_add_listener", c_uint64, [native_sensor_event_callback_t, c_void_p, native_release_user_data_t])
native_sensor_manager_remove_listener = function("native_sensor_manager_remove_listener", c_bool, [c_uint64])

# launch_at_login.h

native_launch_at_login_free = function("native_launch_at_login_free", None, [c_uint64])
native_launch_at_login_create = function("native_launch_at_login_create", c_uint64, [])
native_launch_at_login_create_with_id = function("native_launch_at_login_create_with_id", c_uint64, [c_char_p])
native_launch_at_login_create_with_id_and_display_name = function("native_launch_at_login_create_with_id_and_display_name", c_uint64, [c_char_p, c_char_p])
native_launch_at_login_is_supported = function("native_launch_at_login_is_supported", c_bool, [])
native_launch_at_login_get_id = function("native_launch_at_login_get_id", c_void_p, [c_uint64])
native_launch_at_login_get_display_name = function("native_launch_at_login_get_display_name", c_void_p, [c_uint64])
native_launch_at_login_set_display_name = function("native_launch_at_login_set_display_name", c_bool, [c_uint64, c_char_p])
native_launch_at_login_set_program = function("native_launch_at_login_set_program", c_bool, [c_uint64, c_char_p, native_string_list_t])
native_launch_at_login_get_executable_path = function("native_launch_at_login_get_executable_path", c_void_p, [c_uint64])
native_launch_at_login_get_arguments = function("native_launch_at_login_get_arguments", native_string_list_t, [c_uint64])
native_launch_at_login_enable = function("native_launch_at_login_enable", c_bool, [c_uint64])
native_launch_at_login_disable = function("native_launch_at_login_disable", c_bool, [c_uint64])
native_launch_at_login_is_enabled = function("native_launch_at_login_is_enabled", c_bool, [c_uint64])

# message_dialog.h

native_message_dialog_free = function("native_message_dialog_free", None, [c_uint64])
native_message_dialog_create = function("native_message_dialog_create", c_uint64, [c_char_p, c_char_p])
native_message_dialog_is_extended_supported = function("native_message_dialog_is_extended_supported", c_bool, [])
native_message_dialog_set_buttons = function("native_message_dialog_set_buttons", c_bool, [c_uint64, c_char_p, c_char_p, c_char_p])
native_message_dialog_set_default_button = function("native_message_dialog_set_default_button", c_bool, [c_uint64, c_int])
native_message_dialog_set_parent_window = function("native_message_dialog_set_parent_window", c_bool, [c_uint64, c_uint64])
native_message_dialog_get_result = function("native_message_dialog_get_result", c_int, [c_uint64])
native_message_dialog_is_open = function("native_message_dialog_is_open", c_bool, [c_uint64])
native_message_dialog_set_input_enabled = function("native_message_dialog_set_input_enabled", c_bool, [c_uint64, c_bool])
native_message_dialog_set_input_text = function("native_message_dialog_set_input_text", c_bool, [c_uint64, c_char_p])
native_message_dialog_get_input_text = function("native_message_dialog_get_input_text", c_void_p, [c_uint64])
native_message_dialog_set_checkbox = function("native_message_dialog_set_checkbox", c_bool, [c_uint64, c_char_p, c_bool])
native_message_dialog_is_checkbox_checked = function("native_message_dialog_is_checkbox_checked", c_bool, [c_uint64])
native_message_dialog_set_progress = function("native_message_dialog_set_progress", c_bool, [c_uint64, c_double])
native_message_dialog_set_title = function("native_message_dialog_set_title", None, [c_uint64, c_char_p])
native_message_dialog_get_title = function("native_message_dialog_get_title", c_void_p, [c_uint64])
native_message_dialog_set_message = function("native_message_dialog_set_message", None, [c_uint64, c_char_p])
native_message_dialog_get_message = function("native_message_dialog_get_message", c_void_p, [c_uint64])
native_message_dialog_get_modality = function("native_message_dialog_get_modality", c_int, [c_uint64])
native_message_dialog_set_modality = function("native_message_dialog_set_modality", None, [c_uint64, c_int])
native_message_dialog_open = function("native_message_dialog_open", c_bool, [c_uint64])
native_message_dialog_open_async = function("native_message_dialog_open_async", None, [c_uint64, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_message_dialog_close = function("native_message_dialog_close", c_bool, [c_uint64])

# file_dialog.h

native_file_dialog_free = function("native_file_dialog_free", None, [c_uint64])
native_file_dialog_create = function("native_file_dialog_create", c_uint64, [c_int])
native_file_dialog_is_supported = function("native_file_dialog_is_supported", c_bool, [])
native_file_dialog_is_mode_supported = function("native_file_dialog_is_mode_supported", c_bool, [c_int])
native_file_dialog_set_parent_window = function("native_file_dialog_set_parent_window", c_bool, [c_uint64, c_uint64])
native_file_dialog_set_file_types = function("native_file_dialog_set_file_types", c_bool, [c_uint64, native_string_list_t])
native_file_dialog_set_suggested_file_name = function("native_file_dialog_set_suggested_file_name", c_bool, [c_uint64, c_char_p])
native_file_dialog_set_prompt = function("native_file_dialog_set_prompt", c_bool, [c_uint64, c_char_p])
native_file_dialog_get_prompt = function("native_file_dialog_get_prompt", c_void_p, [c_uint64])
native_file_dialog_set_message = function("native_file_dialog_set_message", c_bool, [c_uint64, c_char_p])
native_file_dialog_get_message = function("native_file_dialog_get_message", c_void_p, [c_uint64])
native_file_dialog_set_can_create_directories = function("native_file_dialog_set_can_create_directories", c_bool, [c_uint64, c_bool])
native_file_dialog_get_can_create_directories = function("native_file_dialog_get_can_create_directories", c_bool, [c_uint64])
native_file_dialog_get_modality = function("native_file_dialog_get_modality", c_int, [c_uint64])
native_file_dialog_set_modality = function("native_file_dialog_set_modality", None, [c_uint64, c_int])
native_file_dialog_open = function("native_file_dialog_open", c_bool, [c_uint64])
native_file_dialog_open_async = function("native_file_dialog_open_async", None, [c_uint64, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_file_dialog_close = function("native_file_dialog_close", c_bool, [c_uint64])
native_file_dialog_get_result = function("native_file_dialog_get_result", c_int, [c_uint64])
native_file_dialog_get_paths = function("native_file_dialog_get_paths", native_string_list_t, [c_uint64])
native_file_dialog_get_selected_file_count = function("native_file_dialog_get_selected_file_count", c_ulong, [c_uint64])
native_file_dialog_get_selected_file_name = function("native_file_dialog_get_selected_file_name", c_void_p, [c_uint64, c_ulong])
native_file_dialog_get_selected_file_mime_type = function("native_file_dialog_get_selected_file_mime_type", c_void_p, [c_uint64, c_ulong])
native_file_dialog_get_selected_file_data_base64 = function("native_file_dialog_get_selected_file_data_base64", c_void_p, [c_uint64, c_ulong])
native_file_dialog_get_selected_file_size = function("native_file_dialog_get_selected_file_size", c_longlong, [c_uint64, c_ulong])
native_file_dialog_copy_selected_file_to_path_async = function("native_file_dialog_copy_selected_file_to_path_async", None, [c_uint64, c_ulong, c_char_p, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_file_dialog_write_saved_file_from_path_async = function("native_file_dialog_write_saved_file_from_path_async", None, [c_uint64, c_char_p, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_file_dialog_clear_selected_files = function("native_file_dialog_clear_selected_files", None, [c_uint64])
native_file_dialog_get_last_error = function("native_file_dialog_get_last_error", c_void_p, [c_uint64])

# contact_picker.h

native_picked_contact_list_free = function("native_picked_contact_list_free", None, [POINTER(native_picked_contact_list_t)])
native_picked_contact_list_release = function("native_picked_contact_list_release", None, [POINTER(native_picked_contact_list_t)])
native_picked_contact_free = function("native_picked_contact_free", None, [c_uint64])
native_picked_contact_get_identifier = function("native_picked_contact_get_identifier", c_void_p, [c_uint64])
native_picked_contact_get_display_name = function("native_picked_contact_get_display_name", c_void_p, [c_uint64])
native_picked_contact_get_phone_numbers = function("native_picked_contact_get_phone_numbers", native_string_list_t, [c_uint64])
native_picked_contact_get_emails = function("native_picked_contact_get_emails", native_string_list_t, [c_uint64])
native_contact_pick_session_free = function("native_contact_pick_session_free", None, [c_uint64])
native_contact_pick_session_get_status = function("native_contact_pick_session_get_status", c_int, [c_uint64])
native_contact_pick_session_get_error_message = function("native_contact_pick_session_get_error_message", c_void_p, [c_uint64])
native_contact_pick_session_get_contacts = function("native_contact_pick_session_get_contacts", native_picked_contact_list_t, [c_uint64])
native_contact_picker_is_supported = function("native_contact_picker_is_supported", c_bool, [])
native_contact_picker_pick_contacts = function("native_contact_picker_pick_contacts", None, [c_bool, native_callback_contact_pick_session_payload_t, c_void_p, native_release_user_data_t])

# notification_manager.h

native_notification_channel_free = function("native_notification_channel_free", None, [POINTER(native_notification_channel_t)])
native_notification_request_free = function("native_notification_request_free", None, [POINTER(native_notification_request_t)])
native_notification_manager_is_supported = function("native_notification_manager_is_supported", c_bool, [])
native_notification_manager_initialize = function("native_notification_manager_initialize", c_bool, [])
native_notification_manager_initialize_for_app = function("native_notification_manager_initialize_for_app", c_bool, [c_char_p, c_int])
native_notification_manager_shutdown = function("native_notification_manager_shutdown", None, [])
native_notification_manager_get_permission_status_async = function("native_notification_manager_get_permission_status_async", None, [native_callback_notification_permission_result_payload_t, c_void_p, native_release_user_data_t])
native_notification_manager_request_permission_async = function("native_notification_manager_request_permission_async", None, [native_notification_permission_options_t, native_callback_notification_permission_result_payload_t, c_void_p, native_release_user_data_t])
native_notification_manager_register_channel = function("native_notification_manager_register_channel", c_bool, [native_notification_channel_t])
native_notification_manager_post_async = function("native_notification_manager_post_async", None, [native_notification_request_t, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_notification_manager_show = function("native_notification_manager_show", c_bool, [c_char_p, c_char_p, c_char_p, c_char_p])
native_notification_manager_show_local = function("native_notification_manager_show_local", c_bool, [c_char_p, c_char_p, c_char_p, c_char_p, c_bool, native_string_list_t])
native_notification_manager_remove = function("native_notification_manager_remove", c_bool, [c_char_p])
native_notification_manager_remove_all = function("native_notification_manager_remove_all", c_bool, [])
native_notification_manager_get_last_error = function("native_notification_manager_get_last_error", c_void_p, [])
native_notification_manager_add_listener = function("native_notification_manager_add_listener", c_uint64, [native_notification_event_callback_t, c_void_p, native_release_user_data_t])
native_notification_manager_remove_listener = function("native_notification_manager_remove_listener", c_bool, [c_uint64])

# image.h

native_image_rgba_buffer_free = function("native_image_rgba_buffer_free", None, [POINTER(native_image_rgba_buffer_t)])
native_image_free = function("native_image_free", None, [c_uint64])
native_image_get_native_object = function("native_image_get_native_object", c_void_p, [c_uint64])
native_image_from_file = function("native_image_from_file", c_uint64, [c_char_p])
native_image_from_base64 = function("native_image_from_base64", c_uint64, [c_char_p])
native_image_from_bytes = function("native_image_from_bytes", c_uint64, [native_bytes_view_t])
native_image_get_size = function("native_image_get_size", native_size_t, [c_uint64])
native_image_get_format = function("native_image_get_format", c_void_p, [c_uint64])
native_image_to_base64 = function("native_image_to_base64", c_void_p, [c_uint64])
native_image_to_png_data = function("native_image_to_png_data", native_bytes_t, [c_uint64])
native_image_make_thumbnail = function("native_image_make_thumbnail", c_uint64, [c_uint64, c_int])
native_image_decode_oriented_rgba = function("native_image_decode_oriented_rgba", native_image_rgba_buffer_t, [c_uint64, c_int])
native_image_save_to_file = function("native_image_save_to_file", c_bool, [c_uint64, c_char_p])

# media_library.h

native_media_save_result_free = function("native_media_save_result_free", None, [POINTER(native_media_save_result_t)])
native_media_library_is_supported = function("native_media_library_is_supported", c_bool, [])
native_media_library_save_image = function("native_media_library_save_image", None, [c_uint64, c_char_p, native_callback_media_save_result_payload_t, c_void_p, native_release_user_data_t])
native_media_library_save_image_file = function("native_media_library_save_image_file", None, [c_char_p, c_char_p, native_callback_media_save_result_payload_t, c_void_p, native_release_user_data_t])
native_media_library_save_video_file = function("native_media_library_save_video_file", None, [c_char_p, c_char_p, native_callback_media_save_result_payload_t, c_void_p, native_release_user_data_t])

# media_picker.h

native_camera_capture_result_free = function("native_camera_capture_result_free", None, [POINTER(native_camera_capture_result_t)])
native_media_asset_list_free = function("native_media_asset_list_free", None, [POINTER(native_media_asset_list_t)])
native_media_asset_list_release = function("native_media_asset_list_release", None, [POINTER(native_media_asset_list_t)])
native_media_asset_free = function("native_media_asset_free", None, [c_uint64])
native_media_asset_get_media_type = function("native_media_asset_get_media_type", c_int, [c_uint64])
native_media_asset_get_source_uri = function("native_media_asset_get_source_uri", c_void_p, [c_uint64])
native_media_asset_get_local_path = function("native_media_asset_get_local_path", c_void_p, [c_uint64])
native_media_asset_get_file_name = function("native_media_asset_get_file_name", c_void_p, [c_uint64])
native_media_asset_get_mime_type = function("native_media_asset_get_mime_type", c_void_p, [c_uint64])
native_media_asset_get_byte_size = function("native_media_asset_get_byte_size", c_longlong, [c_uint64])
native_media_asset_get_pixel_size = function("native_media_asset_get_pixel_size", native_size_t, [c_uint64])
native_media_asset_get_duration = function("native_media_asset_get_duration", c_double, [c_uint64])
native_media_asset_get_paired_video_local_path = function("native_media_asset_get_paired_video_local_path", c_void_p, [c_uint64])
native_media_asset_load_thumbnail = function("native_media_asset_load_thumbnail", None, [c_uint64, c_int, native_callback_bool_image_payload_t, c_void_p, native_release_user_data_t])
native_media_asset_release_local_copy = function("native_media_asset_release_local_copy", c_bool, [c_uint64])
native_media_pick_session_free = function("native_media_pick_session_free", None, [c_uint64])
native_media_pick_session_get_status = function("native_media_pick_session_get_status", c_int, [c_uint64])
native_media_pick_session_get_error_message = function("native_media_pick_session_get_error_message", c_void_p, [c_uint64])
native_media_pick_session_get_assets = function("native_media_pick_session_get_assets", native_media_asset_list_t, [c_uint64])
native_media_picker_is_supported = function("native_media_picker_is_supported", c_bool, [])
native_media_picker_is_camera_supported = function("native_media_picker_is_camera_supported", c_bool, [])
native_media_picker_pick_media = function("native_media_picker_pick_media", None, [native_media_pick_options_t, native_callback_media_pick_session_payload_t, c_void_p, native_release_user_data_t])
native_media_picker_capture_from_camera = function("native_media_picker_capture_from_camera", None, [native_camera_capture_options_t, native_callback_camera_capture_result_payload_t, c_void_p, native_release_user_data_t])

# permission_manager.h

native_permission_result_free = function("native_permission_result_free", None, [POINTER(native_permission_result_t)])
native_permission_list_free = function("native_permission_list_free", None, [POINTER(native_permission_list_t)])
native_permission_status_list_free = function("native_permission_status_list_free", None, [POINTER(native_permission_status_list_t)])
native_permission_batch_result_free = function("native_permission_batch_result_free", None, [c_uint64])
native_permission_batch_result_get_permissions = function("native_permission_batch_result_get_permissions", native_permission_list_t, [c_uint64])
native_permission_batch_result_get_statuses = function("native_permission_batch_result_get_statuses", native_permission_status_list_t, [c_uint64])
native_permission_batch_result_get_status_for = function("native_permission_batch_result_get_status_for", c_int, [c_uint64, c_int])
native_permission_batch_result_is_all_granted = function("native_permission_batch_result_is_all_granted", c_bool, [c_uint64])
native_permission_batch_result_get_error_message = function("native_permission_batch_result_get_error_message", c_void_p, [c_uint64])
native_permission_manager_is_supported = function("native_permission_manager_is_supported", c_bool, [])
native_permission_manager_is_permission_supported = function("native_permission_manager_is_permission_supported", c_bool, [c_int])
native_permission_manager_get_status = function("native_permission_manager_get_status", c_int, [c_int])
native_permission_manager_is_rationale_recommended = function("native_permission_manager_is_rationale_recommended", c_bool, [c_int])
native_permission_manager_request = function("native_permission_manager_request", None, [c_int, native_callback_permission_result_payload_t, c_void_p, native_release_user_data_t])
native_permission_manager_request_multiple = function("native_permission_manager_request_multiple", None, [POINTER(native_permission_request_item_t), c_size_t, native_callback_permission_batch_result_payload_t, c_void_p, native_release_user_data_t])
native_permission_manager_open_app_settings_async = function("native_permission_manager_open_app_settings_async", None, [native_bool_callback_t, c_void_p, native_release_user_data_t])

# capture_source.h

native_capture_source_free = function("native_capture_source_free", None, [c_uint64])
native_capture_source_from_display = function("native_capture_source_from_display", c_uint64, [c_uint64])
native_capture_source_from_window = function("native_capture_source_from_window", c_uint64, [c_uint64])
native_capture_source_get_type = function("native_capture_source_get_type", c_int, [c_uint64])
native_capture_source_get_name = function("native_capture_source_get_name", c_void_p, [c_uint64])

# screen_capturer.h

native_view_capture_options_free = function("native_view_capture_options_free", None, [POINTER(native_view_capture_options_t)])
native_view_capture_result_free = function("native_view_capture_result_free", None, [POINTER(native_view_capture_result_t)])
native_capture_source_selection_options_free = function("native_capture_source_selection_options_free", None, [POINTER(native_capture_source_selection_options_t)])
native_screen_capture_options_free = function("native_screen_capture_options_free", None, [POINTER(native_screen_capture_options_t)])
native_screen_capturer_is_supported = function("native_screen_capturer_is_supported", c_bool, [])
native_screen_capturer_has_permission = function("native_screen_capturer_has_permission", c_bool, [])
native_screen_capturer_request_permission = function("native_screen_capturer_request_permission", c_bool, [])
native_screen_capturer_open_permission_settings = function("native_screen_capturer_open_permission_settings", c_bool, [])
native_screen_capturer_is_source_selection_supported = function("native_screen_capturer_is_source_selection_supported", c_bool, [])
native_screen_capturer_is_direct_capture_supported = function("native_screen_capturer_is_direct_capture_supported", c_bool, [c_int])
native_screen_capturer_select_source = function("native_screen_capturer_select_source", None, [native_capture_source_selection_options_t, native_callback_bool_capture_source_payload_t, c_void_p, native_release_user_data_t])
native_screen_capturer_capture = function("native_screen_capturer_capture", None, [c_uint64, native_screen_capture_options_t, native_callback_bool_image_payload_t, c_void_p, native_release_user_data_t])
native_screen_capturer_is_view_capture_supported = function("native_screen_capturer_is_view_capture_supported", c_bool, [c_int])
native_screen_capturer_is_view_capture_supported_for_backend = function("native_screen_capturer_is_view_capture_supported_for_backend", c_bool, [c_int, c_int])
native_screen_capturer_capture_view = function("native_screen_capturer_capture_view", c_uint64, [c_uint64, native_view_capture_options_t, native_callback_view_capture_result_payload_t, c_void_p, native_release_user_data_t])
native_screen_capturer_cancel_view_capture = function("native_screen_capturer_cancel_view_capture", c_bool, [c_uint64])
native_screen_capturer_is_view_capture_pending = function("native_screen_capturer_is_view_capture_pending", c_bool, [c_uint64])

# screen_recorder.h

native_screen_recording_options_free = function("native_screen_recording_options_free", None, [POINTER(native_screen_recording_options_t)])
native_screen_recorder_free = function("native_screen_recorder_free", None, [c_uint64])
native_screen_recorder_create = function("native_screen_recorder_create", c_uint64, [])
native_screen_recorder_is_supported = function("native_screen_recorder_is_supported", c_bool, [])
native_screen_recorder_start = function("native_screen_recorder_start", c_bool, [c_uint64, c_uint64, c_char_p, native_screen_recording_options_t])
native_screen_recorder_stop = function("native_screen_recorder_stop", c_bool, [c_uint64])
native_screen_recorder_cancel = function("native_screen_recorder_cancel", c_bool, [c_uint64])
native_screen_recorder_get_state = function("native_screen_recorder_get_state", c_int, [c_uint64])
native_screen_recorder_is_active = function("native_screen_recorder_is_active", c_bool, [c_uint64])
native_screen_recorder_get_duration = function("native_screen_recorder_get_duration", c_double, [c_uint64])
native_screen_recorder_get_file_path = function("native_screen_recorder_get_file_path", c_void_p, [c_uint64])
native_screen_recorder_add_listener = function("native_screen_recorder_add_listener", c_uint64, [c_uint64, native_screen_recording_event_callback_t, c_void_p, native_release_user_data_t])
native_screen_recorder_remove_listener = function("native_screen_recorder_remove_listener", c_bool, [c_uint64, c_uint64])

# audio_capturer.h

native_audio_capture_options_free = function("native_audio_capture_options_free", None, [POINTER(native_audio_capture_options_t)])
native_audio_capturer_free = function("native_audio_capturer_free", None, [c_uint64])
native_audio_capturer_create = function("native_audio_capturer_create", c_uint64, [])
native_audio_capturer_is_supported = function("native_audio_capturer_is_supported", c_bool, [])
native_audio_capturer_is_application_capture_supported = function("native_audio_capturer_is_application_capture_supported", c_bool, [])
native_audio_capturer_is_own_audio_exclusion_supported = function("native_audio_capturer_is_own_audio_exclusion_supported", c_bool, [])
native_audio_capturer_get_running_applications = function("native_audio_capturer_get_running_applications", native_running_application_list_t, [])
native_audio_capturer_set_pcm_callback = function("native_audio_capturer_set_pcm_callback", c_bool, [c_uint64, native_callback_std_vector_uint8_t_payload_t, c_void_p, native_release_user_data_t])
native_audio_capturer_clear_pcm_callback = function("native_audio_capturer_clear_pcm_callback", c_bool, [c_uint64])
native_audio_capturer_start = function("native_audio_capturer_start", c_bool, [c_uint64, c_ulong, c_bool])
native_audio_capturer_start_with_options = function("native_audio_capturer_start_with_options", c_bool, [c_uint64, native_audio_capture_options_t])
native_audio_capturer_pause = function("native_audio_capturer_pause", c_bool, [c_uint64])
native_audio_capturer_resume = function("native_audio_capturer_resume", c_bool, [c_uint64])
native_audio_capturer_stop = function("native_audio_capturer_stop", c_bool, [c_uint64])
native_audio_capturer_is_active = function("native_audio_capturer_is_active", c_bool, [c_uint64])
native_audio_capturer_is_paused = function("native_audio_capturer_is_paused", c_bool, [c_uint64])
native_audio_capturer_get_sample_rate = function("native_audio_capturer_get_sample_rate", c_int, [c_uint64])
native_audio_capturer_get_channel_count = function("native_audio_capturer_get_channel_count", c_int, [c_uint64])
native_audio_capturer_add_listener = function("native_audio_capturer_add_listener", c_uint64, [c_uint64, native_audio_capture_event_callback_t, c_void_p, native_release_user_data_t])
native_audio_capturer_remove_listener = function("native_audio_capturer_remove_listener", c_bool, [c_uint64, c_uint64])

# audio_session.h

native_audio_session_is_supported = function("native_audio_session_is_supported", c_bool, [])
native_audio_session_configure = function("native_audio_session_configure", c_bool, [c_int, c_bool])
native_audio_session_get_category = function("native_audio_session_get_category", c_int, [])
native_audio_session_set_active = function("native_audio_session_set_active", c_bool, [c_bool])
native_audio_session_is_active = function("native_audio_session_is_active", c_bool, [])
native_audio_session_set_speakerphone_on = function("native_audio_session_set_speakerphone_on", c_bool, [c_bool])
native_audio_session_is_speakerphone_on = function("native_audio_session_is_speakerphone_on", c_bool, [])
native_audio_session_get_current_route = function("native_audio_session_get_current_route", c_int, [])
native_audio_session_add_listener = function("native_audio_session_add_listener", c_uint64, [native_audio_session_event_callback_t, c_void_p, native_release_user_data_t])
native_audio_session_remove_listener = function("native_audio_session_remove_listener", c_bool, [c_uint64])

# audio_player.h

native_audio_player_free = function("native_audio_player_free", None, [c_uint64])
native_audio_player_create = function("native_audio_player_create", c_uint64, [])
native_audio_player_is_supported = function("native_audio_player_is_supported", c_bool, [])
native_audio_player_set_source_file = function("native_audio_player_set_source_file", c_bool, [c_uint64, c_char_p])
native_audio_player_set_source_url = function("native_audio_player_set_source_url", c_bool, [c_uint64, c_char_p])
native_audio_player_play = function("native_audio_player_play", c_bool, [c_uint64])
native_audio_player_pause = function("native_audio_player_pause", c_bool, [c_uint64])
native_audio_player_stop = function("native_audio_player_stop", c_bool, [c_uint64])
native_audio_player_seek = function("native_audio_player_seek", c_bool, [c_uint64, c_double])
native_audio_player_set_volume = function("native_audio_player_set_volume", None, [c_uint64, c_double])
native_audio_player_get_volume = function("native_audio_player_get_volume", c_double, [c_uint64])
native_audio_player_set_playback_rate = function("native_audio_player_set_playback_rate", c_bool, [c_uint64, c_double])
native_audio_player_get_playback_rate = function("native_audio_player_get_playback_rate", c_double, [c_uint64])
native_audio_player_set_looping = function("native_audio_player_set_looping", None, [c_uint64, c_bool])
native_audio_player_is_looping = function("native_audio_player_is_looping", c_bool, [c_uint64])
native_audio_player_get_duration = function("native_audio_player_get_duration", c_double, [c_uint64])
native_audio_player_get_position = function("native_audio_player_get_position", c_double, [c_uint64])
native_audio_player_get_state = function("native_audio_player_get_state", c_int, [c_uint64])
native_audio_player_is_playing = function("native_audio_player_is_playing", c_bool, [c_uint64])
native_audio_player_add_listener = function("native_audio_player_add_listener", c_uint64, [c_uint64, native_audio_player_event_callback_t, c_void_p, native_release_user_data_t])
native_audio_player_remove_listener = function("native_audio_player_remove_listener", c_bool, [c_uint64, c_uint64])

# audio_recorder.h

native_audio_file_record_options_free = function("native_audio_file_record_options_free", None, [POINTER(native_audio_file_record_options_t)])
native_audio_recorder_free = function("native_audio_recorder_free", None, [c_uint64])
native_audio_recorder_create = function("native_audio_recorder_create", c_uint64, [])
native_audio_recorder_is_supported = function("native_audio_recorder_is_supported", c_bool, [])
native_audio_recorder_is_format_supported = function("native_audio_recorder_is_format_supported", c_bool, [c_int])
native_audio_recorder_start_to_file = function("native_audio_recorder_start_to_file", c_bool, [c_uint64, native_audio_file_record_options_t])
native_audio_recorder_start_stream = function("native_audio_recorder_start_stream", c_bool, [c_uint64, native_audio_stream_record_options_t])
native_audio_recorder_pause = function("native_audio_recorder_pause", c_bool, [c_uint64])
native_audio_recorder_resume = function("native_audio_recorder_resume", c_bool, [c_uint64])
native_audio_recorder_stop = function("native_audio_recorder_stop", c_bool, [c_uint64])
native_audio_recorder_cancel = function("native_audio_recorder_cancel", c_bool, [c_uint64])
native_audio_recorder_get_state = function("native_audio_recorder_get_state", c_int, [c_uint64])
native_audio_recorder_is_active = function("native_audio_recorder_is_active", c_bool, [c_uint64])
native_audio_recorder_get_duration = function("native_audio_recorder_get_duration", c_double, [c_uint64])
native_audio_recorder_add_listener = function("native_audio_recorder_add_listener", c_uint64, [c_uint64, native_audio_recorder_event_callback_t, c_void_p, native_release_user_data_t])
native_audio_recorder_remove_listener = function("native_audio_recorder_remove_listener", c_bool, [c_uint64, c_uint64])

# speech_synthesizer.h

native_speech_synthesis_options_free = function("native_speech_synthesis_options_free", None, [POINTER(native_speech_synthesis_options_t)])
native_speech_voice_list_free = function("native_speech_voice_list_free", None, [POINTER(native_speech_voice_list_t)])
native_speech_voice_list_release = function("native_speech_voice_list_release", None, [POINTER(native_speech_voice_list_t)])
native_speech_voice_free = function("native_speech_voice_free", None, [c_uint64])
native_speech_voice_get_id = function("native_speech_voice_get_id", c_void_p, [c_uint64])
native_speech_voice_get_name = function("native_speech_voice_get_name", c_void_p, [c_uint64])
native_speech_voice_get_language = function("native_speech_voice_get_language", c_void_p, [c_uint64])
native_speech_synthesizer_free = function("native_speech_synthesizer_free", None, [c_uint64])
native_speech_synthesizer_create = function("native_speech_synthesizer_create", c_uint64, [])
native_speech_synthesizer_is_supported = function("native_speech_synthesizer_is_supported", c_bool, [])
native_speech_synthesizer_speak = function("native_speech_synthesizer_speak", c_bool, [c_uint64, c_char_p, native_speech_synthesis_options_t])
native_speech_synthesizer_stop = function("native_speech_synthesizer_stop", c_bool, [c_uint64])
native_speech_synthesizer_pause = function("native_speech_synthesizer_pause", c_bool, [c_uint64])
native_speech_synthesizer_resume = function("native_speech_synthesizer_resume", c_bool, [c_uint64])
native_speech_synthesizer_is_speaking = function("native_speech_synthesizer_is_speaking", c_bool, [c_uint64])
native_speech_synthesizer_is_paused = function("native_speech_synthesizer_is_paused", c_bool, [c_uint64])
native_speech_synthesizer_get_state = function("native_speech_synthesizer_get_state", c_int, [c_uint64])
native_speech_synthesizer_get_available_voices = function("native_speech_synthesizer_get_available_voices", native_speech_voice_list_t, [c_uint64])
native_speech_synthesizer_add_listener = function("native_speech_synthesizer_add_listener", c_uint64, [c_uint64, native_speech_synthesizer_event_callback_t, c_void_p, native_release_user_data_t])
native_speech_synthesizer_remove_listener = function("native_speech_synthesizer_remove_listener", c_bool, [c_uint64, c_uint64])

# speech_recognizer.h

native_speech_recognition_options_free = function("native_speech_recognition_options_free", None, [POINTER(native_speech_recognition_options_t)])
native_speech_recognizer_free = function("native_speech_recognizer_free", None, [c_uint64])
native_speech_recognizer_create = function("native_speech_recognizer_create", c_uint64, [])
native_speech_recognizer_is_supported = function("native_speech_recognizer_is_supported", c_bool, [])
native_speech_recognizer_get_authorization_status = function("native_speech_recognizer_get_authorization_status", c_int, [c_uint64])
native_speech_recognizer_request_authorization = function("native_speech_recognizer_request_authorization", None, [c_uint64, native_callback_speech_authorization_result_payload_t, c_void_p, native_release_user_data_t])
native_speech_recognizer_start = function("native_speech_recognizer_start", c_bool, [c_uint64, native_speech_recognition_options_t])
native_speech_recognizer_stop = function("native_speech_recognizer_stop", None, [c_uint64])
native_speech_recognizer_cancel = function("native_speech_recognizer_cancel", None, [c_uint64])
native_speech_recognizer_is_listening = function("native_speech_recognizer_is_listening", c_bool, [c_uint64])
native_speech_recognizer_get_transcript = function("native_speech_recognizer_get_transcript", c_void_p, [c_uint64])
native_speech_recognizer_get_audio_level = function("native_speech_recognizer_get_audio_level", c_double, [c_uint64])
native_speech_recognizer_add_listener = function("native_speech_recognizer_add_listener", c_uint64, [c_uint64, native_speech_recognizer_event_callback_t, c_void_p, native_release_user_data_t])
native_speech_recognizer_remove_listener = function("native_speech_recognizer_remove_listener", c_bool, [c_uint64, c_uint64])

# haptics.h

native_haptics_is_supported = function("native_haptics_is_supported", c_bool, [])
native_haptics_is_custom_vibration_supported = function("native_haptics_is_custom_vibration_supported", c_bool, [])
native_haptics_prepare = function("native_haptics_prepare", None, [])
native_haptics_impact = function("native_haptics_impact", c_bool, [c_int])
native_haptics_notify = function("native_haptics_notify", c_bool, [c_int])
native_haptics_selection_changed = function("native_haptics_selection_changed", c_bool, [])
native_haptics_vibrate = function("native_haptics_vibrate", c_bool, [c_longlong, c_double])
native_haptics_cancel = function("native_haptics_cancel", None, [])

# share_manager.h

native_share_content_free = function("native_share_content_free", None, [POINTER(native_share_content_t)])
native_share_result_free = function("native_share_result_free", None, [POINTER(native_share_result_t)])
native_share_manager_is_supported = function("native_share_manager_is_supported", c_bool, [])
native_share_manager_share = function("native_share_manager_share", None, [native_share_content_t, native_callback_share_result_payload_t, c_void_p, native_release_user_data_t])
native_share_manager_share_anchored = function("native_share_manager_share_anchored", None, [native_share_content_t, native_rectangle_t, native_callback_share_result_payload_t, c_void_p, native_release_user_data_t])

# media_session.h

native_now_playing_metadata_free = function("native_now_playing_metadata_free", None, [POINTER(native_now_playing_metadata_t)])
native_media_session_is_supported = function("native_media_session_is_supported", c_bool, [])
native_media_session_set_metadata = function("native_media_session_set_metadata", None, [native_now_playing_metadata_t])
native_media_session_set_playback_state = function("native_media_session_set_playback_state", None, [c_int])
native_media_session_get_playback_state = function("native_media_session_get_playback_state", c_int, [])
native_media_session_set_command_enabled = function("native_media_session_set_command_enabled", None, [c_int, c_bool])
native_media_session_is_command_enabled = function("native_media_session_is_command_enabled", c_bool, [c_int])
native_media_session_set_active = function("native_media_session_set_active", c_bool, [c_bool])
native_media_session_is_active = function("native_media_session_is_active", c_bool, [])
native_media_session_clear = function("native_media_session_clear", None, [])
native_media_session_add_listener = function("native_media_session_add_listener", c_uint64, [native_media_session_event_callback_t, c_void_p, native_release_user_data_t])
native_media_session_remove_listener = function("native_media_session_remove_listener", c_bool, [c_uint64])

# bluetooth_le.h

native_ble_peripheral_list_free = function("native_ble_peripheral_list_free", None, [POINTER(native_ble_peripheral_list_t)])
native_ble_peripheral_list_release = function("native_ble_peripheral_list_release", None, [POINTER(native_ble_peripheral_list_t)])
native_ble_peripheral_free = function("native_ble_peripheral_free", None, [c_uint64])
native_ble_peripheral_get_identifier = function("native_ble_peripheral_get_identifier", c_void_p, [c_uint64])
native_ble_peripheral_get_name = function("native_ble_peripheral_get_name", c_void_p, [c_uint64])
native_ble_peripheral_get_rssi = function("native_ble_peripheral_get_rssi", c_int, [c_uint64])
native_ble_peripheral_get_connection_state = function("native_ble_peripheral_get_connection_state", c_int, [c_uint64])
native_ble_peripheral_get_mtu = function("native_ble_peripheral_get_mtu", c_int, [c_uint64])
native_ble_peripheral_connect = function("native_ble_peripheral_connect", None, [c_uint64, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_ble_peripheral_disconnect = function("native_ble_peripheral_disconnect", None, [c_uint64])
native_ble_peripheral_discover_services = function("native_ble_peripheral_discover_services", None, [c_uint64, native_callback_bool_std_vector_std_string_payload_t, c_void_p, native_release_user_data_t])
native_ble_peripheral_discover_characteristics = function("native_ble_peripheral_discover_characteristics", None, [c_uint64, c_char_p, native_callback_bool_std_vector_std_string_payload_t, c_void_p, native_release_user_data_t])
native_ble_peripheral_read_characteristic_base64 = function("native_ble_peripheral_read_characteristic_base64", None, [c_uint64, c_char_p, c_char_p, native_callback_bool_std_string_payload_t, c_void_p, native_release_user_data_t])
native_ble_peripheral_write_characteristic_base64 = function("native_ble_peripheral_write_characteristic_base64", None, [c_uint64, c_char_p, c_char_p, c_char_p, c_bool, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_ble_peripheral_set_characteristic_notification = function("native_ble_peripheral_set_characteristic_notification", None, [c_uint64, c_char_p, c_char_p, c_bool, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_ble_peripheral_add_listener = function("native_ble_peripheral_add_listener", c_uint64, [c_uint64, native_ble_peripheral_event_callback_t, c_void_p, native_release_user_data_t])
native_ble_peripheral_remove_listener = function("native_ble_peripheral_remove_listener", c_bool, [c_uint64, c_uint64])
native_ble_central_manager_is_supported = function("native_ble_central_manager_is_supported", c_bool, [])
native_ble_central_manager_get_state = function("native_ble_central_manager_get_state", c_int, [])
native_ble_central_manager_start_scan = function("native_ble_central_manager_start_scan", c_bool, [native_string_list_t])
native_ble_central_manager_stop_scan = function("native_ble_central_manager_stop_scan", None, [])
native_ble_central_manager_is_scanning = function("native_ble_central_manager_is_scanning", c_bool, [])
native_ble_central_manager_get_peripheral = function("native_ble_central_manager_get_peripheral", c_uint64, [c_char_p])
native_ble_central_manager_get_connected_peripherals = function("native_ble_central_manager_get_connected_peripherals", native_ble_peripheral_list_t, [])
native_ble_central_manager_add_listener = function("native_ble_central_manager_add_listener", c_uint64, [native_ble_event_callback_t, c_void_p, native_release_user_data_t])
native_ble_central_manager_remove_listener = function("native_ble_central_manager_remove_listener", c_bool, [c_uint64])

# nfc.h

native_nfc_ndef_record_free = function("native_nfc_ndef_record_free", None, [POINTER(native_nfc_ndef_record_t)])
native_nfc_tag_free = function("native_nfc_tag_free", None, [c_uint64])
native_nfc_tag_get_identifier_hex = function("native_nfc_tag_get_identifier_hex", c_void_p, [c_uint64])
native_nfc_tag_is_writable = function("native_nfc_tag_is_writable", c_bool, [c_uint64])
native_nfc_tag_get_max_capacity_bytes = function("native_nfc_tag_get_max_capacity_bytes", c_int, [c_uint64])
native_nfc_tag_get_record_count = function("native_nfc_tag_get_record_count", c_ulong, [c_uint64])
native_nfc_tag_get_record_at = function("native_nfc_tag_get_record_at", native_nfc_ndef_record_t, [c_uint64, c_ulong])
native_nfc_tag_write_ndef = function("native_nfc_tag_write_ndef", None, [c_uint64, POINTER(native_nfc_ndef_record_t), c_size_t, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_nfc_manager_is_supported = function("native_nfc_manager_is_supported", c_bool, [])
native_nfc_manager_is_ndef_write_supported = function("native_nfc_manager_is_ndef_write_supported", c_bool, [])
native_nfc_manager_is_enabled = function("native_nfc_manager_is_enabled", c_bool, [])
native_nfc_manager_start_tag_session = function("native_nfc_manager_start_tag_session", c_bool, [c_char_p, c_bool])
native_nfc_manager_set_session_alert_message = function("native_nfc_manager_set_session_alert_message", None, [c_char_p])
native_nfc_manager_stop_tag_session = function("native_nfc_manager_stop_tag_session", None, [])
native_nfc_manager_is_session_active = function("native_nfc_manager_is_session_active", c_bool, [])
native_nfc_manager_add_listener = function("native_nfc_manager_add_listener", c_uint64, [native_nfc_event_callback_t, c_void_p, native_release_user_data_t])
native_nfc_manager_remove_listener = function("native_nfc_manager_remove_listener", c_bool, [c_uint64])

# background_task.h

native_background_task_manager_is_supported = function("native_background_task_manager_is_supported", c_bool, [])
native_background_task_manager_begin_task = function("native_background_task_manager_begin_task", c_uint64, [c_char_p, native_void_callback_t, c_void_p, native_release_user_data_t])
native_background_task_manager_end_task = function("native_background_task_manager_end_task", c_bool, [c_uint64])
native_background_task_manager_get_remaining_time_ms = function("native_background_task_manager_get_remaining_time_ms", c_longlong, [c_uint64])

# window_shape.h

native_window_shape_free = function("native_window_shape_free", None, [c_uint64])
native_window_shape_create = function("native_window_shape_create", c_uint64, [])
native_window_shape_add_point = function("native_window_shape_add_point", c_bool, [c_uint64, native_point_t])
native_window_shape_clear = function("native_window_shape_clear", None, [c_uint64])
native_window_shape_get_point_count = function("native_window_shape_get_point_count", c_ulong, [c_uint64])
native_window_shape_get_point_at = function("native_window_shape_get_point_at", native_point_t, [c_uint64, c_ulong])

# window_shadow.h

native_window_shadow_free = function("native_window_shadow_free", None, [c_uint64])
native_window_shadow_create = function("native_window_shadow_create", c_uint64, [])
native_window_shadow_set_color = function("native_window_shadow_set_color", None, [c_uint64, native_color_t])
native_window_shadow_get_color = function("native_window_shadow_get_color", native_color_t, [c_uint64])
native_window_shadow_set_blur_radius = function("native_window_shadow_set_blur_radius", c_bool, [c_uint64, c_double])
native_window_shadow_get_blur_radius = function("native_window_shadow_get_blur_radius", c_double, [c_uint64])
native_window_shadow_set_offset = function("native_window_shadow_set_offset", c_bool, [c_uint64, native_point_t])
native_window_shadow_get_offset = function("native_window_shadow_get_offset", native_point_t, [c_uint64])

# view.h

native_text_measure_options_free = function("native_text_measure_options_free", None, [POINTER(native_text_measure_options_t)])
native_font_metrics_options_free = function("native_font_metrics_options_free", None, [POINTER(native_font_metrics_options_t)])
native_font_metrics_free = function("native_font_metrics_free", None, [POINTER(native_font_metrics_t)])
native_view_frame_update_free = function("native_view_frame_update_free", None, [POINTER(native_view_frame_update_t)])
native_text_run_free = function("native_text_run_free", None, [POINTER(native_text_run_t)])
native_text_layout_options_free = function("native_text_layout_options_free", None, [POINTER(native_text_layout_options_t)])
native_text_layout_metrics_free = function("native_text_layout_metrics_free", None, [POINTER(native_text_layout_metrics_t)])
native_text_metrics_free = function("native_text_metrics_free", None, [POINTER(native_text_metrics_t)])
native_view_text_diagnostics_free = function("native_view_text_diagnostics_free", None, [POINTER(native_view_text_diagnostics_t)])
native_view_diagnostics_free = function("native_view_diagnostics_free", None, [POINTER(native_view_diagnostics_t)])
native_control_measure_options_free = function("native_control_measure_options_free", None, [POINTER(native_control_measure_options_t)])
native_control_measure_result_free = function("native_control_measure_result_free", None, [POINTER(native_control_measure_result_t)])
native_view_list_free = function("native_view_list_free", None, [POINTER(native_view_list_t)])
native_view_list_release = function("native_view_list_release", None, [POINTER(native_view_list_t)])
native_view_free = function("native_view_free", None, [c_uint64])
native_view_get_native_object = function("native_view_get_native_object", c_void_p, [c_uint64])
native_view_create = function("native_view_create", c_uint64, [])
native_view_create_with_native_view = function("native_view_create_with_native_view", c_uint64, [c_void_p])
native_view_is_supported = function("native_view_is_supported", c_bool, [])
native_view_is_backend_supported = function("native_view_is_backend_supported", c_bool, [c_int])
native_view_set_default_backend = function("native_view_set_default_backend", c_bool, [c_int])
native_view_get_default_backend = function("native_view_get_default_backend", c_int, [])
native_view_get_backend_feature_support = function("native_view_get_backend_feature_support", c_int, [c_int, c_int])
native_view_begin_updates = function("native_view_begin_updates", None, [])
native_view_end_updates = function("native_view_end_updates", None, [c_bool])
native_view_is_updating = function("native_view_is_updating", c_bool, [])
native_view_set_frames = function("native_view_set_frames", None, [POINTER(native_view_frame_update_t), c_size_t])
native_view_measure_text = function("native_view_measure_text", native_size_t, [c_char_p, native_text_measure_options_t])
native_view_measure_text_metrics = function("native_view_measure_text_metrics", native_text_metrics_t, [c_char_p, native_text_measure_options_t])
native_view_measure_font_metrics = function("native_view_measure_font_metrics", native_font_metrics_t, [native_font_metrics_options_t])
native_view_measure_text_layout = function("native_view_measure_text_layout", native_text_layout_metrics_t, [c_char_p, native_text_layout_options_t])
native_view_measure_text_runs_layout = function("native_view_measure_text_runs_layout", native_text_layout_metrics_t, [POINTER(native_text_run_t), c_size_t, native_text_layout_options_t])
native_view_measure_control = function("native_view_measure_control", native_control_measure_result_t, [native_control_measure_options_t, native_string_list_t, c_uint64])
native_view_release_control_measure_resources = function("native_view_release_control_measure_resources", None, [])
native_view_request_update = function("native_view_request_update", c_bool, [c_uint64])
native_view_cancel_update = function("native_view_cancel_update", None, [c_uint64])
native_view_is_update_pending = function("native_view_is_update_pending", c_bool, [c_uint64])
native_view_get_guaranteed_frame_stage = function("native_view_get_guaranteed_frame_stage", c_int, [c_uint64])
native_view_request_frame_notification = function("native_view_request_frame_notification", c_uint64, [c_uint64, c_int])
native_view_cancel_frame_notification = function("native_view_cancel_frame_notification", c_bool, [c_uint64, c_uint64])
native_view_cancel_all_frame_notifications = function("native_view_cancel_all_frame_notifications", None, [c_uint64])
native_view_has_pending_frame_notifications = function("native_view_has_pending_frame_notifications", c_bool, [c_uint64])
native_view_get_id = function("native_view_get_id", c_uint, [c_uint64])
native_view_get_backend = function("native_view_get_backend", c_int, [c_uint64])
native_view_get_feature_support = function("native_view_get_feature_support", c_int, [c_uint64, c_int])
native_view_add_subview = function("native_view_add_subview", None, [c_uint64, c_uint64])
native_view_insert_subview = function("native_view_insert_subview", None, [c_uint64, c_ulong, c_uint64])
native_view_remove_subview = function("native_view_remove_subview", c_bool, [c_uint64, c_uint64])
native_view_remove_subview_at = function("native_view_remove_subview_at", c_bool, [c_uint64, c_ulong])
native_view_clear_subviews = function("native_view_clear_subviews", None, [c_uint64])
native_view_get_subview_count = function("native_view_get_subview_count", c_ulong, [c_uint64])
native_view_get_subview_at = function("native_view_get_subview_at", c_uint64, [c_uint64, c_ulong])
native_view_get_subviews = function("native_view_get_subviews", native_view_list_t, [c_uint64])
native_view_get_parent = function("native_view_get_parent", c_uint64, [c_uint64])
native_view_get_window = function("native_view_get_window", c_uint64, [c_uint64])
native_view_set_frame = function("native_view_set_frame", None, [c_uint64, native_rectangle_t])
native_view_get_frame = function("native_view_get_frame", native_rectangle_t, [c_uint64])
native_view_get_bounds_in_root = function("native_view_get_bounds_in_root", native_rectangle_t, [c_uint64])
native_view_get_diagnostics = function("native_view_get_diagnostics", native_view_diagnostics_t, [c_uint64])
native_view_set_preferred_size = function("native_view_set_preferred_size", None, [c_uint64, native_size_t])
native_view_get_preferred_size = function("native_view_get_preferred_size", native_size_t, [c_uint64])
native_view_get_intrinsic_size = function("native_view_get_intrinsic_size", native_size_t, [c_uint64])
native_view_set_flex = function("native_view_set_flex", None, [c_uint64, c_double])
native_view_get_flex = function("native_view_get_flex", c_double, [c_uint64])
native_view_set_alignment = function("native_view_set_alignment", None, [c_uint64, c_int])
native_view_get_alignment = function("native_view_get_alignment", c_int, [c_uint64])
native_view_set_layout = function("native_view_set_layout", None, [c_uint64, c_int])
native_view_get_layout = function("native_view_get_layout", c_int, [c_uint64])
native_view_set_spacing = function("native_view_set_spacing", None, [c_uint64, c_double])
native_view_get_spacing = function("native_view_get_spacing", c_double, [c_uint64])
native_view_set_padding = function("native_view_set_padding", None, [c_uint64, native_edge_insets_t])
native_view_get_padding = function("native_view_get_padding", native_edge_insets_t, [c_uint64])
native_view_set_visible = function("native_view_set_visible", None, [c_uint64, c_bool])
native_view_is_visible = function("native_view_is_visible", c_bool, [c_uint64])
native_view_set_enabled = function("native_view_set_enabled", None, [c_uint64, c_bool])
native_view_is_enabled = function("native_view_is_enabled", c_bool, [c_uint64])
native_view_set_background_color = function("native_view_set_background_color", None, [c_uint64, native_color_t])
native_view_get_background_color = function("native_view_get_background_color", native_color_t, [c_uint64])
native_view_set_border = function("native_view_set_border", None, [c_uint64, native_color_t, c_double])
native_view_get_border_color = function("native_view_get_border_color", native_color_t, [c_uint64])
native_view_get_border_width = function("native_view_get_border_width", c_double, [c_uint64])
native_view_set_corner_radius = function("native_view_set_corner_radius", None, [c_uint64, c_double])
native_view_get_corner_radius = function("native_view_get_corner_radius", c_double, [c_uint64])
native_view_set_opacity = function("native_view_set_opacity", None, [c_uint64, c_double])
native_view_get_opacity = function("native_view_get_opacity", c_double, [c_uint64])
native_view_set_clip_to_bounds = function("native_view_set_clip_to_bounds", None, [c_uint64, c_bool])
native_view_is_clip_to_bounds = function("native_view_is_clip_to_bounds", c_bool, [c_uint64])
native_view_set_hit_test_visible = function("native_view_set_hit_test_visible", None, [c_uint64, c_bool])
native_view_is_hit_test_visible = function("native_view_is_hit_test_visible", c_bool, [c_uint64])
native_view_set_inactive_hover_enabled = function("native_view_set_inactive_hover_enabled", None, [c_uint64, c_bool])
native_view_is_inactive_hover_enabled = function("native_view_is_inactive_hover_enabled", c_bool, [c_uint64])
native_view_set_shadow = function("native_view_set_shadow", None, [c_uint64, native_color_t, c_double, c_double, c_double])
native_view_clear_shadow = function("native_view_clear_shadow", None, [c_uint64])
native_view_has_shadow = function("native_view_has_shadow", c_bool, [c_uint64])
native_view_set_transform = function("native_view_set_transform", None, [c_uint64, c_double, c_double, c_double])
native_view_reset_transform = function("native_view_reset_transform", None, [c_uint64])
native_view_set_tooltip = function("native_view_set_tooltip", None, [c_uint64, c_char_p])
native_view_get_tooltip = function("native_view_get_tooltip", c_void_p, [c_uint64])
native_view_set_cursor = function("native_view_set_cursor", None, [c_uint64, c_int])
native_view_get_cursor = function("native_view_get_cursor", c_int, [c_uint64])
native_view_set_accessibility_label = function("native_view_set_accessibility_label", None, [c_uint64, c_char_p])
native_view_get_accessibility_label = function("native_view_get_accessibility_label", c_void_p, [c_uint64])
native_view_focus = function("native_view_focus", None, [c_uint64])
native_view_blur = function("native_view_blur", None, [c_uint64])
native_view_is_focused = function("native_view_is_focused", c_bool, [c_uint64])
native_view_get_interaction_state = function("native_view_get_interaction_state", native_view_interaction_state_t, [c_uint64])
native_view_add_listener = function("native_view_add_listener", c_uint64, [c_uint64, native_view_event_callback_t, c_void_p, native_release_user_data_t])
native_view_remove_listener = function("native_view_remove_listener", c_bool, [c_uint64, c_uint64])
native_label_free = function("native_label_free", None, [c_uint64])
native_label_create = function("native_label_create", c_uint64, [c_char_p])
native_label_set_text = function("native_label_set_text", None, [c_uint64, c_char_p])
native_label_get_text = function("native_label_get_text", c_void_p, [c_uint64])
native_label_set_text_color = function("native_label_set_text_color", None, [c_uint64, native_color_t])
native_label_get_text_color = function("native_label_get_text_color", native_color_t, [c_uint64])
native_label_set_font_size = function("native_label_set_font_size", None, [c_uint64, c_double])
native_label_get_font_size = function("native_label_get_font_size", c_double, [c_uint64])
native_label_set_font_family = function("native_label_set_font_family", None, [c_uint64, c_char_p])
native_label_get_font_family = function("native_label_get_font_family", c_void_p, [c_uint64])
native_label_set_font_weight = function("native_label_set_font_weight", None, [c_uint64, c_int])
native_label_get_font_weight = function("native_label_get_font_weight", c_int, [c_uint64])
native_label_set_text_alignment = function("native_label_set_text_alignment", None, [c_uint64, c_int])
native_label_get_text_alignment = function("native_label_get_text_alignment", c_int, [c_uint64])
native_label_set_text_vertical_alignment = function("native_label_set_text_vertical_alignment", None, [c_uint64, c_int])
native_label_get_text_vertical_alignment = function("native_label_get_text_vertical_alignment", c_int, [c_uint64])
native_label_get_text_layout_metrics = function("native_label_get_text_layout_metrics", native_text_layout_metrics_t, [c_uint64])
native_label_set_line_limit = function("native_label_set_line_limit", None, [c_uint64, c_int])
native_label_get_line_limit = function("native_label_get_line_limit", c_int, [c_uint64])
native_label_set_truncation_mode = function("native_label_set_truncation_mode", None, [c_uint64, c_int])
native_label_get_truncation_mode = function("native_label_get_truncation_mode", c_int, [c_uint64])
native_label_set_line_height = function("native_label_set_line_height", None, [c_uint64, c_double])
native_label_get_line_height = function("native_label_get_line_height", c_double, [c_uint64])
native_label_set_line_spacing = function("native_label_set_line_spacing", None, [c_uint64, c_double])
native_label_get_line_spacing = function("native_label_get_line_spacing", c_double, [c_uint64])
native_label_set_tracking = function("native_label_set_tracking", None, [c_uint64, c_double])
native_label_get_tracking = function("native_label_get_tracking", c_double, [c_uint64])
native_label_set_text_runs = function("native_label_set_text_runs", None, [c_uint64, POINTER(native_text_run_t), c_size_t])
native_label_clear_text_runs = function("native_label_clear_text_runs", None, [c_uint64])
native_button_free = function("native_button_free", None, [c_uint64])
native_button_create = function("native_button_create", c_uint64, [c_char_p])
native_button_set_text = function("native_button_set_text", None, [c_uint64, c_char_p])
native_button_get_text = function("native_button_get_text", c_void_p, [c_uint64])
native_button_set_font_size = function("native_button_set_font_size", None, [c_uint64, c_double])
native_button_get_font_size = function("native_button_get_font_size", c_double, [c_uint64])
native_button_set_font_family = function("native_button_set_font_family", None, [c_uint64, c_char_p])
native_button_get_font_family = function("native_button_get_font_family", c_void_p, [c_uint64])
native_button_set_font_weight = function("native_button_set_font_weight", None, [c_uint64, c_int])
native_button_get_font_weight = function("native_button_get_font_weight", c_int, [c_uint64])
native_text_field_free = function("native_text_field_free", None, [c_uint64])
native_text_field_create = function("native_text_field_create", c_uint64, [c_char_p])
native_text_field_set_text = function("native_text_field_set_text", None, [c_uint64, c_char_p])
native_text_field_get_text = function("native_text_field_get_text", c_void_p, [c_uint64])
native_text_field_set_text_color = function("native_text_field_set_text_color", None, [c_uint64, native_color_t])
native_text_field_get_text_color = function("native_text_field_get_text_color", native_color_t, [c_uint64])
native_text_field_set_font_size = function("native_text_field_set_font_size", None, [c_uint64, c_double])
native_text_field_get_font_size = function("native_text_field_get_font_size", c_double, [c_uint64])
native_text_field_set_font_family = function("native_text_field_set_font_family", None, [c_uint64, c_char_p])
native_text_field_get_font_family = function("native_text_field_get_font_family", c_void_p, [c_uint64])
native_text_field_set_font_weight = function("native_text_field_set_font_weight", None, [c_uint64, c_int])
native_text_field_get_font_weight = function("native_text_field_get_font_weight", c_int, [c_uint64])
native_text_field_set_text_alignment = function("native_text_field_set_text_alignment", None, [c_uint64, c_int])
native_text_field_get_text_alignment = function("native_text_field_get_text_alignment", c_int, [c_uint64])
native_text_field_set_placeholder = function("native_text_field_set_placeholder", None, [c_uint64, c_char_p])
native_text_field_get_placeholder = function("native_text_field_get_placeholder", c_void_p, [c_uint64])
native_text_field_set_editable = function("native_text_field_set_editable", None, [c_uint64, c_bool])
native_text_field_is_editable = function("native_text_field_is_editable", c_bool, [c_uint64])
native_text_field_set_secure = function("native_text_field_set_secure", None, [c_uint64, c_bool])
native_text_field_is_secure = function("native_text_field_is_secure", c_bool, [c_uint64])
native_text_field_set_multiline = function("native_text_field_set_multiline", None, [c_uint64, c_bool])
native_text_field_is_multiline = function("native_text_field_is_multiline", c_bool, [c_uint64])
native_text_field_set_bordered = function("native_text_field_set_bordered", None, [c_uint64, c_bool])
native_text_field_is_bordered = function("native_text_field_is_bordered", c_bool, [c_uint64])
native_text_field_set_selection = function("native_text_field_set_selection", None, [c_uint64, native_text_range_t])
native_text_field_get_selection = function("native_text_field_get_selection", native_text_range_t, [c_uint64])
native_text_field_is_composing = function("native_text_field_is_composing", c_bool, [c_uint64])
native_text_view_free = function("native_text_view_free", None, [c_uint64])
native_text_view_create = function("native_text_view_create", c_uint64, [c_char_p])
native_text_view_set_text = function("native_text_view_set_text", None, [c_uint64, c_char_p])
native_text_view_get_text = function("native_text_view_get_text", c_void_p, [c_uint64])
native_text_view_set_editable = function("native_text_view_set_editable", None, [c_uint64, c_bool])
native_text_view_is_editable = function("native_text_view_is_editable", c_bool, [c_uint64])
native_text_view_set_selectable = function("native_text_view_set_selectable", None, [c_uint64, c_bool])
native_text_view_is_selectable = function("native_text_view_is_selectable", c_bool, [c_uint64])
native_text_view_set_font_size = function("native_text_view_set_font_size", None, [c_uint64, c_double])
native_text_view_get_font_size = function("native_text_view_get_font_size", c_double, [c_uint64])
native_text_view_set_line_height = function("native_text_view_set_line_height", None, [c_uint64, c_double])
native_text_view_get_line_height = function("native_text_view_get_line_height", c_double, [c_uint64])
native_text_view_set_selection_color = function("native_text_view_set_selection_color", None, [c_uint64, native_color_t])
native_text_view_get_selection_color = function("native_text_view_get_selection_color", native_color_t, [c_uint64])
native_text_view_set_placeholder = function("native_text_view_set_placeholder", None, [c_uint64, c_char_p])
native_text_view_get_placeholder = function("native_text_view_get_placeholder", c_void_p, [c_uint64])
native_text_view_set_placeholder_color = function("native_text_view_set_placeholder_color", None, [c_uint64, native_color_t])
native_text_view_get_placeholder_color = function("native_text_view_get_placeholder_color", native_color_t, [c_uint64])
native_text_view_set_placeholder_wrapped = function("native_text_view_set_placeholder_wrapped", None, [c_uint64, c_bool])
native_text_view_is_placeholder_wrapped = function("native_text_view_is_placeholder_wrapped", c_bool, [c_uint64])
native_text_view_set_submit_mode = function("native_text_view_set_submit_mode", None, [c_uint64, c_int])
native_text_view_get_submit_mode = function("native_text_view_get_submit_mode", c_int, [c_uint64])
native_text_view_set_accessibility_identifier = function("native_text_view_set_accessibility_identifier", None, [c_uint64, c_char_p])
native_text_view_get_accessibility_identifier = function("native_text_view_get_accessibility_identifier", c_void_p, [c_uint64])
native_text_view_is_composing = function("native_text_view_is_composing", c_bool, [c_uint64])
native_text_view_select_all = function("native_text_view_select_all", None, [c_uint64])
native_text_view_get_content_height = function("native_text_view_get_content_height", c_double, [c_uint64])
native_image_view_free = function("native_image_view_free", None, [c_uint64])
native_image_view_create = function("native_image_view_create", c_uint64, [])
native_image_view_set_image = function("native_image_view_set_image", None, [c_uint64, c_uint64])
native_image_view_get_image = function("native_image_view_get_image", c_uint64, [c_uint64])

# view_controls.h

native_toggle_free = function("native_toggle_free", None, [c_uint64])
native_toggle_create = function("native_toggle_create", c_uint64, [c_bool])
native_toggle_set_checked = function("native_toggle_set_checked", None, [c_uint64, c_bool])
native_toggle_is_checked = function("native_toggle_is_checked", c_bool, [c_uint64])
native_toggle_set_changed_handler = function("native_toggle_set_changed_handler", None, [c_uint64, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_checkbox_free = function("native_checkbox_free", None, [c_uint64])
native_checkbox_create = function("native_checkbox_create", c_uint64, [c_char_p, c_bool])
native_checkbox_set_text = function("native_checkbox_set_text", None, [c_uint64, c_char_p])
native_checkbox_get_text = function("native_checkbox_get_text", c_void_p, [c_uint64])
native_checkbox_set_checked = function("native_checkbox_set_checked", None, [c_uint64, c_bool])
native_checkbox_is_checked = function("native_checkbox_is_checked", c_bool, [c_uint64])
native_checkbox_set_changed_handler = function("native_checkbox_set_changed_handler", None, [c_uint64, native_bool_callback_t, c_void_p, native_release_user_data_t])
native_slider_free = function("native_slider_free", None, [c_uint64])
native_slider_create = function("native_slider_create", c_uint64, [c_double, c_double, c_double])
native_slider_set_value = function("native_slider_set_value", None, [c_uint64, c_double])
native_slider_get_value = function("native_slider_get_value", c_double, [c_uint64])
native_slider_set_range = function("native_slider_set_range", None, [c_uint64, c_double, c_double])
native_slider_get_minimum_value = function("native_slider_get_minimum_value", c_double, [c_uint64])
native_slider_get_maximum_value = function("native_slider_get_maximum_value", c_double, [c_uint64])
native_slider_set_step = function("native_slider_set_step", None, [c_uint64, c_double])
native_slider_get_step = function("native_slider_get_step", c_double, [c_uint64])
native_slider_set_value_changed_handler = function("native_slider_set_value_changed_handler", None, [c_uint64, native_double_callback_t, c_void_p, native_release_user_data_t])
native_picker_free = function("native_picker_free", None, [c_uint64])
native_picker_create = function("native_picker_create", c_uint64, [])
native_picker_set_items = function("native_picker_set_items", None, [c_uint64, native_string_list_t])
native_picker_get_items = function("native_picker_get_items", native_string_list_t, [c_uint64])
native_picker_set_selected_index = function("native_picker_set_selected_index", None, [c_uint64, c_int])
native_picker_get_selected_index = function("native_picker_get_selected_index", c_int, [c_uint64])
native_picker_set_selection_changed_handler = function("native_picker_set_selection_changed_handler", None, [c_uint64, native_int_callback_t, c_void_p, native_release_user_data_t])
native_progress_bar_free = function("native_progress_bar_free", None, [c_uint64])
native_progress_bar_create = function("native_progress_bar_create", c_uint64, [c_double])
native_progress_bar_set_value = function("native_progress_bar_set_value", None, [c_uint64, c_double])
native_progress_bar_get_value = function("native_progress_bar_get_value", c_double, [c_uint64])
native_progress_bar_set_indeterminate = function("native_progress_bar_set_indeterminate", None, [c_uint64, c_bool])
native_progress_bar_is_indeterminate = function("native_progress_bar_is_indeterminate", c_bool, [c_uint64])
native_separator_free = function("native_separator_free", None, [c_uint64])
native_separator_create = function("native_separator_create", c_uint64, [c_int])
native_separator_set_orientation = function("native_separator_set_orientation", None, [c_uint64, c_int])
native_separator_get_orientation = function("native_separator_get_orientation", c_int, [c_uint64])

# scroll_view.h

native_scroll_view_free = function("native_scroll_view_free", None, [c_uint64])
native_scroll_view_create = function("native_scroll_view_create", c_uint64, [])
native_scroll_view_get_content_view = function("native_scroll_view_get_content_view", c_uint64, [c_uint64])
native_scroll_view_set_content_size = function("native_scroll_view_set_content_size", None, [c_uint64, native_size_t])
native_scroll_view_get_content_size = function("native_scroll_view_get_content_size", native_size_t, [c_uint64])
native_scroll_view_set_scroll_axes = function("native_scroll_view_set_scroll_axes", None, [c_uint64, c_bool, c_bool])
native_scroll_view_is_horizontal_scroll_enabled = function("native_scroll_view_is_horizontal_scroll_enabled", c_bool, [c_uint64])
native_scroll_view_is_vertical_scroll_enabled = function("native_scroll_view_is_vertical_scroll_enabled", c_bool, [c_uint64])
native_scroll_view_set_shows_scroll_indicators = function("native_scroll_view_set_shows_scroll_indicators", None, [c_uint64, c_bool])
native_scroll_view_get_shows_scroll_indicators = function("native_scroll_view_get_shows_scroll_indicators", c_bool, [c_uint64])
native_scroll_view_set_scroll_offset = function("native_scroll_view_set_scroll_offset", None, [c_uint64, native_point_t, c_bool])
native_scroll_view_get_scroll_offset = function("native_scroll_view_get_scroll_offset", native_point_t, [c_uint64])
native_scroll_view_set_scrolled_handler = function("native_scroll_view_set_scrolled_handler", None, [c_uint64, native_double_double_callback_t, c_void_p, native_release_user_data_t])

# virtual_list.h

native_virtual_list_free = function("native_virtual_list_free", None, [c_uint64])
native_virtual_list_create = function("native_virtual_list_create", c_uint64, [])
native_virtual_list_set_item_count = function("native_virtual_list_set_item_count", None, [c_uint64, c_int])
native_virtual_list_get_item_count = function("native_virtual_list_get_item_count", c_int, [c_uint64])
native_virtual_list_set_vertical = function("native_virtual_list_set_vertical", None, [c_uint64, c_bool])
native_virtual_list_is_vertical = function("native_virtual_list_is_vertical", c_bool, [c_uint64])
native_virtual_list_set_spacing = function("native_virtual_list_set_spacing", None, [c_uint64, c_double])
native_virtual_list_get_spacing = function("native_virtual_list_get_spacing", c_double, [c_uint64])
native_virtual_list_set_estimated_item_extent = function("native_virtual_list_set_estimated_item_extent", None, [c_uint64, c_double])
native_virtual_list_get_estimated_item_extent = function("native_virtual_list_get_estimated_item_extent", c_double, [c_uint64])
native_virtual_list_set_slot_content_view = function("native_virtual_list_set_slot_content_view", None, [c_uint64, c_longlong, c_uint64])
native_virtual_list_set_slot_extent = function("native_virtual_list_set_slot_extent", None, [c_uint64, c_longlong, c_double])
native_virtual_list_get_slot_frame = function("native_virtual_list_get_slot_frame", native_rectangle_t, [c_uint64, c_longlong])
native_virtual_list_get_scroll_offset = function("native_virtual_list_get_scroll_offset", native_point_t, [c_uint64])
native_virtual_list_scroll_to_index = function("native_virtual_list_scroll_to_index", None, [c_uint64, c_int, c_bool])
native_virtual_list_reload_data = function("native_virtual_list_reload_data", None, [c_uint64])
native_virtual_list_set_bind_slot_handler = function("native_virtual_list_set_bind_slot_handler", None, [c_uint64, native_longlong_int_callback_t, c_void_p, native_release_user_data_t])
native_virtual_list_set_recycle_slot_handler = function("native_virtual_list_set_recycle_slot_handler", None, [c_uint64, native_longlong_callback_t, c_void_p, native_release_user_data_t])
native_virtual_list_set_teardown_slot_handler = function("native_virtual_list_set_teardown_slot_handler", None, [c_uint64, native_longlong_callback_t, c_void_p, native_release_user_data_t])
native_virtual_list_set_scrolled_handler = function("native_virtual_list_set_scrolled_handler", None, [c_uint64, native_double_double_callback_t, c_void_p, native_release_user_data_t])

# canvas_view.h

native_gradient_stop_free = function("native_gradient_stop_free", None, [POINTER(native_gradient_stop_t)])
native_canvas_view_free = function("native_canvas_view_free", None, [c_uint64])
native_canvas_view_create = function("native_canvas_view_create", c_uint64, [])
native_canvas_view_is_antialiasing_control_supported = function("native_canvas_view_is_antialiasing_control_supported", c_bool, [])
native_canvas_view_set_path = function("native_canvas_view_set_path", None, [c_uint64, POINTER(native_path_command_t), c_size_t, c_bool])
native_canvas_view_set_fill_color = function("native_canvas_view_set_fill_color", None, [c_uint64, native_color_t])
native_canvas_view_clear_fill = function("native_canvas_view_clear_fill", None, [c_uint64])
native_canvas_view_set_stroke = function("native_canvas_view_set_stroke", None, [c_uint64, native_color_t, c_double])
native_canvas_view_set_stroke_style = function("native_canvas_view_set_stroke_style", None, [c_uint64, native_color_t, native_canvas_stroke_style_t, POINTER(native_stroke_dash_t), c_size_t])
native_canvas_view_get_stroke_style = function("native_canvas_view_get_stroke_style", native_canvas_stroke_style_t, [c_uint64])
native_canvas_view_get_stroke_color = function("native_canvas_view_get_stroke_color", native_color_t, [c_uint64])
native_canvas_view_has_stroke = function("native_canvas_view_has_stroke", c_bool, [c_uint64])
native_canvas_view_get_stroke_dash_count = function("native_canvas_view_get_stroke_dash_count", c_ulong, [c_uint64])
native_canvas_view_get_stroke_dash_at = function("native_canvas_view_get_stroke_dash_at", c_double, [c_uint64, c_ulong])
native_canvas_view_clear_stroke = function("native_canvas_view_clear_stroke", None, [c_uint64])
native_canvas_view_set_linear_gradient = function("native_canvas_view_set_linear_gradient", None, [c_uint64, native_point_t, native_point_t, POINTER(native_gradient_stop_t), c_size_t])
native_canvas_view_set_radial_gradient = function("native_canvas_view_set_radial_gradient", None, [c_uint64, native_point_t, c_double, c_double, POINTER(native_gradient_stop_t), c_size_t])
native_canvas_view_set_angular_gradient = function("native_canvas_view_set_angular_gradient", None, [c_uint64, native_point_t, c_double, c_double, POINTER(native_gradient_stop_t), c_size_t])
native_canvas_view_set_antialiased = function("native_canvas_view_set_antialiased", c_bool, [c_uint64, c_bool])
native_canvas_view_is_antialiased = function("native_canvas_view_is_antialiased", c_bool, [c_uint64])
native_canvas_view_clear_drawing = function("native_canvas_view_clear_drawing", None, [c_uint64])

# window_taskbar.h

native_taskbar_thumbnail_button_list_free = function("native_taskbar_thumbnail_button_list_free", None, [POINTER(native_taskbar_thumbnail_button_list_t)])
native_taskbar_thumbnail_button_list_release = function("native_taskbar_thumbnail_button_list_release", None, [POINTER(native_taskbar_thumbnail_button_list_t)])
native_taskbar_thumbnail_button_free = function("native_taskbar_thumbnail_button_free", None, [c_uint64])
native_taskbar_thumbnail_button_create = function("native_taskbar_thumbnail_button_create", c_uint64, [c_uint64, c_char_p])
native_taskbar_thumbnail_button_get_id = function("native_taskbar_thumbnail_button_get_id", c_uint, [c_uint64])
native_taskbar_thumbnail_button_set_icon = function("native_taskbar_thumbnail_button_set_icon", None, [c_uint64, c_uint64])
native_taskbar_thumbnail_button_get_icon = function("native_taskbar_thumbnail_button_get_icon", c_uint64, [c_uint64])
native_taskbar_thumbnail_button_set_tooltip = function("native_taskbar_thumbnail_button_set_tooltip", None, [c_uint64, c_char_p])
native_taskbar_thumbnail_button_get_tooltip = function("native_taskbar_thumbnail_button_get_tooltip", c_void_p, [c_uint64])
native_taskbar_thumbnail_button_set_enabled = function("native_taskbar_thumbnail_button_set_enabled", None, [c_uint64, c_bool])
native_taskbar_thumbnail_button_is_enabled = function("native_taskbar_thumbnail_button_is_enabled", c_bool, [c_uint64])
native_taskbar_thumbnail_button_set_visible = function("native_taskbar_thumbnail_button_set_visible", None, [c_uint64, c_bool])
native_taskbar_thumbnail_button_is_visible = function("native_taskbar_thumbnail_button_is_visible", c_bool, [c_uint64])
native_taskbar_thumbnail_button_set_interactive = function("native_taskbar_thumbnail_button_set_interactive", None, [c_uint64, c_bool])
native_taskbar_thumbnail_button_is_interactive = function("native_taskbar_thumbnail_button_is_interactive", c_bool, [c_uint64])
native_taskbar_thumbnail_button_set_has_background = function("native_taskbar_thumbnail_button_set_has_background", None, [c_uint64, c_bool])
native_taskbar_thumbnail_button_has_background = function("native_taskbar_thumbnail_button_has_background", c_bool, [c_uint64])
native_taskbar_thumbnail_button_set_dismiss_on_click = function("native_taskbar_thumbnail_button_set_dismiss_on_click", None, [c_uint64, c_bool])
native_taskbar_thumbnail_button_is_dismiss_on_click = function("native_taskbar_thumbnail_button_is_dismiss_on_click", c_bool, [c_uint64])
native_taskbar_thumbnail_button_add_listener = function("native_taskbar_thumbnail_button_add_listener", c_uint64, [c_uint64, native_taskbar_event_callback_t, c_void_p, native_release_user_data_t])
native_taskbar_thumbnail_button_remove_listener = function("native_taskbar_thumbnail_button_remove_listener", c_bool, [c_uint64, c_uint64])
native_window_taskbar_free = function("native_window_taskbar_free", None, [c_uint64])
native_window_taskbar_is_supported = function("native_window_taskbar_is_supported", c_bool, [])
native_window_taskbar_get_max_thumbnail_button_count = function("native_window_taskbar_get_max_thumbnail_button_count", c_ulong, [])
native_window_taskbar_set_progress_state = function("native_window_taskbar_set_progress_state", c_bool, [c_uint64, c_int])
native_window_taskbar_get_progress_state = function("native_window_taskbar_get_progress_state", c_int, [c_uint64])
native_window_taskbar_set_progress_value = function("native_window_taskbar_set_progress_value", c_bool, [c_uint64, c_double])
native_window_taskbar_get_progress_value = function("native_window_taskbar_get_progress_value", c_double, [c_uint64])
native_window_taskbar_set_overlay_icon = function("native_window_taskbar_set_overlay_icon", c_bool, [c_uint64, c_uint64, c_char_p])
native_window_taskbar_get_overlay_icon = function("native_window_taskbar_get_overlay_icon", c_uint64, [c_uint64])
native_window_taskbar_get_overlay_icon_description = function("native_window_taskbar_get_overlay_icon_description", c_void_p, [c_uint64])
native_window_taskbar_set_thumbnail = function("native_window_taskbar_set_thumbnail", c_bool, [c_uint64, c_uint64])
native_window_taskbar_get_thumbnail = function("native_window_taskbar_get_thumbnail", c_uint64, [c_uint64])
native_window_taskbar_reset_thumbnail = function("native_window_taskbar_reset_thumbnail", c_bool, [c_uint64])
native_window_taskbar_add_thumbnail_button = function("native_window_taskbar_add_thumbnail_button", c_bool, [c_uint64, c_uint64])
native_window_taskbar_insert_thumbnail_button = function("native_window_taskbar_insert_thumbnail_button", c_bool, [c_uint64, c_ulong, c_uint64])
native_window_taskbar_remove_thumbnail_button = function("native_window_taskbar_remove_thumbnail_button", c_bool, [c_uint64, c_uint64])
native_window_taskbar_remove_thumbnail_button_by_id = function("native_window_taskbar_remove_thumbnail_button_by_id", c_bool, [c_uint64, c_uint])
native_window_taskbar_remove_thumbnail_button_at = function("native_window_taskbar_remove_thumbnail_button_at", c_bool, [c_uint64, c_ulong])
native_window_taskbar_clear_thumbnail_buttons = function("native_window_taskbar_clear_thumbnail_buttons", None, [c_uint64])
native_window_taskbar_get_thumbnail_button_count = function("native_window_taskbar_get_thumbnail_button_count", c_ulong, [c_uint64])
native_window_taskbar_get_thumbnail_button_at = function("native_window_taskbar_get_thumbnail_button_at", c_uint64, [c_uint64, c_ulong])
native_window_taskbar_get_thumbnail_button_by_id = function("native_window_taskbar_get_thumbnail_button_by_id", c_uint64, [c_uint64, c_uint])
native_window_taskbar_get_all_thumbnail_buttons = function("native_window_taskbar_get_all_thumbnail_buttons", native_taskbar_thumbnail_button_list_t, [c_uint64])
native_window_taskbar_start_flashing = function("native_window_taskbar_start_flashing", c_bool, [c_uint64, native_taskbar_flash_options_t])
native_window_taskbar_stop_flashing = function("native_window_taskbar_stop_flashing", c_bool, [c_uint64])
native_window_taskbar_add_listener = function("native_window_taskbar_add_listener", c_uint64, [c_uint64, native_taskbar_event_callback_t, c_void_p, native_release_user_data_t])
native_window_taskbar_remove_listener = function("native_window_taskbar_remove_listener", c_bool, [c_uint64, c_uint64])

# window.h

native_window_list_free = function("native_window_list_free", None, [POINTER(native_window_list_t)])
native_window_list_release = function("native_window_list_release", None, [POINTER(native_window_list_t)])
native_window_free = function("native_window_free", None, [c_uint64])
native_window_get_native_object = function("native_window_get_native_object", c_void_p, [c_uint64])
native_window_create = function("native_window_create", c_uint64, [])
native_window_create_with_native_window = function("native_window_create_with_native_window", c_uint64, [c_void_p])
native_window_is_close_supported = function("native_window_is_close_supported", c_bool, [])
native_window_close = function("native_window_close", c_bool, [c_uint64])
native_window_get_id = function("native_window_get_id", c_uint, [c_uint64])
native_window_get_native_number = function("native_window_get_native_number", c_longlong, [c_uint64])
native_window_get_content_view = function("native_window_get_content_view", c_uint64, [c_uint64])
native_window_capture_content_image = function("native_window_capture_content_image", c_uint64, [c_uint64])
native_window_focus = function("native_window_focus", None, [c_uint64])
native_window_blur = function("native_window_blur", None, [c_uint64])
native_window_is_focused = function("native_window_is_focused", c_bool, [c_uint64])
native_window_is_key_window = function("native_window_is_key_window", c_bool, [c_uint64])
native_window_is_key_window_supported = function("native_window_is_key_window_supported", c_bool, [])
native_window_is_main_window = function("native_window_is_main_window", c_bool, [c_uint64])
native_window_is_main_window_supported = function("native_window_is_main_window_supported", c_bool, [])
native_window_get_current_modifiers = function("native_window_get_current_modifiers", c_uint, [c_uint64])
native_window_is_caps_lock_on = function("native_window_is_caps_lock_on", c_bool, [c_uint64])
native_window_save_focus = function("native_window_save_focus", c_uint, [c_uint64])
native_window_clear_focus = function("native_window_clear_focus", None, [c_uint64])
native_window_restore_focus = function("native_window_restore_focus", c_bool, [c_uint64, c_uint])
native_window_discard_saved_focus = function("native_window_discard_saved_focus", c_bool, [c_uint64, c_uint])
native_window_is_text_composing = function("native_window_is_text_composing", c_bool, [c_uint64])
native_window_show = function("native_window_show", None, [c_uint64])
native_window_show_inactive = function("native_window_show_inactive", None, [c_uint64])
native_window_hide = function("native_window_hide", None, [c_uint64])
native_window_is_visible = function("native_window_is_visible", c_bool, [c_uint64])
native_window_get_occlusion_state = function("native_window_get_occlusion_state", c_int, [c_uint64])
native_window_is_occlusion_state_supported = function("native_window_is_occlusion_state_supported", c_bool, [])
native_window_maximize = function("native_window_maximize", None, [c_uint64])
native_window_set_maximized_vertically = function("native_window_set_maximized_vertically", c_bool, [c_uint64, c_bool])
native_window_is_maximized_vertically = function("native_window_is_maximized_vertically", c_bool, [c_uint64])
native_window_is_vertical_maximize_supported = function("native_window_is_vertical_maximize_supported", c_bool, [])
native_window_dock = function("native_window_dock", c_bool, [c_uint64, c_int, c_double])
native_window_undock = function("native_window_undock", c_bool, [c_uint64])
native_window_get_dock_side = function("native_window_get_dock_side", c_int, [c_uint64])
native_window_is_docking_supported = function("native_window_is_docking_supported", c_bool, [])
native_window_unmaximize = function("native_window_unmaximize", None, [c_uint64])
native_window_is_maximized = function("native_window_is_maximized", c_bool, [c_uint64])
native_window_minimize = function("native_window_minimize", None, [c_uint64])
native_window_restore = function("native_window_restore", None, [c_uint64])
native_window_is_minimized = function("native_window_is_minimized", c_bool, [c_uint64])
native_window_set_full_screen = function("native_window_set_full_screen", None, [c_uint64, c_bool])
native_window_is_full_screen = function("native_window_is_full_screen", c_bool, [c_uint64])
native_window_set_bounds = function("native_window_set_bounds", None, [c_uint64, native_rectangle_t])
native_window_animate_bounds = function("native_window_animate_bounds", c_bool, [c_uint64, native_rectangle_t])
native_window_is_bounds_animation_supported = function("native_window_is_bounds_animation_supported", c_bool, [])
native_window_get_bounds = function("native_window_get_bounds", native_rectangle_t, [c_uint64])
native_window_set_content_bounds = function("native_window_set_content_bounds", None, [c_uint64, native_rectangle_t])
native_window_get_content_bounds = function("native_window_get_content_bounds", native_rectangle_t, [c_uint64])
native_window_client_to_screen = function("native_window_client_to_screen", native_point_t, [c_uint64, native_point_t])
native_window_screen_to_client = function("native_window_screen_to_client", native_point_t, [c_uint64, native_point_t])
native_window_client_rect_to_screen = function("native_window_client_rect_to_screen", native_rectangle_t, [c_uint64, native_rectangle_t])
native_window_screen_rect_to_client = function("native_window_screen_rect_to_client", native_rectangle_t, [c_uint64, native_rectangle_t])
native_window_get_frame_insets = function("native_window_get_frame_insets", native_edge_insets_t, [c_uint64])
native_window_get_scale_factor = function("native_window_get_scale_factor", c_double, [c_uint64])
native_window_set_size = function("native_window_set_size", None, [c_uint64, native_size_t, c_bool])
native_window_get_size = function("native_window_get_size", native_size_t, [c_uint64])
native_window_set_content_size = function("native_window_set_content_size", None, [c_uint64, native_size_t])
native_window_get_content_size = function("native_window_get_content_size", native_size_t, [c_uint64])
native_window_set_minimum_size = function("native_window_set_minimum_size", None, [c_uint64, native_size_t])
native_window_get_minimum_size = function("native_window_get_minimum_size", native_size_t, [c_uint64])
native_window_set_maximum_size = function("native_window_set_maximum_size", None, [c_uint64, native_size_t])
native_window_get_maximum_size = function("native_window_get_maximum_size", native_size_t, [c_uint64])
native_window_set_aspect_ratio = function("native_window_set_aspect_ratio", None, [c_uint64, c_double])
native_window_get_aspect_ratio = function("native_window_get_aspect_ratio", c_double, [c_uint64])
native_window_set_resizable = function("native_window_set_resizable", None, [c_uint64, c_bool])
native_window_is_resizable = function("native_window_is_resizable", c_bool, [c_uint64])
native_window_set_movable = function("native_window_set_movable", None, [c_uint64, c_bool])
native_window_is_movable = function("native_window_is_movable", c_bool, [c_uint64])
native_window_set_minimizable = function("native_window_set_minimizable", None, [c_uint64, c_bool])
native_window_is_minimizable = function("native_window_is_minimizable", c_bool, [c_uint64])
native_window_set_maximizable = function("native_window_set_maximizable", None, [c_uint64, c_bool])
native_window_is_maximizable = function("native_window_is_maximizable", c_bool, [c_uint64])
native_window_set_full_screenable = function("native_window_set_full_screenable", None, [c_uint64, c_bool])
native_window_is_full_screenable = function("native_window_is_full_screenable", c_bool, [c_uint64])
native_window_set_closable = function("native_window_set_closable", None, [c_uint64, c_bool])
native_window_is_closable = function("native_window_is_closable", c_bool, [c_uint64])
native_window_set_window_control_buttons_visible = function("native_window_set_window_control_buttons_visible", None, [c_uint64, c_bool])
native_window_is_window_control_buttons_visible = function("native_window_is_window_control_buttons_visible", c_bool, [c_uint64])
native_window_set_always_on_top = function("native_window_set_always_on_top", None, [c_uint64, c_bool])
native_window_is_always_on_top = function("native_window_is_always_on_top", c_bool, [c_uint64])
native_window_set_level = function("native_window_set_level", c_bool, [c_uint64, c_int])
native_window_get_level = function("native_window_get_level", c_int, [c_uint64])
native_window_set_always_on_bottom = function("native_window_set_always_on_bottom", None, [c_uint64, c_bool])
native_window_is_always_on_bottom = function("native_window_is_always_on_bottom", c_bool, [c_uint64])
native_window_set_parent_window = function("native_window_set_parent_window", c_bool, [c_uint64, c_uint64])
native_window_get_parent_window = function("native_window_get_parent_window", c_uint64, [c_uint64])
native_window_set_non_activating = function("native_window_set_non_activating", None, [c_uint64, c_bool])
native_window_is_non_activating = function("native_window_is_non_activating", c_bool, [c_uint64])
native_window_set_light_dismiss = function("native_window_set_light_dismiss", c_bool, [c_uint64, c_bool])
native_window_is_light_dismiss = function("native_window_is_light_dismiss", c_bool, [c_uint64])
native_window_set_popup_window = function("native_window_set_popup_window", c_bool, [c_uint64, c_uint64, native_popup_window_options_t])
native_window_is_popup_window = function("native_window_is_popup_window", c_bool, [c_uint64])
native_window_get_popup_window_options = function("native_window_get_popup_window_options", native_popup_window_options_t, [c_uint64])
native_window_set_position = function("native_window_set_position", None, [c_uint64, native_point_t])
native_window_get_position = function("native_window_get_position", native_point_t, [c_uint64])
native_window_is_positioning_supported = function("native_window_is_positioning_supported", c_bool, [])
native_window_center = function("native_window_center", None, [c_uint64])
native_window_center_on_active_display = function("native_window_center_on_active_display", None, [c_uint64])
native_window_set_title = function("native_window_set_title", None, [c_uint64, c_char_p])
native_window_get_title = function("native_window_get_title", c_void_p, [c_uint64])
native_window_set_title_bar_colors = function("native_window_set_title_bar_colors", c_bool, [c_uint64, native_color_t, native_color_t])
native_window_reset_title_bar_colors = function("native_window_reset_title_bar_colors", c_bool, [c_uint64])
native_window_set_frameless = function("native_window_set_frameless", c_bool, [c_uint64, c_bool])
native_window_is_frameless = function("native_window_is_frameless", c_bool, [c_uint64])
native_window_set_title_bar_style = function("native_window_set_title_bar_style", None, [c_uint64, c_int])
native_window_get_title_bar_style = function("native_window_get_title_bar_style", c_int, [c_uint64])
native_window_set_corner_preference = function("native_window_set_corner_preference", c_bool, [c_uint64, c_int])
native_window_get_corner_preference = function("native_window_get_corner_preference", c_int, [c_uint64])
native_window_is_corner_preference_supported = function("native_window_is_corner_preference_supported", c_bool, [])
native_window_set_corner_radius = function("native_window_set_corner_radius", c_bool, [c_uint64, c_double])
native_window_get_corner_radius = function("native_window_get_corner_radius", c_double, [c_uint64])
native_window_has_attached_sheet = function("native_window_has_attached_sheet", c_bool, [c_uint64])
native_window_set_accessibility_title = function("native_window_set_accessibility_title", None, [c_uint64, c_char_p])
native_window_get_accessibility_title = function("native_window_get_accessibility_title", c_void_p, [c_uint64])
native_window_set_close_button_accessibility_identifier = function("native_window_set_close_button_accessibility_identifier", None, [c_uint64, c_char_p])
native_window_get_close_button_accessibility_identifier = function("native_window_get_close_button_accessibility_identifier", c_void_p, [c_uint64])
native_window_set_content_under_title_bar = function("native_window_set_content_under_title_bar", c_bool, [c_uint64, c_bool])
native_window_is_content_under_title_bar = function("native_window_is_content_under_title_bar", c_bool, [c_uint64])
native_window_is_content_under_title_bar_supported = function("native_window_is_content_under_title_bar_supported", c_bool, [])
native_window_set_content_protection = function("native_window_set_content_protection", c_bool, [c_uint64, c_bool])
native_window_is_content_protected = function("native_window_is_content_protected", c_bool, [c_uint64])
native_window_is_content_protection_supported = function("native_window_is_content_protection_supported", c_bool, [])
native_window_set_has_shadow = function("native_window_set_has_shadow", None, [c_uint64, c_bool])
native_window_has_shadow = function("native_window_has_shadow", c_bool, [c_uint64])
native_window_set_custom_shadow = function("native_window_set_custom_shadow", c_bool, [c_uint64, c_uint64])
native_window_get_custom_shadow = function("native_window_get_custom_shadow", c_uint64, [c_uint64])
native_window_set_opacity = function("native_window_set_opacity", None, [c_uint64, c_float])
native_window_get_opacity = function("native_window_get_opacity", c_float, [c_uint64])
native_window_set_visual_effect = function("native_window_set_visual_effect", c_bool, [c_uint64, c_int])
native_window_get_visual_effect = function("native_window_get_visual_effect", c_int, [c_uint64])
native_window_is_visual_effect_supported = function("native_window_is_visual_effect_supported", c_bool, [c_int])
native_window_set_brightness = function("native_window_set_brightness", c_bool, [c_uint64, c_int])
native_window_get_brightness = function("native_window_get_brightness", c_int, [c_uint64])
native_window_is_brightness_supported = function("native_window_is_brightness_supported", c_bool, [])
native_window_is_status_bar_window = function("native_window_is_status_bar_window", c_bool, [c_uint64])
native_window_set_shape = function("native_window_set_shape", c_bool, [c_uint64, c_uint64])
native_window_is_shaped = function("native_window_is_shaped", c_bool, [c_uint64])
native_window_is_shape_supported = function("native_window_is_shape_supported", c_bool, [])
native_window_set_input_shape = function("native_window_set_input_shape", c_bool, [c_uint64, c_uint64])
native_window_is_input_shaped = function("native_window_is_input_shaped", c_bool, [c_uint64])
native_window_is_input_shape_supported = function("native_window_is_input_shape_supported", c_bool, [])
native_window_set_background_color = function("native_window_set_background_color", None, [c_uint64, native_color_t])
native_window_get_background_color = function("native_window_get_background_color", native_color_t, [c_uint64])
native_window_set_visible_on_all_workspaces = function("native_window_set_visible_on_all_workspaces", None, [c_uint64, c_bool])
native_window_is_visible_on_all_workspaces = function("native_window_is_visible_on_all_workspaces", c_bool, [c_uint64])
native_window_set_visible_on_full_screen = function("native_window_set_visible_on_full_screen", c_bool, [c_uint64, c_bool])
native_window_is_visible_on_full_screen = function("native_window_is_visible_on_full_screen", c_bool, [c_uint64])
native_window_is_visible_on_full_screen_supported = function("native_window_is_visible_on_full_screen_supported", c_bool, [])
native_window_grab_keyboard = function("native_window_grab_keyboard", c_bool, [c_uint64])
native_window_ungrab_keyboard = function("native_window_ungrab_keyboard", c_bool, [c_uint64])
native_window_is_keyboard_grabbed = function("native_window_is_keyboard_grabbed", c_bool, [c_uint64])
native_window_is_keyboard_grab_supported = function("native_window_is_keyboard_grab_supported", c_bool, [])
native_window_set_visible_in_taskbar = function("native_window_set_visible_in_taskbar", None, [c_uint64, c_bool])
native_window_is_visible_in_taskbar = function("native_window_is_visible_in_taskbar", c_bool, [c_uint64])
native_window_get_taskbar = function("native_window_get_taskbar", c_uint64, [c_uint64])
native_window_set_ignore_mouse_events = function("native_window_set_ignore_mouse_events", c_bool, [c_uint64, c_bool, c_bool])
native_window_is_ignore_mouse_events = function("native_window_is_ignore_mouse_events", c_bool, [c_uint64])
native_window_is_mouse_move_forwarding_enabled = function("native_window_is_mouse_move_forwarding_enabled", c_bool, [c_uint64])
native_window_is_mouse_move_forwarding_supported = function("native_window_is_mouse_move_forwarding_supported", c_bool, [])
native_window_set_focusable = function("native_window_set_focusable", None, [c_uint64, c_bool])
native_window_is_focusable = function("native_window_is_focusable", c_bool, [c_uint64])
native_window_show_system_menu = function("native_window_show_system_menu", c_bool, [c_uint64, native_point_t])
native_window_is_system_menu_supported = function("native_window_is_system_menu_supported", c_bool, [])
native_window_set_maximize_button_bounds = function("native_window_set_maximize_button_bounds", c_bool, [c_uint64, native_rectangle_t])
native_window_get_maximize_button_bounds = function("native_window_get_maximize_button_bounds", native_rectangle_t, [c_uint64])
native_window_is_maximize_button_bounds_supported = function("native_window_is_maximize_button_bounds_supported", c_bool, [])
native_window_perform_title_bar_double_click = function("native_window_perform_title_bar_double_click", c_bool, [c_uint64])
native_window_start_dragging = function("native_window_start_dragging", None, [c_uint64])
native_window_start_resizing = function("native_window_start_resizing", None, [c_uint64, c_int])
native_window_get_safe_area_insets = function("native_window_get_safe_area_insets", native_edge_insets_t, [c_uint64])
native_window_get_keyboard_insets = function("native_window_get_keyboard_insets", native_edge_insets_t, [c_uint64])
native_window_set_edge_to_edge = function("native_window_set_edge_to_edge", c_bool, [c_uint64, c_bool])
native_window_is_edge_to_edge = function("native_window_is_edge_to_edge", c_bool, [c_uint64])
native_window_set_system_bar_content_brightness = function("native_window_set_system_bar_content_brightness", c_bool, [c_uint64, c_int])
native_window_get_system_bar_content_brightness = function("native_window_get_system_bar_content_brightness", c_int, [c_uint64])
native_window_set_keep_screen_on = function("native_window_set_keep_screen_on", c_bool, [c_uint64, c_bool])
native_window_is_keep_screen_on = function("native_window_is_keep_screen_on", c_bool, [c_uint64])
native_window_set_preferred_orientation = function("native_window_set_preferred_orientation", c_bool, [c_uint64, c_int])
native_window_get_preferred_orientation = function("native_window_get_preferred_orientation", c_int, [c_uint64])
native_window_set_screen_luminance = function("native_window_set_screen_luminance", c_bool, [c_uint64, c_double])
native_window_get_screen_luminance = function("native_window_get_screen_luminance", c_double, [c_uint64])
native_window_add_listener = function("native_window_add_listener", c_uint64, [c_uint64, native_window_event_callback_t, c_void_p, native_release_user_data_t])
native_window_remove_listener = function("native_window_remove_listener", c_bool, [c_uint64, c_uint64])

# web_auth_session.h

native_web_auth_result_free = function("native_web_auth_result_free", None, [POINTER(native_web_auth_result_t)])
native_web_auth_session_free = function("native_web_auth_session_free", None, [c_uint64])
native_web_auth_session_create = function("native_web_auth_session_create", c_uint64, [c_char_p, c_char_p])
native_web_auth_session_is_supported = function("native_web_auth_session_is_supported", c_bool, [])
native_web_auth_session_is_ephemeral_supported = function("native_web_auth_session_is_ephemeral_supported", c_bool, [])
native_web_auth_session_get_auth_url = function("native_web_auth_session_get_auth_url", c_void_p, [c_uint64])
native_web_auth_session_get_callback_scheme = function("native_web_auth_session_get_callback_scheme", c_void_p, [c_uint64])
native_web_auth_session_set_callback_https_target = function("native_web_auth_session_set_callback_https_target", None, [c_uint64, c_char_p, c_char_p])
native_web_auth_session_get_callback_https_host = function("native_web_auth_session_get_callback_https_host", c_void_p, [c_uint64])
native_web_auth_session_get_callback_https_path = function("native_web_auth_session_get_callback_https_path", c_void_p, [c_uint64])
native_web_auth_session_set_prefers_ephemeral = function("native_web_auth_session_set_prefers_ephemeral", None, [c_uint64, c_bool])
native_web_auth_session_prefers_ephemeral = function("native_web_auth_session_prefers_ephemeral", c_bool, [c_uint64])
native_web_auth_session_set_parent_window = function("native_web_auth_session_set_parent_window", None, [c_uint64, c_uint64])
native_web_auth_session_get_parent_window = function("native_web_auth_session_get_parent_window", c_uint64, [c_uint64])
native_web_auth_session_is_active = function("native_web_auth_session_is_active", c_bool, [c_uint64])
native_web_auth_session_start = function("native_web_auth_session_start", c_bool, [c_uint64, native_callback_web_auth_result_payload_t, c_void_p, native_release_user_data_t])
native_web_auth_session_cancel = function("native_web_auth_session_cancel", None, [c_uint64])

# window_manager.h

native_window_manager_get = function("native_window_manager_get", c_uint64, [c_uint])
native_window_manager_get_all = function("native_window_manager_get_all", native_window_list_t, [])
native_window_manager_get_current = function("native_window_manager_get_current", c_uint64, [])
native_window_manager_get_focused = function("native_window_manager_get_focused", c_uint64, [])
native_window_manager_get_key_window = function("native_window_manager_get_key_window", c_uint64, [])
native_window_manager_get_main_window = function("native_window_manager_get_main_window", c_uint64, [])
native_window_manager_get_window_at_point = function("native_window_manager_get_window_at_point", c_uint64, [native_point_t, c_uint])
native_window_manager_set_will_show_hook = function("native_window_manager_set_will_show_hook", None, [native_uint_callback_t, c_void_p, native_release_user_data_t])
native_window_manager_set_will_hide_hook = function("native_window_manager_set_will_hide_hook", None, [native_uint_callback_t, c_void_p, native_release_user_data_t])
native_window_manager_has_will_show_hook = function("native_window_manager_has_will_show_hook", c_bool, [])
native_window_manager_has_will_hide_hook = function("native_window_manager_has_will_hide_hook", c_bool, [])
native_window_manager_handle_will_show = function("native_window_manager_handle_will_show", None, [c_uint])
native_window_manager_handle_will_hide = function("native_window_manager_handle_will_hide", None, [c_uint])
native_window_manager_call_original_show = function("native_window_manager_call_original_show", c_bool, [c_uint])
native_window_manager_call_original_hide = function("native_window_manager_call_original_hide", c_bool, [c_uint])
native_window_manager_add_listener = function("native_window_manager_add_listener", c_uint64, [native_window_event_callback_t, c_void_p, native_release_user_data_t])
native_window_manager_remove_listener = function("native_window_manager_remove_listener", c_bool, [c_uint64])

# window_drag_session.h

native_window_drag_session_free = function("native_window_drag_session_free", None, [c_uint64])
native_window_drag_session_create = function("native_window_drag_session_create", c_uint64, [])
native_window_drag_session_is_recommended_for_captured_gesture = function("native_window_drag_session_is_recommended_for_captured_gesture", c_bool, [])
native_window_drag_session_get_resize_handle_bounds = function("native_window_drag_session_get_resize_handle_bounds", native_rectangle_t, [native_size_t, c_double, c_int])
native_window_drag_session_has_reached_drag_threshold = function("native_window_drag_session_has_reached_drag_threshold", c_bool, [native_point_t])
native_window_drag_session_start = function("native_window_drag_session_start", c_bool, [c_uint64, c_uint64, native_point_t])
native_window_drag_session_cancel = function("native_window_drag_session_cancel", None, [c_uint64])
native_window_drag_session_is_active = function("native_window_drag_session_is_active", c_bool, [c_uint64])
native_window_drag_session_get_window_id = function("native_window_drag_session_get_window_id", c_uint, [c_uint64])
native_window_drag_session_get_anchor = function("native_window_drag_session_get_anchor", native_point_t, [c_uint64])
native_window_drag_session_add_listener = function("native_window_drag_session_add_listener", c_uint64, [c_uint64, native_window_drag_event_callback_t, c_void_p, native_release_user_data_t])
native_window_drag_session_remove_listener = function("native_window_drag_session_remove_listener", c_bool, [c_uint64, c_uint64])

# drag_source.h

native_drag_source_free = function("native_drag_source_free", None, [c_uint64])
native_drag_source_create = function("native_drag_source_create", c_uint64, [])
native_drag_source_is_supported = function("native_drag_source_is_supported", c_bool, [])
native_drag_source_is_position_supported = function("native_drag_source_is_position_supported", c_bool, [])
native_drag_source_is_operation_selection_supported = function("native_drag_source_is_operation_selection_supported", c_bool, [])
native_drag_source_set_file_paths = function("native_drag_source_set_file_paths", None, [c_uint64, native_string_list_t])
native_drag_source_get_file_paths = function("native_drag_source_get_file_paths", native_string_list_t, [c_uint64])
native_drag_source_set_text = function("native_drag_source_set_text", None, [c_uint64, c_char_p])
native_drag_source_get_text = function("native_drag_source_get_text", c_void_p, [c_uint64])
native_drag_source_set_image = function("native_drag_source_set_image", None, [c_uint64, c_uint64])
native_drag_source_get_image = function("native_drag_source_get_image", c_uint64, [c_uint64])
native_drag_source_set_drag_operation = function("native_drag_source_set_drag_operation", None, [c_uint64, c_int])
native_drag_source_get_drag_operation = function("native_drag_source_get_drag_operation", c_int, [c_uint64])
native_drag_source_start_dragging = function("native_drag_source_start_dragging", c_bool, [c_uint64, c_uint64])
native_drag_source_is_dragging = function("native_drag_source_is_dragging", c_bool, [c_uint64])
native_drag_source_add_listener = function("native_drag_source_add_listener", c_uint64, [c_uint64, native_drag_source_event_callback_t, c_void_p, native_release_user_data_t])
native_drag_source_remove_listener = function("native_drag_source_remove_listener", c_bool, [c_uint64, c_uint64])

# drop_target.h

native_drop_target_free = function("native_drop_target_free", None, [c_uint64])
native_drop_target_create = function("native_drop_target_create", c_uint64, [c_uint64])
native_drop_target_is_supported = function("native_drop_target_is_supported", c_bool, [])
native_drop_target_get_window_id = function("native_drop_target_get_window_id", c_uint, [c_uint64])
native_drop_target_set_drop_operation = function("native_drop_target_set_drop_operation", None, [c_uint64, c_int])
native_drop_target_get_drop_operation = function("native_drop_target_get_drop_operation", c_int, [c_uint64])
native_drop_target_set_enabled = function("native_drop_target_set_enabled", None, [c_uint64, c_bool])
native_drop_target_is_enabled = function("native_drop_target_is_enabled", c_bool, [c_uint64])
native_drop_target_is_active = function("native_drop_target_is_active", c_bool, [c_uint64])
native_drop_target_release_temporary_files = function("native_drop_target_release_temporary_files", None, [c_uint64])
native_drop_target_add_listener = function("native_drop_target_add_listener", c_uint64, [c_uint64, native_drop_target_event_callback_t, c_void_p, native_release_user_data_t])
native_drop_target_remove_listener = function("native_drop_target_remove_listener", c_bool, [c_uint64, c_uint64])

# positioning_strategy.h

native_popup_layout_result_free = function("native_popup_layout_result_free", None, [POINTER(native_popup_layout_result_t)])
native_positioning_strategy_free = function("native_positioning_strategy_free", None, [c_uint64])
native_positioning_strategy_absolute = function("native_positioning_strategy_absolute", c_uint64, [native_point_t])
native_positioning_strategy_cursor_position = function("native_positioning_strategy_cursor_position", c_uint64, [])
native_positioning_strategy_relative_with_rect_and_offset = function("native_positioning_strategy_relative_with_rect_and_offset", c_uint64, [native_rectangle_t, native_point_t])
native_positioning_strategy_relative_with_window_and_offset = function("native_positioning_strategy_relative_with_window_and_offset", c_uint64, [c_uint64, native_point_t])
native_positioning_strategy_compute_anchored_popup_layout = function("native_positioning_strategy_compute_anchored_popup_layout", native_popup_layout_result_t, [native_rectangle_t, native_size_t, c_int, native_rectangle_t, c_double, c_double])
native_positioning_strategy_get_type = function("native_positioning_strategy_get_type", c_int, [c_uint64])
native_positioning_strategy_get_absolute_position = function("native_positioning_strategy_get_absolute_position", native_point_t, [c_uint64])
native_positioning_strategy_get_relative_rectangle = function("native_positioning_strategy_get_relative_rectangle", native_rectangle_t, [c_uint64])
native_positioning_strategy_get_relative_offset = function("native_positioning_strategy_get_relative_offset", native_point_t, [c_uint64])
native_positioning_strategy_get_relative_window = function("native_positioning_strategy_get_relative_window", c_uint64, [c_uint64])

# menu.h

native_menu_item_list_free = function("native_menu_item_list_free", None, [POINTER(native_menu_item_list_t)])
native_menu_item_list_release = function("native_menu_item_list_release", None, [POINTER(native_menu_item_list_t)])
native_menu_item_free = function("native_menu_item_free", None, [c_uint64])
native_menu_item_get_native_object = function("native_menu_item_get_native_object", c_void_p, [c_uint64])
native_menu_item_create_with_label_and_type = function("native_menu_item_create_with_label_and_type", c_uint64, [c_char_p, c_int])
native_menu_item_create_with_native_item = function("native_menu_item_create_with_native_item", c_uint64, [c_void_p])
native_menu_item_get_id = function("native_menu_item_get_id", c_uint, [c_uint64])
native_menu_item_get_type = function("native_menu_item_get_type", c_int, [c_uint64])
native_menu_item_set_label = function("native_menu_item_set_label", None, [c_uint64, c_char_p])
native_menu_item_get_label = function("native_menu_item_get_label", c_void_p, [c_uint64])
native_menu_item_set_icon = function("native_menu_item_set_icon", None, [c_uint64, c_uint64])
native_menu_item_get_icon = function("native_menu_item_get_icon", c_uint64, [c_uint64])
native_menu_item_set_tooltip = function("native_menu_item_set_tooltip", None, [c_uint64, c_char_p])
native_menu_item_get_tooltip = function("native_menu_item_get_tooltip", c_void_p, [c_uint64])
native_menu_item_set_accelerator = function("native_menu_item_set_accelerator", None, [c_uint64, POINTER(native_keyboard_accelerator_t)])
native_menu_item_get_accelerator = function("native_menu_item_get_accelerator", native_keyboard_accelerator_t, [c_uint64])
native_menu_item_set_enabled = function("native_menu_item_set_enabled", None, [c_uint64, c_bool])
native_menu_item_is_enabled = function("native_menu_item_is_enabled", c_bool, [c_uint64])
native_menu_item_set_role = function("native_menu_item_set_role", c_bool, [c_uint64, c_int])
native_menu_item_get_role = function("native_menu_item_get_role", c_int, [c_uint64])
native_menu_item_set_state = function("native_menu_item_set_state", None, [c_uint64, c_int])
native_menu_item_get_state = function("native_menu_item_get_state", c_int, [c_uint64])
native_menu_item_set_radio_group = function("native_menu_item_set_radio_group", None, [c_uint64, c_int])
native_menu_item_get_radio_group = function("native_menu_item_get_radio_group", c_int, [c_uint64])
native_menu_item_set_submenu = function("native_menu_item_set_submenu", None, [c_uint64, c_uint64])
native_menu_item_get_submenu = function("native_menu_item_get_submenu", c_uint64, [c_uint64])
native_menu_item_add_listener = function("native_menu_item_add_listener", c_uint64, [c_uint64, native_menu_event_callback_t, c_void_p, native_release_user_data_t])
native_menu_item_remove_listener = function("native_menu_item_remove_listener", c_bool, [c_uint64, c_uint64])
native_menu_free = function("native_menu_free", None, [c_uint64])
native_menu_get_native_object = function("native_menu_get_native_object", c_void_p, [c_uint64])
native_menu_create = function("native_menu_create", c_uint64, [])
native_menu_create_with_native_menu = function("native_menu_create_with_native_menu", c_uint64, [c_void_p])
native_menu_get_id = function("native_menu_get_id", c_uint, [c_uint64])
native_menu_set_backend = function("native_menu_set_backend", c_bool, [c_uint64, c_int])
native_menu_get_backend = function("native_menu_get_backend", c_int, [c_uint64])
native_menu_is_backend_supported = function("native_menu_is_backend_supported", c_bool, [c_int])
native_menu_add_item = function("native_menu_add_item", None, [c_uint64, c_uint64])
native_menu_insert_item = function("native_menu_insert_item", None, [c_uint64, c_ulong, c_uint64])
native_menu_remove_item = function("native_menu_remove_item", c_bool, [c_uint64, c_uint64])
native_menu_remove_item_by_id = function("native_menu_remove_item_by_id", c_bool, [c_uint64, c_uint])
native_menu_remove_item_at = function("native_menu_remove_item_at", c_bool, [c_uint64, c_ulong])
native_menu_clear = function("native_menu_clear", None, [c_uint64])
native_menu_add_separator = function("native_menu_add_separator", None, [c_uint64])
native_menu_insert_separator = function("native_menu_insert_separator", None, [c_uint64, c_ulong])
native_menu_get_item_count = function("native_menu_get_item_count", c_ulong, [c_uint64])
native_menu_get_item_at = function("native_menu_get_item_at", c_uint64, [c_uint64, c_ulong])
native_menu_get_item_by_id = function("native_menu_get_item_by_id", c_uint64, [c_uint64, c_uint])
native_menu_get_all_items = function("native_menu_get_all_items", native_menu_item_list_t, [c_uint64])
native_menu_open = function("native_menu_open", c_bool, [c_uint64, c_uint64, c_int])
native_menu_close = function("native_menu_close", c_bool, [c_uint64])
native_menu_add_listener = function("native_menu_add_listener", c_uint64, [c_uint64, native_menu_event_callback_t, c_void_p, native_release_user_data_t])
native_menu_remove_listener = function("native_menu_remove_listener", c_bool, [c_uint64, c_uint64])

# tray_icon.h

native_tray_icon_list_free = function("native_tray_icon_list_free", None, [POINTER(native_tray_icon_list_t)])
native_tray_icon_list_release = function("native_tray_icon_list_release", None, [POINTER(native_tray_icon_list_t)])
native_tray_icon_free = function("native_tray_icon_free", None, [c_uint64])
native_tray_icon_get_native_object = function("native_tray_icon_get_native_object", c_void_p, [c_uint64])
native_tray_icon_create = function("native_tray_icon_create", c_uint64, [])
native_tray_icon_create_with_identifier = function("native_tray_icon_create_with_identifier", c_uint64, [c_char_p])
native_tray_icon_create_with_tray = function("native_tray_icon_create_with_tray", c_uint64, [c_void_p])
native_tray_icon_get_id = function("native_tray_icon_get_id", c_uint, [c_uint64])
native_tray_icon_get_identifier = function("native_tray_icon_get_identifier", c_void_p, [c_uint64])
native_tray_icon_set_icon = function("native_tray_icon_set_icon", None, [c_uint64, c_uint64])
native_tray_icon_get_icon = function("native_tray_icon_get_icon", c_uint64, [c_uint64])
native_tray_icon_set_icon_template = function("native_tray_icon_set_icon_template", None, [c_uint64, c_bool])
native_tray_icon_is_icon_template = function("native_tray_icon_is_icon_template", c_bool, [c_uint64])
native_tray_icon_set_icon_size = function("native_tray_icon_set_icon_size", None, [c_uint64, native_size_t])
native_tray_icon_get_icon_size = function("native_tray_icon_get_icon_size", native_size_t, [c_uint64])
native_tray_icon_set_icon_position = function("native_tray_icon_set_icon_position", None, [c_uint64, c_int])
native_tray_icon_get_icon_position = function("native_tray_icon_get_icon_position", c_int, [c_uint64])
native_tray_icon_set_title = function("native_tray_icon_set_title", None, [c_uint64, c_char_p])
native_tray_icon_get_title = function("native_tray_icon_get_title", c_void_p, [c_uint64])
native_tray_icon_set_tooltip = function("native_tray_icon_set_tooltip", None, [c_uint64, c_char_p])
native_tray_icon_get_tooltip = function("native_tray_icon_get_tooltip", c_void_p, [c_uint64])
native_tray_icon_set_content_view = function("native_tray_icon_set_content_view", None, [c_uint64, c_uint64])
native_tray_icon_get_content_view = function("native_tray_icon_get_content_view", c_uint64, [c_uint64])
native_tray_icon_set_context_menu = function("native_tray_icon_set_context_menu", None, [c_uint64, c_uint64])
native_tray_icon_get_context_menu = function("native_tray_icon_get_context_menu", c_uint64, [c_uint64])
native_tray_icon_set_context_menu_trigger = function("native_tray_icon_set_context_menu_trigger", None, [c_uint64, c_int])
native_tray_icon_get_context_menu_trigger = function("native_tray_icon_get_context_menu_trigger", c_int, [c_uint64])
native_tray_icon_configure_platform_defaults = function("native_tray_icon_configure_platform_defaults", None, [c_uint64])
native_tray_icon_get_bounds = function("native_tray_icon_get_bounds", native_rectangle_t, [c_uint64])
native_tray_icon_set_visible = function("native_tray_icon_set_visible", c_bool, [c_uint64, c_bool])
native_tray_icon_is_visible = function("native_tray_icon_is_visible", c_bool, [c_uint64])
native_tray_icon_open_context_menu = function("native_tray_icon_open_context_menu", c_bool, [c_uint64])
native_tray_icon_close_context_menu = function("native_tray_icon_close_context_menu", c_bool, [c_uint64])
native_tray_icon_add_listener = function("native_tray_icon_add_listener", c_uint64, [c_uint64, native_tray_icon_event_callback_t, c_void_p, native_release_user_data_t])
native_tray_icon_remove_listener = function("native_tray_icon_remove_listener", c_bool, [c_uint64, c_uint64])

# tray_manager.h

native_tray_manager_is_supported = function("native_tray_manager_is_supported", c_bool, [])
native_tray_manager_get = function("native_tray_manager_get", c_uint64, [c_uint])
native_tray_manager_get_all = function("native_tray_manager_get_all", native_tray_icon_list_t, [])

# shortcut.h

native_shortcut_options_free = function("native_shortcut_options_free", None, [POINTER(native_shortcut_options_t)])
native_shortcut_list_free = function("native_shortcut_list_free", None, [POINTER(native_shortcut_list_t)])
native_shortcut_list_release = function("native_shortcut_list_release", None, [POINTER(native_shortcut_list_t)])
native_shortcut_free = function("native_shortcut_free", None, [c_uint64])
native_shortcut_create_with_id_and_options = function("native_shortcut_create_with_id_and_options", c_uint64, [c_uint, native_shortcut_options_t])
native_shortcut_create_with_id_and_accelerator_and_callback = function("native_shortcut_create_with_id_and_accelerator_and_callback", c_uint64, [c_uint, c_char_p, native_void_callback_t, c_void_p, native_release_user_data_t])
native_shortcut_get_id = function("native_shortcut_get_id", c_uint, [c_uint64])
native_shortcut_get_accelerator = function("native_shortcut_get_accelerator", c_void_p, [c_uint64])
native_shortcut_get_registration_key = function("native_shortcut_get_registration_key", c_void_p, [c_uint64])
native_shortcut_get_trigger_description = function("native_shortcut_get_trigger_description", c_void_p, [c_uint64])
native_shortcut_get_description = function("native_shortcut_get_description", c_void_p, [c_uint64])
native_shortcut_set_description = function("native_shortcut_set_description", None, [c_uint64, c_char_p])
native_shortcut_get_scope = function("native_shortcut_get_scope", c_int, [c_uint64])
native_shortcut_set_enabled = function("native_shortcut_set_enabled", None, [c_uint64, c_bool])
native_shortcut_is_enabled = function("native_shortcut_is_enabled", c_bool, [c_uint64])
native_shortcut_invoke = function("native_shortcut_invoke", None, [c_uint64])
native_shortcut_set_callback = function("native_shortcut_set_callback", None, [c_uint64, native_void_callback_t, c_void_p, native_release_user_data_t])

# shortcut_manager.h

native_shortcut_manager_is_supported = function("native_shortcut_manager_is_supported", c_bool, [])
native_shortcut_manager_register_with_accelerator_and_callback = function("native_shortcut_manager_register_with_accelerator_and_callback", c_uint64, [c_char_p, native_void_callback_t, c_void_p, native_release_user_data_t])
native_shortcut_manager_register_with_options = function("native_shortcut_manager_register_with_options", c_uint64, [native_shortcut_options_t])
native_shortcut_manager_request_registration = function("native_shortcut_manager_request_registration", c_uint, [native_shortcut_options_t, c_char_p])
native_shortcut_manager_cancel_registration = function("native_shortcut_manager_cancel_registration", c_bool, [c_uint])
native_shortcut_manager_cancel_pending_registrations = function("native_shortcut_manager_cancel_pending_registrations", c_ulong, [c_char_p])
native_shortcut_manager_is_registration_pending = function("native_shortcut_manager_is_registration_pending", c_bool, [c_uint])
native_shortcut_manager_unregister_with_id = function("native_shortcut_manager_unregister_with_id", c_bool, [c_uint])
native_shortcut_manager_unregister_with_accelerator = function("native_shortcut_manager_unregister_with_accelerator", c_bool, [c_char_p])
native_shortcut_manager_unregister_all = function("native_shortcut_manager_unregister_all", c_int, [])
native_shortcut_manager_get_with_id = function("native_shortcut_manager_get_with_id", c_uint64, [c_uint])
native_shortcut_manager_get_with_accelerator = function("native_shortcut_manager_get_with_accelerator", c_uint64, [c_char_p])
native_shortcut_manager_get_all = function("native_shortcut_manager_get_all", native_shortcut_list_t, [])
native_shortcut_manager_get_by_scope = function("native_shortcut_manager_get_by_scope", native_shortcut_list_t, [c_int])
native_shortcut_manager_is_available = function("native_shortcut_manager_is_available", c_bool, [c_char_p])
native_shortcut_manager_is_valid_accelerator = function("native_shortcut_manager_is_valid_accelerator", c_bool, [c_char_p])
native_shortcut_manager_set_enabled = function("native_shortcut_manager_set_enabled", None, [c_bool])
native_shortcut_manager_is_enabled = function("native_shortcut_manager_is_enabled", c_bool, [])
native_shortcut_manager_emit_shortcut_activated = function("native_shortcut_manager_emit_shortcut_activated", None, [c_uint, c_char_p])
native_shortcut_manager_add_listener = function("native_shortcut_manager_add_listener", c_uint64, [native_shortcut_event_callback_t, c_void_p, native_release_user_data_t])
native_shortcut_manager_remove_listener = function("native_shortcut_manager_remove_listener", c_bool, [c_uint64])

# keyboard_monitor.h

native_keyboard_monitor_free = function("native_keyboard_monitor_free", None, [c_uint64])
native_keyboard_monitor_create = function("native_keyboard_monitor_create", c_uint64, [])
native_keyboard_monitor_start = function("native_keyboard_monitor_start", None, [c_uint64])
native_keyboard_monitor_stop = function("native_keyboard_monitor_stop", None, [c_uint64])
native_keyboard_monitor_is_monitoring = function("native_keyboard_monitor_is_monitoring", c_bool, [c_uint64])
native_keyboard_monitor_add_listener = function("native_keyboard_monitor_add_listener", c_uint64, [c_uint64, native_keyboard_event_callback_t, c_void_p, native_release_user_data_t])
native_keyboard_monitor_remove_listener = function("native_keyboard_monitor_remove_listener", c_bool, [c_uint64, c_uint64])

# application.h

native_application_metadata_free = function("native_application_metadata_free", None, [POINTER(native_application_metadata_t)])
native_frontmost_application_free = function("native_frontmost_application_free", None, [POINTER(native_frontmost_application_t)])
native_running_application_list_free = function("native_running_application_list_free", None, [POINTER(native_running_application_list_t)])
native_running_application_list_release = function("native_running_application_list_release", None, [POINTER(native_running_application_list_t)])
native_running_application_free = function("native_running_application_free", None, [c_uint64])
native_running_application_get_process_id = function("native_running_application_get_process_id", c_ulong, [c_uint64])
native_running_application_get_identifier = function("native_running_application_get_identifier", c_void_p, [c_uint64])
native_running_application_get_name = function("native_running_application_get_name", c_void_p, [c_uint64])
native_running_application_get_icon = function("native_running_application_get_icon", c_uint64, [c_uint64])
native_running_application_is_frontmost = function("native_running_application_is_frontmost", c_bool, [c_uint64])
native_application_get_environment_value = function("native_application_get_environment_value", c_void_p, [c_char_p])
native_application_set_identifier = function("native_application_set_identifier", c_bool, [c_char_p])
native_application_get_identifier = function("native_application_get_identifier", c_void_p, [])
native_application_run = function("native_application_run", c_int, [])
native_application_run_with_window = function("native_application_run_with_window", c_int, [c_uint64])
native_application_quit = function("native_application_quit", None, [c_int])
native_application_is_running = function("native_application_is_running", c_bool, [])
native_application_is_single_instance = function("native_application_is_single_instance", c_bool, [])
native_application_request_single_instance_lock = function("native_application_request_single_instance_lock", c_bool, [c_char_p, native_string_list_t])
native_application_has_single_instance_lock = function("native_application_has_single_instance_lock", c_bool, [])
native_application_release_single_instance_lock = function("native_application_release_single_instance_lock", None, [])
native_application_show = function("native_application_show", c_bool, [])
native_application_hide = function("native_application_hide", c_bool, [])
native_application_is_visible = function("native_application_is_visible", c_bool, [])
native_application_set_icon = function("native_application_set_icon", c_bool, [c_char_p])
native_application_set_icon_image = function("native_application_set_icon_image", c_bool, [c_uint64])
native_application_reset_icon = function("native_application_reset_icon", c_bool, [])
native_application_set_terminate_after_last_window_closed = function("native_application_set_terminate_after_last_window_closed", c_bool, [c_bool])
native_application_should_terminate_after_last_window_closed = function("native_application_should_terminate_after_last_window_closed", c_bool, [])
native_application_is_active = function("native_application_is_active", c_bool, [])
native_application_get_lifecycle_phase = function("native_application_get_lifecycle_phase", c_int, [])
native_application_deactivate = function("native_application_deactivate", c_bool, [])
native_application_set_dock_icon_visible = function("native_application_set_dock_icon_visible", c_bool, [c_bool])
native_application_set_progress_bar = function("native_application_set_progress_bar", c_bool, [c_double])
native_application_set_badge_label = function("native_application_set_badge_label", c_bool, [c_char_p])
native_application_get_badge_label = function("native_application_get_badge_label", c_void_p, [])
native_application_set_brightness = function("native_application_set_brightness", c_bool, [c_int])
native_application_get_system_brightness = function("native_application_get_system_brightness", c_int, [])
native_application_get_system_locale = function("native_application_get_system_locale", c_void_p, [])
native_application_get_preferred_languages = function("native_application_get_preferred_languages", native_string_list_t, [])
native_application_set_menu_bar = function("native_application_set_menu_bar", c_bool, [c_uint64])
native_application_get_primary_window = function("native_application_get_primary_window", c_uint64, [])
native_application_set_primary_window = function("native_application_set_primary_window", None, [c_uint64])
native_application_get_all_windows = function("native_application_get_all_windows", native_window_list_t, [])
native_application_get_frontmost_application = function("native_application_get_frontmost_application", native_frontmost_application_t, [])
native_application_get_running_applications = function("native_application_get_running_applications", native_running_application_list_t, [])
native_application_resolve_app_metadata = function("native_application_resolve_app_metadata", native_application_metadata_t, [c_char_p])
native_application_set_log_level = function("native_application_set_log_level", None, [c_int])
native_application_get_log_level = function("native_application_get_log_level", c_int, [])
native_application_set_log_file = function("native_application_set_log_file", c_bool, [c_char_p])
native_application_get_log_file = function("native_application_get_log_file", c_void_p, [])
native_application_add_listener = function("native_application_add_listener", c_uint64, [native_application_event_callback_t, c_void_p, native_release_user_data_t])
native_application_remove_listener = function("native_application_remove_listener", c_bool, [c_uint64])
