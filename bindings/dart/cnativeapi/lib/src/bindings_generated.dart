// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
// ignore_for_file: always_specify_types, camel_case_types, non_constant_identifier_names, type=lint, unused_import, unused_element, deprecated_member_use_from_same_package
@DefaultAsset('package:cnativeapi/cnativeapi.dart')
library;

import 'dart:ffi';

typedef native_listener_id_t = Uint64;
const int NATIVE_INVALID_LISTENER_ID = 0;
typedef native_release_user_data_t =
    Pointer<NativeFunction<Void Function(Pointer<Void>)>>;
typedef native_event_delivery_t = Uint64;

final class native_bytes_view_t extends Struct {
  external Pointer<Uint8> data;
  @Size()
  external int length;
}

final class native_bytes_t extends Struct {
  external Pointer<Uint8> data;
  @Size()
  external int length;
}

final class native_string_list_t extends Struct {
  external Pointer<Pointer<Char>> items;
  @Long()
  external int count;
}

final class native_string_map_t extends Struct {
  external Pointer<Pointer<Char>> keys;
  external Pointer<Pointer<Char>> values;
  @Long()
  external int count;
}

typedef native_clipboard_read_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<native_clipboard_data_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_read_text_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_read_html_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_read_rtf_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_read_image_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          native_image_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_read_file_paths_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<native_string_list_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_read_format_base64_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_write_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_clipboard_write_text_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_clipboard_scope_read_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<native_clipboard_data_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_scope_read_text_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_scope_read_html_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_scope_read_rtf_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_scope_read_image_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          native_image_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_scope_read_file_paths_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<native_string_list_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_clipboard_scope_read_format_base64_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_clipboard_data_t extends Struct {
  external Pointer<Char> text;
  external Pointer<Char> html;
  external Pointer<Char> rtf;
  @native_image_t()
  external int image;
  external native_string_list_t file_paths;
  @Bool()
  external bool is_concealed;
  @Bool()
  external bool is_local_only;
}

typedef native_clipboard_scope_t = Uint64;
const int NATIVE_INVALID_CLIPBOARD_SCOPE = 0;

enum native_clipboard_event_type_t {
  NATIVE_CLIPBOARD_EVENT_TYPE_CHANGED(0);

  final int value;
  const native_clipboard_event_type_t(this.value);
  static native_clipboard_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_clipboard_event_type_t: $value',
        ),
      );
}

final class native_clipboard_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_clipboard_event_type_t get type =>
      native_clipboard_event_type_t.fromValue(typeAsInt);
  set type(native_clipboard_event_type_t value) => typeAsInt = value.value;
}

typedef native_clipboard_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_clipboard_event_t>, Pointer<Void>)
      >
    >;
typedef native_clipboard_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_clipboard_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_point_t extends Struct {
  @Double()
  external double x;
  @Double()
  external double y;
}

final class native_size_t extends Struct {
  @Double()
  external double width;
  @Double()
  external double height;
}

final class native_rectangle_t extends Struct {
  @Double()
  external double x;
  @Double()
  external double y;
  @Double()
  external double width;
  @Double()
  external double height;
}

final class native_edge_insets_t extends Struct {
  @Double()
  external double top;
  @Double()
  external double right;
  @Double()
  external double bottom;
  @Double()
  external double left;
}

final class native_color_t extends Struct {
  @UnsignedChar()
  external int r;
  @UnsignedChar()
  external int g;
  @UnsignedChar()
  external int b;
  @UnsignedChar()
  external int a;
}

enum native_modifier_key_t {
  NATIVE_MODIFIER_KEY_NONE(0),
  NATIVE_MODIFIER_KEY_SHIFT(1),
  NATIVE_MODIFIER_KEY_CTRL(2),
  NATIVE_MODIFIER_KEY_ALT(4),
  NATIVE_MODIFIER_KEY_META(8),
  NATIVE_MODIFIER_KEY_FN(16),
  NATIVE_MODIFIER_KEY_CAPS_LOCK(32),
  NATIVE_MODIFIER_KEY_NUM_LOCK(64),
  NATIVE_MODIFIER_KEY_SCROLL_LOCK(128);

  final int value;
  const native_modifier_key_t(this.value);
  static native_modifier_key_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_modifier_key_t: $value'),
  );
}

final class native_keyboard_accelerator_t extends Struct {
  @UnsignedInt()
  external int modifiersAsInt;
  native_modifier_key_t get modifiers =>
      native_modifier_key_t.fromValue(modifiersAsInt);
  set modifiers(native_modifier_key_t value) => modifiersAsInt = value.value;
  external Pointer<Char> key;
}

enum native_keyboard_event_type_t {
  NATIVE_KEYBOARD_EVENT_TYPE_KEY_PRESSED(0),
  NATIVE_KEYBOARD_EVENT_TYPE_KEY_RELEASED(1),
  NATIVE_KEYBOARD_EVENT_TYPE_MODIFIER_KEYS_CHANGED(2);

  final int value;
  const native_keyboard_event_type_t(this.value);
  static native_keyboard_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_keyboard_event_type_t: $value',
    ),
  );
}

final class native_keyboard_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_keyboard_event_type_t get type =>
      native_keyboard_event_type_t.fromValue(typeAsInt);
  set type(native_keyboard_event_type_t value) => typeAsInt = value.value;
  @Int()
  external int keycode;
  external _native_keyboard_event_data_t data;
}

final class _native_keyboard_event_data_t extends Union {
  external _native_keyboard_event_modifier_keys_changed_t modifier_keys_changed;
}

final class _native_keyboard_event_modifier_keys_changed_t extends Struct {
  @UnsignedInt()
  external int modifier_keys;
}

typedef native_keyboard_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_keyboard_event_t>, Pointer<Void>)
      >
    >;
typedef native_keyboard_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_keyboard_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_event_decision_t = Uint64;
const int NATIVE_INVALID_EVENT_DECISION = 0;
typedef native_event_request_t = Uint64;
const int NATIVE_INVALID_EVENT_REQUEST = 0;

enum native_placement_t {
  NATIVE_PLACEMENT_TOP(0),
  NATIVE_PLACEMENT_TOP_START(1),
  NATIVE_PLACEMENT_TOP_END(2),
  NATIVE_PLACEMENT_RIGHT(3),
  NATIVE_PLACEMENT_RIGHT_START(4),
  NATIVE_PLACEMENT_RIGHT_END(5),
  NATIVE_PLACEMENT_BOTTOM(6),
  NATIVE_PLACEMENT_BOTTOM_START(7),
  NATIVE_PLACEMENT_BOTTOM_END(8),
  NATIVE_PLACEMENT_LEFT(9),
  NATIVE_PLACEMENT_LEFT_START(10),
  NATIVE_PLACEMENT_LEFT_END(11);

  final int value;
  const native_placement_t(this.value);
  static native_placement_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_placement_t: $value'),
  );
}

enum native_dialog_modality_t {
  NATIVE_DIALOG_MODALITY_NONE(0),
  NATIVE_DIALOG_MODALITY_APPLICATION(1),
  NATIVE_DIALOG_MODALITY_WINDOW(2);

  final int value;
  const native_dialog_modality_t(this.value);
  static native_dialog_modality_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_dialog_modality_t: $value',
    ),
  );
}

enum native_accessibility_preference_state_t {
  NATIVE_ACCESSIBILITY_PREFERENCE_STATE_UNAVAILABLE(0),
  NATIVE_ACCESSIBILITY_PREFERENCE_STATE_DISABLED(1),
  NATIVE_ACCESSIBILITY_PREFERENCE_STATE_ENABLED(2);

  final int value;
  const native_accessibility_preference_state_t(this.value);
  static native_accessibility_preference_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_accessibility_preference_state_t: $value',
        ),
      );
}

enum native_accessibility_announcement_priority_t {
  NATIVE_ACCESSIBILITY_ANNOUNCEMENT_PRIORITY_NORMAL(0),
  NATIVE_ACCESSIBILITY_ANNOUNCEMENT_PRIORITY_HIGH(1);

  final int value;
  const native_accessibility_announcement_priority_t(this.value);
  static native_accessibility_announcement_priority_t fromValue(
    int value,
  ) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_accessibility_announcement_priority_t: $value',
    ),
  );
}

final class native_accessibility_display_preferences_t extends Struct {
  @UnsignedInt()
  external int increase_contrastAsInt;
  native_accessibility_preference_state_t get increase_contrast =>
      native_accessibility_preference_state_t.fromValue(increase_contrastAsInt);
  set increase_contrast(native_accessibility_preference_state_t value) =>
      increase_contrastAsInt = value.value;
  @UnsignedInt()
  external int reduce_transparencyAsInt;
  native_accessibility_preference_state_t get reduce_transparency =>
      native_accessibility_preference_state_t.fromValue(
        reduce_transparencyAsInt,
      );
  set reduce_transparency(native_accessibility_preference_state_t value) =>
      reduce_transparencyAsInt = value.value;
  @UnsignedInt()
  external int reduce_motionAsInt;
  native_accessibility_preference_state_t get reduce_motion =>
      native_accessibility_preference_state_t.fromValue(reduce_motionAsInt);
  set reduce_motion(native_accessibility_preference_state_t value) =>
      reduce_motionAsInt = value.value;
  @Bool()
  external bool has_text_scale;
  @Double()
  external double text_scale;
}

enum native_accessibility_event_type_t {
  NATIVE_ACCESSIBILITY_EVENT_TYPE_DISPLAY_PREFERENCES_CHANGED(0);

  final int value;
  const native_accessibility_event_type_t(this.value);
  static native_accessibility_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_accessibility_event_type_t: $value',
        ),
      );
}

final class native_accessibility_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_accessibility_event_type_t get type =>
      native_accessibility_event_type_t.fromValue(typeAsInt);
  set type(native_accessibility_event_type_t value) => typeAsInt = value.value;
  external _native_accessibility_event_data_t data;
}

final class _native_accessibility_event_data_t extends Union {
  external _native_accessibility_event_display_preferences_changed_t
  display_preferences_changed;
}

final class _native_accessibility_event_display_preferences_changed_t
    extends Struct {
  external native_accessibility_display_preferences_t preferences;
}

typedef native_accessibility_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_accessibility_event_t>, Pointer<Void>)
      >
    >;
typedef native_accessibility_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_accessibility_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_display_id_t = UnsignedInt;

enum native_display_orientation_t {
  NATIVE_DISPLAY_ORIENTATION_PORTRAIT(0),
  NATIVE_DISPLAY_ORIENTATION_LANDSCAPE(90),
  NATIVE_DISPLAY_ORIENTATION_PORTRAIT_FLIPPED(180),
  NATIVE_DISPLAY_ORIENTATION_LANDSCAPE_FLIPPED(270);

  final int value;
  const native_display_orientation_t(this.value);
  static native_display_orientation_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_display_orientation_t: $value',
    ),
  );
}

typedef native_display_t = Uint64;
const int NATIVE_INVALID_DISPLAY = 0;

final class native_display_list_t extends Struct {
  external Pointer<native_display_t> displays;
  @Long()
  external int count;
}

enum native_display_event_type_t {
  NATIVE_DISPLAY_EVENT_TYPE_ADDED(0),
  NATIVE_DISPLAY_EVENT_TYPE_REMOVED(1),
  NATIVE_DISPLAY_EVENT_TYPE_CHANGED(2);

  final int value;
  const native_display_event_type_t(this.value);
  static native_display_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_display_event_type_t: $value',
    ),
  );
}

final class native_display_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_display_event_type_t get type =>
      native_display_event_type_t.fromValue(typeAsInt);
  set type(native_display_event_type_t value) => typeAsInt = value.value;
  @native_display_t()
  external int display;
}

typedef native_display_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_display_event_t>, Pointer<Void>)
      >
    >;
typedef native_display_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_display_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_url_open_error_code_t {
  NATIVE_URL_OPEN_ERROR_CODE_NONE(0),
  NATIVE_URL_OPEN_ERROR_CODE_INVALID_URL_EMPTY(1),
  NATIVE_URL_OPEN_ERROR_CODE_INVALID_URL_MISSING_SCHEME(2),
  NATIVE_URL_OPEN_ERROR_CODE_INVALID_URL_UNSUPPORTED_SCHEME(3),
  NATIVE_URL_OPEN_ERROR_CODE_UNSUPPORTED_PLATFORM(4),
  NATIVE_URL_OPEN_ERROR_CODE_INVOCATION_FAILED(5);

  final int value;
  const native_url_open_error_code_t(this.value);
  static native_url_open_error_code_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_url_open_error_code_t: $value',
    ),
  );
}

typedef native_url_opener_open_async_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_url_open_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_url_open_result_t extends Struct {
  @Bool()
  external bool success;
  @UnsignedInt()
  external int error_codeAsInt;
  native_url_open_error_code_t get error_code =>
      native_url_open_error_code_t.fromValue(error_codeAsInt);
  set error_code(native_url_open_error_code_t value) =>
      error_codeAsInt = value.value;
  external Pointer<Char> error_message;
}

typedef native_in_app_review_request_review_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_in_app_review_open_store_listing_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_file_watch_id_t = UnsignedInt;

enum native_file_path_kind_t {
  NATIVE_FILE_PATH_KIND_UNKNOWN(0),
  NATIVE_FILE_PATH_KIND_FILE(1),
  NATIVE_FILE_PATH_KIND_DIRECTORY(2);

  final int value;
  const native_file_path_kind_t(this.value);
  static native_file_path_kind_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_file_path_kind_t: $value',
    ),
  );
}

enum native_file_read_text_status_t {
  NATIVE_FILE_READ_TEXT_STATUS_OK(0),
  NATIVE_FILE_READ_TEXT_STATUS_INVALID_PATH(1),
  NATIVE_FILE_READ_TEXT_STATUS_NOT_FOUND(2),
  NATIVE_FILE_READ_TEXT_STATUS_PERMISSION_DENIED(3),
  NATIVE_FILE_READ_TEXT_STATUS_TOO_LARGE(4),
  NATIVE_FILE_READ_TEXT_STATUS_INVALID_UTF8(5),
  NATIVE_FILE_READ_TEXT_STATUS_NOT_A_FILE(6),
  NATIVE_FILE_READ_TEXT_STATUS_IO_ERROR(7),
  NATIVE_FILE_READ_TEXT_STATUS_UNSUPPORTED(8);

  final int value;
  const native_file_read_text_status_t(this.value);
  static native_file_read_text_status_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_file_read_text_status_t: $value',
        ),
      );
}

typedef native_file_manager_import_uri_to_cache_async_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_file_import_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_file_manager_export_file_to_uri_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;

final class native_file_read_text_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_file_read_text_status_t get status =>
      native_file_read_text_status_t.fromValue(statusAsInt);
  set status(native_file_read_text_status_t value) => statusAsInt = value.value;
  external Pointer<Char> content;
}

final class native_disk_space_t extends Struct {
  @Bool()
  external bool success;
  @UnsignedLongLong()
  external int total_bytes;
  @UnsignedLongLong()
  external int used_bytes;
  @UnsignedLongLong()
  external int available_bytes;
}

final class native_file_import_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_file_read_text_status_t get status =>
      native_file_read_text_status_t.fromValue(statusAsInt);
  set status(native_file_read_text_status_t value) => statusAsInt = value.value;
  external Pointer<Char> local_path;
  external Pointer<Char> display_name;
  external Pointer<Char> mime_type;
  @LongLong()
  external int byte_size;
}

enum native_file_watch_event_type_t {
  NATIVE_FILE_WATCH_EVENT_TYPE_CHANGED(0);

  final int value;
  const native_file_watch_event_type_t(this.value);
  static native_file_watch_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_file_watch_event_type_t: $value',
        ),
      );
}

final class native_file_watch_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_file_watch_event_type_t get type =>
      native_file_watch_event_type_t.fromValue(typeAsInt);
  set type(native_file_watch_event_type_t value) => typeAsInt = value.value;
  @native_file_watch_id_t()
  external int watch_id;
  external Pointer<Char> path;
}

typedef native_file_watch_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_file_watch_event_t>, Pointer<Void>)
      >
    >;
typedef native_file_watch_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_file_watch_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_file_lock_id_t = UnsignedInt;
typedef native_file_lock_t = Uint64;
const int NATIVE_INVALID_FILE_LOCK = 0;
typedef native_timer_id_t = UnsignedInt;
typedef native_frame_clock_id_t = UnsignedInt;
typedef native_timer_t = Uint64;
const int NATIVE_INVALID_TIMER = 0;
typedef native_frame_clock_t = Uint64;
const int NATIVE_INVALID_FRAME_CLOCK = 0;

enum native_timer_event_type_t {
  NATIVE_TIMER_EVENT_TYPE_TICK(0);

  final int value;
  const native_timer_event_type_t(this.value);
  static native_timer_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_timer_event_type_t: $value',
    ),
  );
}

final class native_timer_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_timer_event_type_t get type =>
      native_timer_event_type_t.fromValue(typeAsInt);
  set type(native_timer_event_type_t value) => typeAsInt = value.value;
  @native_timer_id_t()
  external int timer_id;
}

typedef native_timer_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_timer_event_t>, Pointer<Void>)
      >
    >;
typedef native_timer_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_timer_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_frame_clock_event_type_t {
  NATIVE_FRAME_CLOCK_EVENT_TYPE_TICK(0);

  final int value;
  const native_frame_clock_event_type_t(this.value);
  static native_frame_clock_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_frame_clock_event_type_t: $value',
        ),
      );
}

final class native_frame_clock_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_frame_clock_event_type_t get type =>
      native_frame_clock_event_type_t.fromValue(typeAsInt);
  set type(native_frame_clock_event_type_t value) => typeAsInt = value.value;
  @native_frame_clock_id_t()
  external int frame_clock_id;
  @UnsignedLongLong()
  external int frame_count;
  @Double()
  external double delta_seconds;
}

typedef native_frame_clock_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_frame_clock_event_t>, Pointer<Void>)
      >
    >;
typedef native_frame_clock_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_frame_clock_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_http_client_id_t = UnsignedInt;

enum native_http_method_t {
  NATIVE_HTTP_METHOD_GET(0),
  NATIVE_HTTP_METHOD_HEAD(1);

  final int value;
  const native_http_method_t(this.value);
  static native_http_method_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_http_method_t: $value'),
  );
}

enum native_http_error_code_t {
  NATIVE_HTTP_ERROR_CODE_NONE(0),
  NATIVE_HTTP_ERROR_CODE_CANCELLED(1),
  NATIVE_HTTP_ERROR_CODE_TIMEOUT(2),
  NATIVE_HTTP_ERROR_CODE_CONNECTION_FAILED(3),
  NATIVE_HTTP_ERROR_CODE_INVALID_URL(4),
  NATIVE_HTTP_ERROR_CODE_RESPONSE_TOO_LARGE(5),
  NATIVE_HTTP_ERROR_CODE_IO_ERROR(6),
  NATIVE_HTTP_ERROR_CODE_UNSUPPORTED(7);

  final int value;
  const native_http_error_code_t(this.value);
  static native_http_error_code_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_http_error_code_t: $value',
    ),
  );
}

final class native_http_request_options_t extends Struct {
  @UnsignedInt()
  external int methodAsInt;
  native_http_method_t get method =>
      native_http_method_t.fromValue(methodAsInt);
  set method(native_http_method_t value) => methodAsInt = value.value;
  external native_string_map_t headers;
  @LongLong()
  external int range_start;
  @LongLong()
  external int range_end;
  @LongLong()
  external int timeout_ms;
  @LongLong()
  external int max_response_bytes;
}

final class native_http_response_t extends Struct {
  @LongLong()
  external int status_code;
  external native_string_map_t headers;
  external native_bytes_t body;
  @LongLong()
  external int content_length;
  @LongLong()
  external int bytes_received;
  @UnsignedInt()
  external int errorAsInt;
  native_http_error_code_t get error =>
      native_http_error_code_t.fromValue(errorAsInt);
  set error(native_http_error_code_t value) => errorAsInt = value.value;
  external Pointer<Char> error_message;
}

typedef native_http_client_t = Uint64;
const int NATIVE_INVALID_HTTP_CLIENT = 0;

enum native_http_client_event_type_t {
  NATIVE_HTTP_CLIENT_EVENT_TYPE_PROGRESS(0),
  NATIVE_HTTP_CLIENT_EVENT_TYPE_RESPONSE(1);

  final int value;
  const native_http_client_event_type_t(this.value);
  static native_http_client_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_http_client_event_type_t: $value',
        ),
      );
}

final class native_http_client_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_http_client_event_type_t get type =>
      native_http_client_event_type_t.fromValue(typeAsInt);
  set type(native_http_client_event_type_t value) => typeAsInt = value.value;
  @native_http_client_id_t()
  external int client_id;
  external _native_http_client_event_data_t data;
}

final class _native_http_client_event_data_t extends Union {
  external _native_http_client_event_progress_t progress;
  external _native_http_client_event_response_t response;
}

final class _native_http_client_event_progress_t extends Struct {
  @LongLong()
  external int bytes_received;
  @LongLong()
  external int content_length;
}

final class _native_http_client_event_response_t extends Struct {
  @LongLong()
  external int status_code;
  external native_string_map_t headers;
  external native_bytes_t body;
  @LongLong()
  external int content_length;
  @LongLong()
  external int bytes_received;
  @UnsignedInt()
  external int errorAsInt;
  native_http_error_code_t get error =>
      native_http_error_code_t.fromValue(errorAsInt);
  set error(native_http_error_code_t value) => errorAsInt = value.value;
  external Pointer<Char> error_message;
  external native_http_response_t response;
}

typedef native_http_client_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_http_client_event_t>, Pointer<Void>)
      >
    >;
typedef native_http_client_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_http_client_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_protocol_handler_event_type_t {
  NATIVE_PROTOCOL_HANDLER_EVENT_TYPE_PROTOCOL_URL_RECEIVED(0);

  final int value;
  const native_protocol_handler_event_type_t(this.value);
  static native_protocol_handler_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_protocol_handler_event_type_t: $value',
        ),
      );
}

final class native_protocol_handler_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_protocol_handler_event_type_t get type =>
      native_protocol_handler_event_type_t.fromValue(typeAsInt);
  set type(native_protocol_handler_event_type_t value) =>
      typeAsInt = value.value;
  external _native_protocol_handler_event_data_t data;
}

final class _native_protocol_handler_event_data_t extends Union {
  external _native_protocol_handler_event_protocol_url_received_t
  protocol_url_received;
}

final class _native_protocol_handler_event_protocol_url_received_t
    extends Struct {
  external Pointer<Char> url;
}

typedef native_protocol_handler_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_protocol_handler_event_t>, Pointer<Void>)
      >
    >;
typedef native_protocol_handler_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_protocol_handler_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_device_form_factor_t {
  NATIVE_DEVICE_FORM_FACTOR_UNKNOWN(0),
  NATIVE_DEVICE_FORM_FACTOR_DESKTOP(1),
  NATIVE_DEVICE_FORM_FACTOR_PHONE(2),
  NATIVE_DEVICE_FORM_FACTOR_TABLET(3),
  NATIVE_DEVICE_FORM_FACTOR_FOLDABLE(4),
  NATIVE_DEVICE_FORM_FACTOR_WEARABLE(5),
  NATIVE_DEVICE_FORM_FACTOR_TV(6);

  final int value;
  const native_device_form_factor_t(this.value);
  static native_device_form_factor_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_device_form_factor_t: $value',
    ),
  );
}

enum native_desktop_environment_t {
  NATIVE_DESKTOP_ENVIRONMENT_UNKNOWN(0),
  NATIVE_DESKTOP_ENVIRONMENT_GNOME(1),
  NATIVE_DESKTOP_ENVIRONMENT_KDE(2),
  NATIVE_DESKTOP_ENVIRONMENT_UBUNTU(3),
  NATIVE_DESKTOP_ENVIRONMENT_HYPRLAND(4),
  NATIVE_DESKTOP_ENVIRONMENT_OMARCHY(5),
  NATIVE_DESKTOP_ENVIRONMENT_XFCE(6),
  NATIVE_DESKTOP_ENVIRONMENT_CINNAMON(7),
  NATIVE_DESKTOP_ENVIRONMENT_MATE(8),
  NATIVE_DESKTOP_ENVIRONMENT_LXQT(9),
  NATIVE_DESKTOP_ENVIRONMENT_UNITY(10);

  final int value;
  const native_desktop_environment_t(this.value);
  static native_desktop_environment_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_desktop_environment_t: $value',
    ),
  );
}

enum native_network_connectivity_t {
  NATIVE_NETWORK_CONNECTIVITY_UNKNOWN(0),
  NATIVE_NETWORK_CONNECTIVITY_NONE(1),
  NATIVE_NETWORK_CONNECTIVITY_LOCAL(2),
  NATIVE_NETWORK_CONNECTIVITY_VALIDATED(3);

  final int value;
  const native_network_connectivity_t(this.value);
  static native_network_connectivity_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_network_connectivity_t: $value',
        ),
      );
}

enum native_network_transport_t {
  NATIVE_NETWORK_TRANSPORT_NONE(0),
  NATIVE_NETWORK_TRANSPORT_WIFI(1),
  NATIVE_NETWORK_TRANSPORT_CELLULAR(2),
  NATIVE_NETWORK_TRANSPORT_ETHERNET(3),
  NATIVE_NETWORK_TRANSPORT_VPN(4),
  NATIVE_NETWORK_TRANSPORT_BLUETOOTH(5),
  NATIVE_NETWORK_TRANSPORT_LOOPBACK(6),
  NATIVE_NETWORK_TRANSPORT_OTHER(7);

  final int value;
  const native_network_transport_t(this.value);
  static native_network_transport_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_network_transport_t: $value',
    ),
  );
}

final class native_network_transport_list_t extends Struct {
  external Pointer<UnsignedInt> values;
  @Long()
  external int count;
}

enum native_cellular_generation_t {
  NATIVE_CELLULAR_GENERATION_UNKNOWN(0),
  NATIVE_CELLULAR_GENERATION_GEN2_G(1),
  NATIVE_CELLULAR_GENERATION_GEN3_G(2),
  NATIVE_CELLULAR_GENERATION_GEN4_G(3),
  NATIVE_CELLULAR_GENERATION_GEN5_G(4);

  final int value;
  const native_cellular_generation_t(this.value);
  static native_cellular_generation_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_cellular_generation_t: $value',
    ),
  );
}

final class native_network_state_t extends Struct {
  @UnsignedInt()
  external int connectivityAsInt;
  native_network_connectivity_t get connectivity =>
      native_network_connectivity_t.fromValue(connectivityAsInt);
  set connectivity(native_network_connectivity_t value) =>
      connectivityAsInt = value.value;
  @UnsignedInt()
  external int primary_transportAsInt;
  native_network_transport_t get primary_transport =>
      native_network_transport_t.fromValue(primary_transportAsInt);
  set primary_transport(native_network_transport_t value) =>
      primary_transportAsInt = value.value;
  @UnsignedInt()
  external int cellular_generationAsInt;
  native_cellular_generation_t get cellular_generation =>
      native_cellular_generation_t.fromValue(cellular_generationAsInt);
  set cellular_generation(native_cellular_generation_t value) =>
      cellular_generationAsInt = value.value;
  @Bool()
  external bool is_online;
  @Bool()
  external bool is_metered;
  @Bool()
  external bool is_constrained;
  @Bool()
  external bool is_vpn_active;
}

enum native_network_event_type_t {
  NATIVE_NETWORK_EVENT_TYPE_CHANGED(0);

  final int value;
  const native_network_event_type_t(this.value);
  static native_network_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_network_event_type_t: $value',
    ),
  );
}

final class native_network_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_network_event_type_t get type =>
      native_network_event_type_t.fromValue(typeAsInt);
  set type(native_network_event_type_t value) => typeAsInt = value.value;
  external _native_network_event_data_t data;
}

final class _native_network_event_data_t extends Union {
  external _native_network_event_changed_t changed;
}

final class _native_network_event_changed_t extends Struct {
  external native_network_state_t state;
}

typedef native_network_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_network_event_t>, Pointer<Void>)
      >
    >;
typedef native_network_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_network_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_battery_state_t {
  NATIVE_BATTERY_STATE_UNKNOWN(0),
  NATIVE_BATTERY_STATE_UNPLUGGED(1),
  NATIVE_BATTERY_STATE_CHARGING(2),
  NATIVE_BATTERY_STATE_FULL(3),
  NATIVE_BATTERY_STATE_NO_BATTERY(4);

  final int value;
  const native_battery_state_t(this.value);
  static native_battery_state_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_battery_state_t: $value'),
  );
}

enum native_thermal_state_t {
  NATIVE_THERMAL_STATE_UNKNOWN(0),
  NATIVE_THERMAL_STATE_NOMINAL(1),
  NATIVE_THERMAL_STATE_FAIR(2),
  NATIVE_THERMAL_STATE_SERIOUS(3),
  NATIVE_THERMAL_STATE_CRITICAL(4);

  final int value;
  const native_thermal_state_t(this.value);
  static native_thermal_state_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_thermal_state_t: $value'),
  );
}

enum native_power_event_type_t {
  NATIVE_POWER_EVENT_TYPE_BATTERY_CHANGED(0),
  NATIVE_POWER_EVENT_TYPE_SAVE_MODE_CHANGED(1),
  NATIVE_POWER_EVENT_TYPE_THERMAL_STATE_CHANGED(2),
  NATIVE_POWER_EVENT_TYPE_SYSTEM_SUSPENDED(3),
  NATIVE_POWER_EVENT_TYPE_SYSTEM_RESUMED(4);

  final int value;
  const native_power_event_type_t(this.value);
  static native_power_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_power_event_type_t: $value',
    ),
  );
}

final class native_power_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_power_event_type_t get type =>
      native_power_event_type_t.fromValue(typeAsInt);
  set type(native_power_event_type_t value) => typeAsInt = value.value;
  external _native_power_event_data_t data;
}

final class _native_power_event_data_t extends Union {
  external _native_power_event_battery_changed_t battery_changed;
  external _native_power_event_save_mode_changed_t save_mode_changed;
  external _native_power_event_thermal_state_changed_t thermal_state_changed;
}

final class _native_power_event_battery_changed_t extends Struct {
  @Int()
  external int battery_level;
  @UnsignedInt()
  external int battery_stateAsInt;
  native_battery_state_t get battery_state =>
      native_battery_state_t.fromValue(battery_stateAsInt);
  set battery_state(native_battery_state_t value) =>
      battery_stateAsInt = value.value;
}

final class _native_power_event_save_mode_changed_t extends Struct {
  @Bool()
  external bool is_power_save_mode;
}

final class _native_power_event_thermal_state_changed_t extends Struct {
  @UnsignedInt()
  external int thermal_stateAsInt;
  native_thermal_state_t get thermal_state =>
      native_thermal_state_t.fromValue(thermal_stateAsInt);
  set thermal_state(native_thermal_state_t value) =>
      thermal_stateAsInt = value.value;
}

typedef native_power_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_power_event_t>, Pointer<Void>)
      >
    >;
typedef native_power_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_power_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_control_size_t {
  NATIVE_CONTROL_SIZE_REGULAR(0),
  NATIVE_CONTROL_SIZE_MINI(1),
  NATIVE_CONTROL_SIZE_SMALL(2),
  NATIVE_CONTROL_SIZE_LARGE(3),
  NATIVE_CONTROL_SIZE_EXTRA_LARGE(4);

  final int value;
  const native_control_size_t(this.value);
  static native_control_size_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_control_size_t: $value'),
  );
}

final class native_control_size_list_t extends Struct {
  external Pointer<UnsignedInt> values;
  @Long()
  external int count;
}

final class native_system_font_info_t extends Struct {
  external Pointer<Char> family_name;
  @Double()
  external double size;
  @Int()
  external int weight;
  @Bool()
  external bool italic;
}

final class native_control_sizing_metrics_t extends Struct {
  @UnsignedInt()
  external int control_sizeAsInt;
  native_control_size_t get control_size =>
      native_control_size_t.fromValue(control_sizeAsInt);
  set control_size(native_control_size_t value) =>
      control_sizeAsInt = value.value;
  @Bool()
  external bool is_native_tier;
  @Double()
  external double font_size;
  @Double()
  external double standard_height;
  @Double()
  external double min_height;
}

final class native_system_typography_snapshot_t extends Struct {
  @Bool()
  external bool valid;
  external native_system_font_info_t body_font;
  external native_system_font_info_t label_font;
  external native_system_font_info_t monospace_font;
  @Double()
  external double text_scale_factor;
  @Double()
  external double display_scale_factor;
}

enum native_system_typography_event_type_t {
  NATIVE_SYSTEM_TYPOGRAPHY_EVENT_TYPE_CHANGED(0);

  final int value;
  const native_system_typography_event_type_t(this.value);
  static native_system_typography_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_system_typography_event_type_t: $value',
        ),
      );
}

final class native_system_typography_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_system_typography_event_type_t get type =>
      native_system_typography_event_type_t.fromValue(typeAsInt);
  set type(native_system_typography_event_type_t value) =>
      typeAsInt = value.value;
  external _native_system_typography_event_data_t data;
}

final class _native_system_typography_event_data_t extends Union {
  external _native_system_typography_event_changed_t changed;
}

final class _native_system_typography_event_changed_t extends Struct {
  external native_system_typography_snapshot_t snapshot;
}

typedef native_system_typography_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_system_typography_event_t>, Pointer<Void>)
      >
    >;
typedef native_system_typography_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_system_typography_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_system_color_role_t {
  NATIVE_SYSTEM_COLOR_ROLE_PRIMARY_TEXT(0),
  NATIVE_SYSTEM_COLOR_ROLE_SECONDARY_TEXT(1),
  NATIVE_SYSTEM_COLOR_ROLE_DISABLED_TEXT(2),
  NATIVE_SYSTEM_COLOR_ROLE_WINDOW_BACKGROUND(3),
  NATIVE_SYSTEM_COLOR_ROLE_CONTROL_BACKGROUND(4),
  NATIVE_SYSTEM_COLOR_ROLE_SEPARATOR(5),
  NATIVE_SYSTEM_COLOR_ROLE_ACCENT(6),
  NATIVE_SYSTEM_COLOR_ROLE_SELECTED_BACKGROUND(7),
  NATIVE_SYSTEM_COLOR_ROLE_SELECTED_TEXT(8),
  NATIVE_SYSTEM_COLOR_ROLE_UNFOCUSED_SELECTED_BACKGROUND(9),
  NATIVE_SYSTEM_COLOR_ROLE_UNFOCUSED_SELECTED_TEXT(10),
  NATIVE_SYSTEM_COLOR_ROLE_FOCUS_RING(11);

  final int value;
  const native_system_color_role_t(this.value);
  static native_system_color_role_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_system_color_role_t: $value',
    ),
  );
}

enum native_system_color_space_t {
  NATIVE_SYSTEM_COLOR_SPACE_UNKNOWN(0),
  NATIVE_SYSTEM_COLOR_SPACE_SRGB(1);

  final int value;
  const native_system_color_space_t(this.value);
  static native_system_color_space_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_system_color_space_t: $value',
    ),
  );
}

enum native_system_color_source_t {
  NATIVE_SYSTEM_COLOR_SOURCE_MISSING(0),
  NATIVE_SYSTEM_COLOR_SOURCE_NATIVE(1),
  NATIVE_SYSTEM_COLOR_SOURCE_HIGH_CONTRAST(2),
  NATIVE_SYSTEM_COLOR_SOURCE_DERIVED(3),
  NATIVE_SYSTEM_COLOR_SOURCE_SYSTEM_FALLBACK(4);

  final int value;
  const native_system_color_source_t(this.value);
  static native_system_color_source_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_system_color_source_t: $value',
    ),
  );
}

enum native_system_color_backend_t {
  NATIVE_SYSTEM_COLOR_BACKEND_AUTO(0),
  NATIVE_SYSTEM_COLOR_BACKEND_NATIVE(1),
  NATIVE_SYSTEM_COLOR_BACKEND_WIN_UI3(2);

  final int value;
  const native_system_color_backend_t(this.value);
  static native_system_color_backend_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_system_color_backend_t: $value',
        ),
      );
}

enum native_system_color_change_reason_t {
  NATIVE_SYSTEM_COLOR_CHANGE_REASON_UNKNOWN(0),
  NATIVE_SYSTEM_COLOR_CHANGE_REASON_THEME(1),
  NATIVE_SYSTEM_COLOR_CHANGE_REASON_ACCENT_COLOR(2),
  NATIVE_SYSTEM_COLOR_CHANGE_REASON_HIGH_CONTRAST(3),
  NATIVE_SYSTEM_COLOR_CHANGE_REASON_WINDOW_ACTIVATION(4),
  NATIVE_SYSTEM_COLOR_CHANGE_REASON_WINDOW_APPEARANCE(5);

  final int value;
  const native_system_color_change_reason_t(this.value);
  static native_system_color_change_reason_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_system_color_change_reason_t: $value',
        ),
      );
}

final class native_system_color_entry_t extends Struct {
  @Bool()
  external bool available;
  external native_color_t color;
  @UnsignedInt()
  external int sourceAsInt;
  native_system_color_source_t get source =>
      native_system_color_source_t.fromValue(sourceAsInt);
  set source(native_system_color_source_t value) => sourceAsInt = value.value;
}

final class native_system_colors_snapshot_t extends Struct {
  @Bool()
  external bool valid;
  @native_window_id_t()
  external int window_id;
  @UnsignedInt()
  external int backendAsInt;
  native_system_color_backend_t get backend =>
      native_system_color_backend_t.fromValue(backendAsInt);
  set backend(native_system_color_backend_t value) =>
      backendAsInt = value.value;
  @UnsignedInt()
  external int color_spaceAsInt;
  native_system_color_space_t get color_space =>
      native_system_color_space_t.fromValue(color_spaceAsInt);
  set color_space(native_system_color_space_t value) =>
      color_spaceAsInt = value.value;
  @UnsignedInt()
  external int effective_brightnessAsInt;
  native_brightness_t get effective_brightness =>
      native_brightness_t.fromValue(effective_brightnessAsInt);
  set effective_brightness(native_brightness_t value) =>
      effective_brightnessAsInt = value.value;
  @Bool()
  external bool high_contrast;
  @Bool()
  external bool window_active;
  @Bool()
  external bool per_window_appearance_supported;
  external native_system_color_entry_t primary_text;
  external native_system_color_entry_t secondary_text;
  external native_system_color_entry_t disabled_text;
  external native_system_color_entry_t window_background;
  external native_system_color_entry_t control_background;
  external native_system_color_entry_t separator;
  external native_system_color_entry_t accent;
  external native_system_color_entry_t selected_background;
  external native_system_color_entry_t selected_text;
  external native_system_color_entry_t unfocused_selected_background;
  external native_system_color_entry_t unfocused_selected_text;
  external native_system_color_entry_t focus_ring;
}

enum native_system_colors_event_type_t {
  NATIVE_SYSTEM_COLORS_EVENT_TYPE_CHANGED(0);

  final int value;
  const native_system_colors_event_type_t(this.value);
  static native_system_colors_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_system_colors_event_type_t: $value',
        ),
      );
}

final class native_system_colors_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_system_colors_event_type_t get type =>
      native_system_colors_event_type_t.fromValue(typeAsInt);
  set type(native_system_colors_event_type_t value) => typeAsInt = value.value;
  external _native_system_colors_event_data_t data;
}

final class _native_system_colors_event_data_t extends Union {
  external _native_system_colors_event_changed_t changed;
}

final class _native_system_colors_event_changed_t extends Struct {
  @native_window_id_t()
  external int window_id;
  @UnsignedInt()
  external int change_reasonAsInt;
  native_system_color_change_reason_t get change_reason =>
      native_system_color_change_reason_t.fromValue(change_reasonAsInt);
  set change_reason(native_system_color_change_reason_t value) =>
      change_reasonAsInt = value.value;
  external native_system_colors_snapshot_t snapshot;
}

typedef native_system_colors_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_system_colors_event_t>, Pointer<Void>)
      >
    >;
typedef native_system_colors_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_system_colors_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_font_match_status_t {
  NATIVE_FONT_MATCH_STATUS_UNAVAILABLE(0),
  NATIVE_FONT_MATCH_STATUS_RESOLVED(1);

  final int value;
  const native_font_match_status_t(this.value);
  static native_font_match_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_font_match_status_t: $value',
    ),
  );
}

enum native_font_fallback_granularity_t {
  NATIVE_FONT_FALLBACK_GRANULARITY_UNAVAILABLE(0),
  NATIVE_FONT_FALLBACK_GRANULARITY_FAMILY(1),
  NATIVE_FONT_FALLBACK_GRANULARITY_FACE(2),
  NATIVE_FONT_FALLBACK_GRANULARITY_GLYPH_RUN(3);

  final int value;
  const native_font_fallback_granularity_t(this.value);
  static native_font_fallback_granularity_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_font_fallback_granularity_t: $value',
        ),
      );
}

enum native_font_weight_matching_mode_t {
  NATIVE_FONT_WEIGHT_MATCHING_MODE_UNAVAILABLE(0),
  NATIVE_FONT_WEIGHT_MATCHING_MODE_DISCRETE_FACES(1),
  NATIVE_FONT_WEIGHT_MATCHING_MODE_VARIABLE_AXIS(2);

  final int value;
  const native_font_weight_matching_mode_t(this.value);
  static native_font_weight_matching_mode_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_font_weight_matching_mode_t: $value',
        ),
      );
}

final class native_font_family_info_t extends Struct {
  external Pointer<Char> name;
  external Pointer<Char> display_name;
  @Bool()
  external bool is_monospace;
  @Bool()
  external bool is_available;
}

final class native_font_match_options_t extends Struct {
  external Pointer<Char> font_family;
  @Double()
  external double font_size;
  @Int()
  external int font_weight;
  @Bool()
  external bool italic;
  external Pointer<Char> sample_text;
}

final class native_font_match_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_font_match_status_t get status =>
      native_font_match_status_t.fromValue(statusAsInt);
  set status(native_font_match_status_t value) => statusAsInt = value.value;
  @Bool()
  external bool is_available;
  external Pointer<Char> backend;
  external Pointer<Char> requested_family;
  external Pointer<Char> resolved_family;
  external Pointer<Char> resolved_face;
  external Pointer<Char> postscript_name;
  @Double()
  external double font_size;
  @Int()
  external int requested_weight;
  @Int()
  external int resolved_weight;
  @Bool()
  external bool requested_italic;
  @Bool()
  external bool resolved_italic;
  @Bool()
  external bool is_variable_font;
  @Bool()
  external bool is_synthetic_bold;
  @Bool()
  external bool is_synthetic_italic;
  @Bool()
  external bool is_family_fallback;
  @Bool()
  external bool is_weight_approximated;
  @Bool()
  external bool is_glyph_fallback;
  @Bool()
  external bool is_fallback;
  @UnsignedInt()
  external int fallback_granularityAsInt;
  native_font_fallback_granularity_t get fallback_granularity =>
      native_font_fallback_granularity_t.fromValue(fallback_granularityAsInt);
  set fallback_granularity(native_font_fallback_granularity_t value) =>
      fallback_granularityAsInt = value.value;
  external native_string_list_t glyph_fallback_families;
}

final class native_font_face_info_t extends Struct {
  @Bool()
  external bool is_available;
  external Pointer<Char> family_name;
  external Pointer<Char> face_name;
  external Pointer<Char> postscript_name;
  @Int()
  external int weight;
  @Bool()
  external bool italic;
  @Bool()
  external bool is_variable;
  @Int()
  external int min_weight;
  @Int()
  external int max_weight;
}

final class native_font_family_capabilities_t extends Struct {
  @Bool()
  external bool is_available;
  external Pointer<Char> backend;
  external Pointer<Char> requested_family;
  external Pointer<Char> resolved_family;
  @UnsignedInt()
  external int weight_matching_modeAsInt;
  native_font_weight_matching_mode_t get weight_matching_mode =>
      native_font_weight_matching_mode_t.fromValue(weight_matching_modeAsInt);
  set weight_matching_mode(native_font_weight_matching_mode_t value) =>
      weight_matching_modeAsInt = value.value;
  @Bool()
  external bool is_variable_weight;
  @Int()
  external int min_weight;
  @Int()
  external int max_weight;
  @Bool()
  external bool supports_italic;
  @UnsignedInt()
  external int fallback_granularityAsInt;
  native_font_fallback_granularity_t get fallback_granularity =>
      native_font_fallback_granularity_t.fromValue(fallback_granularityAsInt);
  set fallback_granularity(native_font_fallback_granularity_t value) =>
      fallback_granularityAsInt = value.value;
  @UnsignedLong()
  external int face_count;
  external native_string_list_t face_names;
}

enum native_font_manager_event_type_t {
  NATIVE_FONT_MANAGER_EVENT_TYPE_FONT_LIST_CHANGED(0);

  final int value;
  const native_font_manager_event_type_t(this.value);
  static native_font_manager_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_font_manager_event_type_t: $value',
        ),
      );
}

final class native_font_manager_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_font_manager_event_type_t get type =>
      native_font_manager_event_type_t.fromValue(typeAsInt);
  set type(native_font_manager_event_type_t value) => typeAsInt = value.value;
  external _native_font_manager_event_data_t data;
}

final class _native_font_manager_event_data_t extends Union {
  external _native_font_manager_event_font_list_changed_t font_list_changed;
}

final class _native_font_manager_event_font_list_changed_t extends Struct {
  external native_string_list_t added_families;
  external native_string_list_t removed_families;
}

typedef native_font_manager_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_font_manager_event_t>, Pointer<Void>)
      >
    >;
typedef native_font_manager_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_font_manager_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_preferences_t = Uint64;
const int NATIVE_INVALID_PREFERENCES = 0;

enum native_secure_storage_accessibility_t {
  NATIVE_SECURE_STORAGE_ACCESSIBILITY_AFTER_FIRST_UNLOCK(0),
  NATIVE_SECURE_STORAGE_ACCESSIBILITY_WHEN_UNLOCKED(1),
  NATIVE_SECURE_STORAGE_ACCESSIBILITY_AFTER_FIRST_UNLOCK_THIS_DEVICE_ONLY(2),
  NATIVE_SECURE_STORAGE_ACCESSIBILITY_WHEN_UNLOCKED_THIS_DEVICE_ONLY(3);

  final int value;
  const native_secure_storage_accessibility_t(this.value);
  static native_secure_storage_accessibility_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_secure_storage_accessibility_t: $value',
        ),
      );
}

enum native_secure_storage_status_t {
  NATIVE_SECURE_STORAGE_STATUS_OK(0),
  NATIVE_SECURE_STORAGE_STATUS_NOT_FOUND(1),
  NATIVE_SECURE_STORAGE_STATUS_ACCESS_DENIED(2),
  NATIVE_SECURE_STORAGE_STATUS_DEVICE_LOCKED(3),
  NATIVE_SECURE_STORAGE_STATUS_INVALID_ARGUMENT(4),
  NATIVE_SECURE_STORAGE_STATUS_TOO_LARGE(5),
  NATIVE_SECURE_STORAGE_STATUS_IO_ERROR(6),
  NATIVE_SECURE_STORAGE_STATUS_UNSUPPORTED(7);

  final int value;
  const native_secure_storage_status_t(this.value);
  static native_secure_storage_status_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_secure_storage_status_t: $value',
        ),
      );
}

final class native_secure_read_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_secure_storage_status_t get status =>
      native_secure_storage_status_t.fromValue(statusAsInt);
  set status(native_secure_storage_status_t value) => statusAsInt = value.value;
  external Pointer<Char> value;
}

typedef native_secure_storage_t = Uint64;
const int NATIVE_INVALID_SECURE_STORAGE = 0;
typedef native_biometric_auth_request_id_t = UnsignedLongLong;

enum native_biometric_type_t {
  NATIVE_BIOMETRIC_TYPE_NONE(0),
  NATIVE_BIOMETRIC_TYPE_FINGERPRINT(1),
  NATIVE_BIOMETRIC_TYPE_FACE(2),
  NATIVE_BIOMETRIC_TYPE_IRIS(3),
  NATIVE_BIOMETRIC_TYPE_OPTIC(4);

  final int value;
  const native_biometric_type_t(this.value);
  static native_biometric_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_biometric_type_t: $value',
    ),
  );
}

final class native_biometric_type_list_t extends Struct {
  external Pointer<UnsignedInt> values;
  @Long()
  external int count;
}

enum native_biometric_availability_t {
  NATIVE_BIOMETRIC_AVAILABILITY_UNKNOWN(0),
  NATIVE_BIOMETRIC_AVAILABILITY_AVAILABLE(1),
  NATIVE_BIOMETRIC_AVAILABILITY_NO_HARDWARE(2),
  NATIVE_BIOMETRIC_AVAILABILITY_HARDWARE_UNAVAILABLE(3),
  NATIVE_BIOMETRIC_AVAILABILITY_NOT_ENROLLED(4),
  NATIVE_BIOMETRIC_AVAILABILITY_PASSCODE_NOT_SET(5),
  NATIVE_BIOMETRIC_AVAILABILITY_SECURITY_UPDATE_REQUIRED(6);

  final int value;
  const native_biometric_availability_t(this.value);
  static native_biometric_availability_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_biometric_availability_t: $value',
        ),
      );
}

enum native_biometric_auth_status_t {
  NATIVE_BIOMETRIC_AUTH_STATUS_AUTHENTICATED(0),
  NATIVE_BIOMETRIC_AUTH_STATUS_USER_CANCELED(1),
  NATIVE_BIOMETRIC_AUTH_STATUS_SYSTEM_CANCELED(2),
  NATIVE_BIOMETRIC_AUTH_STATUS_FALLBACK_REQUESTED(3),
  NATIVE_BIOMETRIC_AUTH_STATUS_NOT_AVAILABLE(4),
  NATIVE_BIOMETRIC_AUTH_STATUS_NOT_ENROLLED(5),
  NATIVE_BIOMETRIC_AUTH_STATUS_PASSCODE_NOT_SET(6),
  NATIVE_BIOMETRIC_AUTH_STATUS_LOCKOUT(7),
  NATIVE_BIOMETRIC_AUTH_STATUS_LOCKOUT_PERMANENT(8),
  NATIVE_BIOMETRIC_AUTH_STATUS_FAILED(9);

  final int value;
  const native_biometric_auth_status_t(this.value);
  static native_biometric_auth_status_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_biometric_auth_status_t: $value',
        ),
      );
}

typedef native_biometric_auth_authenticate_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_biometric_auth_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_biometric_auth_options_t extends Struct {
  external Pointer<Char> title;
  external Pointer<Char> subtitle;
  external Pointer<Char> fallback_button_title;
  @Bool()
  external bool allow_device_credential;
  @Bool()
  external bool is_confirmation_required;
}

final class native_biometric_auth_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_biometric_auth_status_t get status =>
      native_biometric_auth_status_t.fromValue(statusAsInt);
  set status(native_biometric_auth_status_t value) => statusAsInt = value.value;
  @Bool()
  external bool is_authenticated;
  external Pointer<Char> error_message;
}

enum native_barcode_format_t {
  NATIVE_BARCODE_FORMAT_UNKNOWN(0),
  NATIVE_BARCODE_FORMAT_QR_CODE(1),
  NATIVE_BARCODE_FORMAT_AZTEC(2),
  NATIVE_BARCODE_FORMAT_DATA_MATRIX(4),
  NATIVE_BARCODE_FORMAT_PDF417(8),
  NATIVE_BARCODE_FORMAT_CODE128(16),
  NATIVE_BARCODE_FORMAT_CODE39(32),
  NATIVE_BARCODE_FORMAT_CODE93(64),
  NATIVE_BARCODE_FORMAT_CODABAR(128),
  NATIVE_BARCODE_FORMAT_EAN13(256),
  NATIVE_BARCODE_FORMAT_EAN8(512),
  NATIVE_BARCODE_FORMAT_ITF(1024),
  NATIVE_BARCODE_FORMAT_UPC_A(2048),
  NATIVE_BARCODE_FORMAT_UPC_E(4096);

  final int value;
  const native_barcode_format_t(this.value);
  static native_barcode_format_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_barcode_format_t: $value',
    ),
  );
}

enum native_barcode_scan_status_t {
  NATIVE_BARCODE_SCAN_STATUS_OK(0),
  NATIVE_BARCODE_SCAN_STATUS_CANCELLED(1),
  NATIVE_BARCODE_SCAN_STATUS_PERMISSION_DENIED(2),
  NATIVE_BARCODE_SCAN_STATUS_FAILED(3),
  NATIVE_BARCODE_SCAN_STATUS_UNSUPPORTED(4);

  final int value;
  const native_barcode_scan_status_t(this.value);
  static native_barcode_scan_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_barcode_scan_status_t: $value',
    ),
  );
}

typedef native_barcode_scanner_scan_with_system_ui_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_barcode_scan_session_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_barcode_scanner_detect_in_image_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_barcode_scan_session_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_barcode_scan_options_t extends Struct {
  @UnsignedInt()
  external int format_mask;
  @Bool()
  external bool allow_gallery_import;
  @Bool()
  external bool enable_auto_zoom;
}

typedef native_barcode_t = Uint64;
const int NATIVE_INVALID_BARCODE = 0;

final class native_barcode_list_t extends Struct {
  external Pointer<native_barcode_t> barcodes;
  @Long()
  external int count;
}

typedef native_barcode_scan_session_t = Uint64;
const int NATIVE_INVALID_BARCODE_SCAN_SESSION = 0;
typedef native_location_request_id_t = UnsignedLongLong;

enum native_location_accuracy_t {
  NATIVE_LOCATION_ACCURACY_REDUCED(0),
  NATIVE_LOCATION_ACCURACY_HUNDRED_METERS(1),
  NATIVE_LOCATION_ACCURACY_TEN_METERS(2),
  NATIVE_LOCATION_ACCURACY_BEST(3),
  NATIVE_LOCATION_ACCURACY_BEST_FOR_NAVIGATION(4);

  final int value;
  const native_location_accuracy_t(this.value);
  static native_location_accuracy_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_location_accuracy_t: $value',
    ),
  );
}

enum native_location_status_t {
  NATIVE_LOCATION_STATUS_OK(0),
  NATIVE_LOCATION_STATUS_CANCELLED(1),
  NATIVE_LOCATION_STATUS_PERMISSION_DENIED(2),
  NATIVE_LOCATION_STATUS_SERVICE_DISABLED(3),
  NATIVE_LOCATION_STATUS_TIMEOUT(4),
  NATIVE_LOCATION_STATUS_NETWORK_ERROR(5),
  NATIVE_LOCATION_STATUS_FAILED(6),
  NATIVE_LOCATION_STATUS_UNSUPPORTED(7);

  final int value;
  const native_location_status_t(this.value);
  static native_location_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_location_status_t: $value',
    ),
  );
}

typedef native_location_manager_request_single_location_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_location_query_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_location_manager_reverse_geocode_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_geocode_session_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_location_manager_geocode_address_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_geocode_session_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_location_options_t extends Struct {
  @UnsignedInt()
  external int accuracyAsInt;
  native_location_accuracy_t get accuracy =>
      native_location_accuracy_t.fromValue(accuracyAsInt);
  set accuracy(native_location_accuracy_t value) => accuracyAsInt = value.value;
  @Double()
  external double distance_filter_meters;
  @LongLong()
  external int interval_ms;
  @LongLong()
  external int timeout_ms;
  @Bool()
  external bool allow_background;
}

final class native_location_t extends Struct {
  @Double()
  external double latitude;
  @Double()
  external double longitude;
  @Double()
  external double altitude;
  @Double()
  external double horizontal_accuracy;
  @Double()
  external double vertical_accuracy;
  @Double()
  external double speed_mps;
  @Double()
  external double course_degrees;
  @LongLong()
  external int timestamp_ms;
  @Bool()
  external bool is_mock;
}

final class native_location_query_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_location_status_t get status =>
      native_location_status_t.fromValue(statusAsInt);
  set status(native_location_status_t value) => statusAsInt = value.value;
  external native_location_t location;
  external Pointer<Char> error_message;
}

typedef native_geo_place_t = Uint64;
const int NATIVE_INVALID_GEO_PLACE = 0;

final class native_geo_place_list_t extends Struct {
  external Pointer<native_geo_place_t> geo_places;
  @Long()
  external int count;
}

typedef native_geocode_session_t = Uint64;
const int NATIVE_INVALID_GEOCODE_SESSION = 0;

enum native_location_event_type_t {
  NATIVE_LOCATION_EVENT_TYPE_UPDATED(0),
  NATIVE_LOCATION_EVENT_TYPE_FAILED(1);

  final int value;
  const native_location_event_type_t(this.value);
  static native_location_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_location_event_type_t: $value',
    ),
  );
}

final class native_location_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_location_event_type_t get type =>
      native_location_event_type_t.fromValue(typeAsInt);
  set type(native_location_event_type_t value) => typeAsInt = value.value;
  external _native_location_event_data_t data;
}

final class _native_location_event_data_t extends Union {
  external _native_location_event_updated_t updated;
  external _native_location_event_failed_t failed;
}

final class _native_location_event_updated_t extends Struct {
  external native_location_t location;
}

final class _native_location_event_failed_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_location_status_t get status =>
      native_location_status_t.fromValue(statusAsInt);
  set status(native_location_status_t value) => statusAsInt = value.value;
  external Pointer<Char> message;
}

typedef native_location_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_location_event_t>, Pointer<Void>)
      >
    >;
typedef native_location_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_location_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_sensor_type_t {
  NATIVE_SENSOR_TYPE_UNKNOWN(0),
  NATIVE_SENSOR_TYPE_ACCELEROMETER(1),
  NATIVE_SENSOR_TYPE_USER_ACCELEROMETER(2),
  NATIVE_SENSOR_TYPE_GYROSCOPE(3),
  NATIVE_SENSOR_TYPE_MAGNETOMETER(4),
  NATIVE_SENSOR_TYPE_PROXIMITY(5),
  NATIVE_SENSOR_TYPE_AMBIENT_LIGHT(6),
  NATIVE_SENSOR_TYPE_BAROMETER(7),
  NATIVE_SENSOR_TYPE_STEP_COUNTER(8);

  final int value;
  const native_sensor_type_t(this.value);
  static native_sensor_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_sensor_type_t: $value'),
  );
}

enum native_sensor_sampling_rate_t {
  NATIVE_SENSOR_SAMPLING_RATE_NORMAL(0),
  NATIVE_SENSOR_SAMPLING_RATE_UI(1),
  NATIVE_SENSOR_SAMPLING_RATE_GAME(2),
  NATIVE_SENSOR_SAMPLING_RATE_FASTEST(3);

  final int value;
  const native_sensor_sampling_rate_t(this.value);
  static native_sensor_sampling_rate_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_sensor_sampling_rate_t: $value',
        ),
      );
}

enum native_sensor_event_type_t {
  NATIVE_SENSOR_EVENT_TYPE_VECTOR(0),
  NATIVE_SENSOR_EVENT_TYPE_PROXIMITY(1),
  NATIVE_SENSOR_EVENT_TYPE_SCALAR(2);

  final int value;
  const native_sensor_event_type_t(this.value);
  static native_sensor_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_sensor_event_type_t: $value',
    ),
  );
}

final class native_sensor_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_sensor_event_type_t get type =>
      native_sensor_event_type_t.fromValue(typeAsInt);
  set type(native_sensor_event_type_t value) => typeAsInt = value.value;
  @UnsignedInt()
  external int sensor_typeAsInt;
  native_sensor_type_t get sensor_type =>
      native_sensor_type_t.fromValue(sensor_typeAsInt);
  set sensor_type(native_sensor_type_t value) => sensor_typeAsInt = value.value;
  @LongLong()
  external int sensor_timestamp_ns;
  external _native_sensor_event_data_t data;
}

final class _native_sensor_event_data_t extends Union {
  external _native_sensor_event_vector_t vector;
  external _native_sensor_event_proximity_t proximity;
  external _native_sensor_event_scalar_t scalar;
}

final class _native_sensor_event_vector_t extends Struct {
  @Double()
  external double x;
  @Double()
  external double y;
  @Double()
  external double z;
}

final class _native_sensor_event_proximity_t extends Struct {
  @Bool()
  external bool is_near;
  @Double()
  external double distance_cm;
}

final class _native_sensor_event_scalar_t extends Struct {
  @Double()
  external double value;
}

typedef native_sensor_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_sensor_event_t>, Pointer<Void>)
      >
    >;
typedef native_sensor_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_sensor_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_launch_at_login_t = Uint64;
const int NATIVE_INVALID_LAUNCH_AT_LOGIN = 0;

enum native_message_dialog_result_t {
  NATIVE_MESSAGE_DIALOG_RESULT_NONE(0),
  NATIVE_MESSAGE_DIALOG_RESULT_PRIMARY(1),
  NATIVE_MESSAGE_DIALOG_RESULT_SECONDARY(2),
  NATIVE_MESSAGE_DIALOG_RESULT_CLOSE(3);

  final int value;
  const native_message_dialog_result_t(this.value);
  static native_message_dialog_result_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_message_dialog_result_t: $value',
        ),
      );
}

typedef native_message_dialog_open_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_message_dialog_t = Uint64;
const int NATIVE_INVALID_MESSAGE_DIALOG = 0;

enum native_file_dialog_mode_t {
  NATIVE_FILE_DIALOG_MODE_OPEN_FILE(0),
  NATIVE_FILE_DIALOG_MODE_OPEN_FILES(1),
  NATIVE_FILE_DIALOG_MODE_SAVE_FILE(2),
  NATIVE_FILE_DIALOG_MODE_SELECT_FOLDER(3),
  NATIVE_FILE_DIALOG_MODE_SELECT_FOLDERS(4);

  final int value;
  const native_file_dialog_mode_t(this.value);
  static native_file_dialog_mode_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_file_dialog_mode_t: $value',
    ),
  );
}

enum native_file_dialog_result_t {
  NATIVE_FILE_DIALOG_RESULT_NONE(0),
  NATIVE_FILE_DIALOG_RESULT_ACCEPTED(1),
  NATIVE_FILE_DIALOG_RESULT_CANCELLED(2),
  NATIVE_FILE_DIALOG_RESULT_FAILED(3),
  NATIVE_FILE_DIALOG_RESULT_PERMISSION_DENIED(4),
  NATIVE_FILE_DIALOG_RESULT_UNSUPPORTED(5);

  final int value;
  const native_file_dialog_result_t(this.value);
  static native_file_dialog_result_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_file_dialog_result_t: $value',
    ),
  );
}

typedef native_file_dialog_open_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_file_dialog_copy_selected_file_to_path_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_file_dialog_write_saved_file_from_path_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_file_dialog_t = Uint64;
const int NATIVE_INVALID_FILE_DIALOG = 0;

enum native_contact_pick_status_t {
  NATIVE_CONTACT_PICK_STATUS_OK(0),
  NATIVE_CONTACT_PICK_STATUS_CANCELLED(1),
  NATIVE_CONTACT_PICK_STATUS_FAILED(2),
  NATIVE_CONTACT_PICK_STATUS_UNSUPPORTED(3);

  final int value;
  const native_contact_pick_status_t(this.value);
  static native_contact_pick_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_contact_pick_status_t: $value',
    ),
  );
}

typedef native_contact_picker_pick_contacts_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_contact_pick_session_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_picked_contact_t = Uint64;
const int NATIVE_INVALID_PICKED_CONTACT = 0;

final class native_picked_contact_list_t extends Struct {
  external Pointer<native_picked_contact_t> picked_contacts;
  @Long()
  external int count;
}

typedef native_contact_pick_session_t = Uint64;
const int NATIVE_INVALID_CONTACT_PICK_SESSION = 0;

enum native_notification_shortcut_policy_t {
  NATIVE_NOTIFICATION_SHORTCUT_POLICY_REQUIRE_CREATE(0),
  NATIVE_NOTIFICATION_SHORTCUT_POLICY_REQUIRE_NO_CREATE(1),
  NATIVE_NOTIFICATION_SHORTCUT_POLICY_IGNORE(2);

  final int value;
  const native_notification_shortcut_policy_t(this.value);
  static native_notification_shortcut_policy_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_notification_shortcut_policy_t: $value',
        ),
      );
}

enum native_notification_close_reason_t {
  NATIVE_NOTIFICATION_CLOSE_REASON_UNKNOWN(0),
  NATIVE_NOTIFICATION_CLOSE_REASON_USER_CANCELED(1),
  NATIVE_NOTIFICATION_CLOSE_REASON_TIMED_OUT(2);

  final int value;
  const native_notification_close_reason_t(this.value);
  static native_notification_close_reason_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_notification_close_reason_t: $value',
        ),
      );
}

enum native_notification_permission_status_t {
  NATIVE_NOTIFICATION_PERMISSION_STATUS_NOT_DETERMINED(0),
  NATIVE_NOTIFICATION_PERMISSION_STATUS_GRANTED(1),
  NATIVE_NOTIFICATION_PERMISSION_STATUS_DENIED(2),
  NATIVE_NOTIFICATION_PERMISSION_STATUS_PERMANENTLY_DENIED(3),
  NATIVE_NOTIFICATION_PERMISSION_STATUS_PROVISIONAL(4),
  NATIVE_NOTIFICATION_PERMISSION_STATUS_UNSUPPORTED(5);

  final int value;
  const native_notification_permission_status_t(this.value);
  static native_notification_permission_status_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_notification_permission_status_t: $value',
        ),
      );
}

enum native_notification_importance_t {
  NATIVE_NOTIFICATION_IMPORTANCE_DEFAULT(0),
  NATIVE_NOTIFICATION_IMPORTANCE_MIN(1),
  NATIVE_NOTIFICATION_IMPORTANCE_LOW(2),
  NATIVE_NOTIFICATION_IMPORTANCE_HIGH(3);

  final int value;
  const native_notification_importance_t(this.value);
  static native_notification_importance_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_notification_importance_t: $value',
        ),
      );
}

typedef native_notification_manager_get_permission_status_async_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_notification_permission_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_notification_manager_request_permission_async_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_notification_permission_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_notification_manager_post_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;

final class native_notification_permission_options_t extends Struct {
  @Bool()
  external bool allow_alert;
  @Bool()
  external bool allow_sound;
  @Bool()
  external bool allow_badge;
  @Bool()
  external bool allow_provisional;
}

final class native_notification_permission_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_notification_permission_status_t get status =>
      native_notification_permission_status_t.fromValue(statusAsInt);
  set status(native_notification_permission_status_t value) =>
      statusAsInt = value.value;
}

final class native_notification_channel_t extends Struct {
  external Pointer<Char> id;
  external Pointer<Char> name;
  external Pointer<Char> description;
  @UnsignedInt()
  external int importanceAsInt;
  native_notification_importance_t get importance =>
      native_notification_importance_t.fromValue(importanceAsInt);
  set importance(native_notification_importance_t value) =>
      importanceAsInt = value.value;
  @Bool()
  external bool enable_sound;
  @Bool()
  external bool enable_vibration;
  @Bool()
  external bool show_badge;
}

final class native_notification_request_t extends Struct {
  external Pointer<Char> tag;
  external Pointer<Char> title;
  external Pointer<Char> subtitle;
  external Pointer<Char> body;
  external Pointer<Char> channel_id;
  external Pointer<Char> payload;
  external native_string_list_t actions;
  @Bool()
  external bool is_silent;
  @Int()
  external int badge_number;
  @LongLong()
  external int delay_ms;
}

enum native_notification_event_type_t {
  NATIVE_NOTIFICATION_EVENT_TYPE_ACTIVATED(0),
  NATIVE_NOTIFICATION_EVENT_TYPE_SHOWN(1),
  NATIVE_NOTIFICATION_EVENT_TYPE_CLOSED(2),
  NATIVE_NOTIFICATION_EVENT_TYPE_FAILED(3);

  final int value;
  const native_notification_event_type_t(this.value);
  static native_notification_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_notification_event_type_t: $value',
        ),
      );
}

final class native_notification_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_notification_event_type_t get type =>
      native_notification_event_type_t.fromValue(typeAsInt);
  set type(native_notification_event_type_t value) => typeAsInt = value.value;
  external _native_notification_event_data_t data;
}

final class _native_notification_event_data_t extends Union {
  external _native_notification_event_activated_t activated;
  external _native_notification_event_shown_t shown;
  external _native_notification_event_closed_t closed;
  external _native_notification_event_failed_t failed;
}

final class _native_notification_event_activated_t extends Struct {
  external Pointer<Char> argument;
  external Pointer<Char> tag;
  @Int()
  external int action_index;
  external Pointer<Char> payload;
}

final class _native_notification_event_shown_t extends Struct {
  external Pointer<Char> tag;
}

final class _native_notification_event_closed_t extends Struct {
  external Pointer<Char> tag;
  @UnsignedInt()
  external int reasonAsInt;
  native_notification_close_reason_t get reason =>
      native_notification_close_reason_t.fromValue(reasonAsInt);
  set reason(native_notification_close_reason_t value) =>
      reasonAsInt = value.value;
}

final class _native_notification_event_failed_t extends Struct {
  external Pointer<Char> tag;
  external Pointer<Char> message;
}

typedef native_notification_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_notification_event_t>, Pointer<Void>)
      >
    >;
typedef native_notification_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_notification_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_image_rgba_buffer_t extends Struct {
  @Int()
  external int width;
  @Int()
  external int height;
  external native_bytes_t pixels;
}

typedef native_image_t = Uint64;
const int NATIVE_INVALID_IMAGE = 0;

enum native_media_save_status_t {
  NATIVE_MEDIA_SAVE_STATUS_OK(0),
  NATIVE_MEDIA_SAVE_STATUS_CANCELLED(1),
  NATIVE_MEDIA_SAVE_STATUS_PERMISSION_DENIED(2),
  NATIVE_MEDIA_SAVE_STATUS_IO_ERROR(3),
  NATIVE_MEDIA_SAVE_STATUS_UNSUPPORTED(4);

  final int value;
  const native_media_save_status_t(this.value);
  static native_media_save_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_media_save_status_t: $value',
    ),
  );
}

typedef native_media_library_save_image_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_media_save_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_media_library_save_image_file_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_media_save_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_media_library_save_video_file_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_media_save_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_media_save_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_media_save_status_t get status =>
      native_media_save_status_t.fromValue(statusAsInt);
  set status(native_media_save_status_t value) => statusAsInt = value.value;
  external Pointer<Char> asset_uri;
  external Pointer<Char> error_message;
}

enum native_media_type_t {
  NATIVE_MEDIA_TYPE_UNKNOWN(0),
  NATIVE_MEDIA_TYPE_IMAGE(1),
  NATIVE_MEDIA_TYPE_VIDEO(2),
  NATIVE_MEDIA_TYPE_LIVE_PHOTO(3);

  final int value;
  const native_media_type_t(this.value);
  static native_media_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_media_type_t: $value'),
  );
}

enum native_media_filter_t {
  NATIVE_MEDIA_FILTER_IMAGES(0),
  NATIVE_MEDIA_FILTER_VIDEOS(1),
  NATIVE_MEDIA_FILTER_IMAGES_AND_VIDEOS(2);

  final int value;
  const native_media_filter_t(this.value);
  static native_media_filter_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_media_filter_t: $value'),
  );
}

enum native_camera_device_t {
  NATIVE_CAMERA_DEVICE_REAR(0),
  NATIVE_CAMERA_DEVICE_FRONT(1);

  final int value;
  const native_camera_device_t(this.value);
  static native_camera_device_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_camera_device_t: $value'),
  );
}

enum native_media_pick_status_t {
  NATIVE_MEDIA_PICK_STATUS_OK(0),
  NATIVE_MEDIA_PICK_STATUS_CANCELLED(1),
  NATIVE_MEDIA_PICK_STATUS_PERMISSION_DENIED(2),
  NATIVE_MEDIA_PICK_STATUS_FAILED(3),
  NATIVE_MEDIA_PICK_STATUS_UNSUPPORTED(4);

  final int value;
  const native_media_pick_status_t(this.value);
  static native_media_pick_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_media_pick_status_t: $value',
    ),
  );
}

typedef native_media_asset_load_thumbnail_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          native_image_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_media_picker_pick_media_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_media_pick_session_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_media_picker_capture_from_camera_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_camera_capture_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_media_pick_options_t extends Struct {
  @UnsignedInt()
  external int filterAsInt;
  native_media_filter_t get filter =>
      native_media_filter_t.fromValue(filterAsInt);
  set filter(native_media_filter_t value) => filterAsInt = value.value;
  @Int()
  external int max_selection;
  @Bool()
  external bool include_live_photo;
  @Int()
  external int max_dimension_px;
  @Double()
  external double image_quality;
}

final class native_camera_capture_options_t extends Struct {
  @UnsignedInt()
  external int capture_typeAsInt;
  native_media_type_t get capture_type =>
      native_media_type_t.fromValue(capture_typeAsInt);
  set capture_type(native_media_type_t value) =>
      capture_typeAsInt = value.value;
  @UnsignedInt()
  external int preferred_cameraAsInt;
  native_camera_device_t get preferred_camera =>
      native_camera_device_t.fromValue(preferred_cameraAsInt);
  set preferred_camera(native_camera_device_t value) =>
      preferred_cameraAsInt = value.value;
  @Double()
  external double max_video_duration_seconds;
  @Double()
  external double image_quality;
}

final class native_camera_capture_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_media_pick_status_t get status =>
      native_media_pick_status_t.fromValue(statusAsInt);
  set status(native_media_pick_status_t value) => statusAsInt = value.value;
  @native_media_asset_t()
  external int asset;
  external Pointer<Char> error_message;
}

typedef native_media_asset_t = Uint64;
const int NATIVE_INVALID_MEDIA_ASSET = 0;

final class native_media_asset_list_t extends Struct {
  external Pointer<native_media_asset_t> media_assets;
  @Long()
  external int count;
}

typedef native_media_pick_session_t = Uint64;
const int NATIVE_INVALID_MEDIA_PICK_SESSION = 0;

enum native_permission_t {
  NATIVE_PERMISSION_UNKNOWN(0),
  NATIVE_PERMISSION_CAMERA(1),
  NATIVE_PERMISSION_MICROPHONE(2),
  NATIVE_PERMISSION_PHOTOS_READ(3),
  NATIVE_PERMISSION_PHOTOS_ADD(4),
  NATIVE_PERMISSION_AUDIO_MEDIA_READ(5),
  NATIVE_PERMISSION_LOCATION_WHEN_IN_USE(6),
  NATIVE_PERMISSION_LOCATION_ALWAYS(7),
  NATIVE_PERMISSION_LOCATION_COARSE(8),
  NATIVE_PERMISSION_NOTIFICATIONS(9),
  NATIVE_PERMISSION_BLUETOOTH(10),
  NATIVE_PERMISSION_CONTACTS(11),
  NATIVE_PERMISSION_CALENDAR(12),
  NATIVE_PERMISSION_REMINDERS(13),
  NATIVE_PERMISSION_SENSORS(14),
  NATIVE_PERMISSION_PASTEBOARD_READ(15);

  final int value;
  const native_permission_t(this.value);
  static native_permission_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_permission_t: $value'),
  );
}

final class native_permission_list_t extends Struct {
  external Pointer<UnsignedInt> values;
  @Long()
  external int count;
}

enum native_permission_status_t {
  NATIVE_PERMISSION_STATUS_NOT_DETERMINED(0),
  NATIVE_PERMISSION_STATUS_GRANTED(1),
  NATIVE_PERMISSION_STATUS_LIMITED(2),
  NATIVE_PERMISSION_STATUS_DENIED(3),
  NATIVE_PERMISSION_STATUS_PERMANENTLY_DENIED(4),
  NATIVE_PERMISSION_STATUS_RESTRICTED(5);

  final int value;
  const native_permission_status_t(this.value);
  static native_permission_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_permission_status_t: $value',
    ),
  );
}

final class native_permission_status_list_t extends Struct {
  external Pointer<UnsignedInt> values;
  @Long()
  external int count;
}

typedef native_permission_manager_request_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_permission_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_permission_manager_request_multiple_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_permission_batch_result_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_permission_manager_open_app_settings_async_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;

final class native_permission_request_item_t extends Struct {
  @UnsignedInt()
  external int permissionAsInt;
  native_permission_t get permission =>
      native_permission_t.fromValue(permissionAsInt);
  set permission(native_permission_t value) => permissionAsInt = value.value;
}

final class native_permission_result_t extends Struct {
  @UnsignedInt()
  external int permissionAsInt;
  native_permission_t get permission =>
      native_permission_t.fromValue(permissionAsInt);
  set permission(native_permission_t value) => permissionAsInt = value.value;
  @UnsignedInt()
  external int statusAsInt;
  native_permission_status_t get status =>
      native_permission_status_t.fromValue(statusAsInt);
  set status(native_permission_status_t value) => statusAsInt = value.value;
  external Pointer<Char> error_message;
}

typedef native_permission_batch_result_t = Uint64;
const int NATIVE_INVALID_PERMISSION_BATCH_RESULT = 0;

enum native_capture_source_type_t {
  NATIVE_CAPTURE_SOURCE_TYPE_NONE(0),
  NATIVE_CAPTURE_SOURCE_TYPE_DISPLAY(1),
  NATIVE_CAPTURE_SOURCE_TYPE_WINDOW(2),
  NATIVE_CAPTURE_SOURCE_TYPE_UNKNOWN(3);

  final int value;
  const native_capture_source_type_t(this.value);
  static native_capture_source_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_capture_source_type_t: $value',
    ),
  );
}

typedef native_capture_source_t = Uint64;
const int NATIVE_INVALID_CAPTURE_SOURCE = 0;
typedef native_view_capture_request_id_t = UnsignedLongLong;

enum native_view_capture_method_t {
  NATIVE_VIEW_CAPTURE_METHOD_AUTO(0),
  NATIVE_VIEW_CAPTURE_METHOD_DIRECT_SNAPSHOT(1),
  NATIVE_VIEW_CAPTURE_METHOD_WINDOW_CROP(2);

  final int value;
  const native_view_capture_method_t(this.value);
  static native_view_capture_method_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_view_capture_method_t: $value',
    ),
  );
}

enum native_view_capture_pixel_format_t {
  NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_UNKNOWN(0),
  NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_BGRA8_PREMULTIPLIED(1),
  NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_BGRA8_STRAIGHT(2),
  NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_RGBA8_PREMULTIPLIED(3),
  NATIVE_VIEW_CAPTURE_PIXEL_FORMAT_RGBA8_STRAIGHT(4);

  final int value;
  const native_view_capture_pixel_format_t(this.value);
  static native_view_capture_pixel_format_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_view_capture_pixel_format_t: $value',
        ),
      );
}

enum native_view_capture_color_space_t {
  NATIVE_VIEW_CAPTURE_COLOR_SPACE_UNKNOWN(0),
  NATIVE_VIEW_CAPTURE_COLOR_SPACE_SRGB(1);

  final int value;
  const native_view_capture_color_space_t(this.value);
  static native_view_capture_color_space_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_view_capture_color_space_t: $value',
        ),
      );
}

enum native_view_capture_occlusion_behavior_t {
  NATIVE_VIEW_CAPTURE_OCCLUSION_BEHAVIOR_UNKNOWN(0),
  NATIVE_VIEW_CAPTURE_OCCLUSION_BEHAVIOR_EXCLUDED(1),
  NATIVE_VIEW_CAPTURE_OCCLUSION_BEHAVIOR_MAY_OCCLUDE(2);

  final int value;
  const native_view_capture_occlusion_behavior_t(this.value);
  static native_view_capture_occlusion_behavior_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_view_capture_occlusion_behavior_t: $value',
        ),
      );
}

enum native_view_capture_status_t {
  NATIVE_VIEW_CAPTURE_STATUS_NONE(0),
  NATIVE_VIEW_CAPTURE_STATUS_SUCCEEDED(1),
  NATIVE_VIEW_CAPTURE_STATUS_NOT_MOUNTED(2),
  NATIVE_VIEW_CAPTURE_STATUS_HIDDEN(3),
  NATIVE_VIEW_CAPTURE_STATUS_EMPTY_REGION(4),
  NATIVE_VIEW_CAPTURE_STATUS_INVALID_REGION(5),
  NATIVE_VIEW_CAPTURE_STATUS_PERMISSION_DENIED(6),
  NATIVE_VIEW_CAPTURE_STATUS_WINDOW_DESTROYED(7),
  NATIVE_VIEW_CAPTURE_STATUS_CANCELLED(8),
  NATIVE_VIEW_CAPTURE_STATUS_UNSUPPORTED(9),
  NATIVE_VIEW_CAPTURE_STATUS_FAILED(10);

  final int value;
  const native_view_capture_status_t(this.value);
  static native_view_capture_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_view_capture_status_t: $value',
    ),
  );
}

typedef native_screen_capturer_select_source_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          native_capture_source_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_screen_capturer_capture_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          native_image_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_screen_capturer_capture_view_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_view_capture_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_view_capture_options_t extends Struct {
  @UnsignedInt()
  external int methodAsInt;
  native_view_capture_method_t get method =>
      native_view_capture_method_t.fromValue(methodAsInt);
  set method(native_view_capture_method_t value) => methodAsInt = value.value;
  @native_capture_source_t()
  external int window_source;
  @Bool()
  external bool clip_to_ancestors;
  @Bool()
  external bool preserve_transparency;
  @Bool()
  external bool include_cursor;
  @Bool()
  external bool region_enabled;
  external native_rectangle_t region;
}

final class native_view_capture_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_view_capture_status_t get status =>
      native_view_capture_status_t.fromValue(statusAsInt);
  set status(native_view_capture_status_t value) => statusAsInt = value.value;
  @UnsignedInt()
  external int methodAsInt;
  native_view_capture_method_t get method =>
      native_view_capture_method_t.fromValue(methodAsInt);
  set method(native_view_capture_method_t value) => methodAsInt = value.value;
  @UnsignedInt()
  external int view_backendAsInt;
  native_view_backend_t get view_backend =>
      native_view_backend_t.fromValue(view_backendAsInt);
  set view_backend(native_view_backend_t value) =>
      view_backendAsInt = value.value;
  @native_image_t()
  external int image;
  external native_size_t pixel_size;
  @Double()
  external double scale_factor;
  @UnsignedInt()
  external int pixel_formatAsInt;
  native_view_capture_pixel_format_t get pixel_format =>
      native_view_capture_pixel_format_t.fromValue(pixel_formatAsInt);
  set pixel_format(native_view_capture_pixel_format_t value) =>
      pixel_formatAsInt = value.value;
  @UnsignedInt()
  external int color_spaceAsInt;
  native_view_capture_color_space_t get color_space =>
      native_view_capture_color_space_t.fromValue(color_spaceAsInt);
  set color_space(native_view_capture_color_space_t value) =>
      color_spaceAsInt = value.value;
  @UnsignedInt()
  external int occlusion_behaviorAsInt;
  native_view_capture_occlusion_behavior_t get occlusion_behavior =>
      native_view_capture_occlusion_behavior_t.fromValue(
        occlusion_behaviorAsInt,
      );
  set occlusion_behavior(native_view_capture_occlusion_behavior_t value) =>
      occlusion_behaviorAsInt = value.value;
  external native_rectangle_t logical_bounds;
  external native_rectangle_t pixel_bounds;
  @Bool()
  external bool preserves_transparency;
  external Pointer<Char> error_message;
}

final class native_capture_source_selection_options_t extends Struct {
  @Bool()
  external bool allow_displays;
  @Bool()
  external bool allow_windows;
  @native_window_t()
  external int parent_window;
}

final class native_screen_capture_options_t extends Struct {
  @Bool()
  external bool include_cursor;
  @Bool()
  external bool exclude_own_windows;
  @Bool()
  external bool crop_enabled;
  external native_rectangle_t crop;
}

enum native_screen_recording_state_t {
  NATIVE_SCREEN_RECORDING_STATE_IDLE(0),
  NATIVE_SCREEN_RECORDING_STATE_STARTING(1),
  NATIVE_SCREEN_RECORDING_STATE_RECORDING(2),
  NATIVE_SCREEN_RECORDING_STATE_STOPPING(3),
  NATIVE_SCREEN_RECORDING_STATE_COMPLETED(4),
  NATIVE_SCREEN_RECORDING_STATE_CANCELLED(5),
  NATIVE_SCREEN_RECORDING_STATE_FAILED(6);

  final int value;
  const native_screen_recording_state_t(this.value);
  static native_screen_recording_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_screen_recording_state_t: $value',
        ),
      );
}

final class native_screen_recording_options_t extends Struct {
  external native_screen_capture_options_t capture;
  @Double()
  external double frame_rate;
  @UnsignedLong()
  external int video_bitrate;
}

typedef native_screen_recorder_t = Uint64;
const int NATIVE_INVALID_SCREEN_RECORDER = 0;

enum native_screen_recording_event_type_t {
  NATIVE_SCREEN_RECORDING_EVENT_TYPE_STARTED(0),
  NATIVE_SCREEN_RECORDING_EVENT_TYPE_COMPLETED(1),
  NATIVE_SCREEN_RECORDING_EVENT_TYPE_CANCELLED(2),
  NATIVE_SCREEN_RECORDING_EVENT_TYPE_FAILED(3);

  final int value;
  const native_screen_recording_event_type_t(this.value);
  static native_screen_recording_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_screen_recording_event_type_t: $value',
        ),
      );
}

final class native_screen_recording_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_screen_recording_event_type_t get type =>
      native_screen_recording_event_type_t.fromValue(typeAsInt);
  set type(native_screen_recording_event_type_t value) =>
      typeAsInt = value.value;
  external _native_screen_recording_event_data_t data;
}

final class _native_screen_recording_event_data_t extends Union {
  external _native_screen_recording_event_completed_t completed;
  external _native_screen_recording_event_failed_t failed;
}

final class _native_screen_recording_event_completed_t extends Struct {
  external Pointer<Char> file_path;
  @Double()
  external double duration;
}

final class _native_screen_recording_event_failed_t extends Struct {
  external Pointer<Char> message;
}

typedef native_screen_recording_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_screen_recording_event_t>, Pointer<Void>)
      >
    >;
typedef native_screen_recording_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_screen_recording_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_audio_capturer_set_pcm_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          native_bytes_view_t,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_audio_capture_options_t extends Struct {
  @UnsignedLong()
  external int process_id;
  external Pointer<Char> application_identifier;
  @Bool()
  external bool exclude_own_audio;
  @Int()
  external int sample_rate;
  @Int()
  external int channel_count;
  @Bool()
  external bool deliver_on_audio_thread;
}

typedef native_audio_capturer_t = Uint64;
const int NATIVE_INVALID_AUDIO_CAPTURER = 0;

enum native_audio_capture_event_type_t {
  NATIVE_AUDIO_CAPTURE_EVENT_TYPE_SAMPLES(0),
  NATIVE_AUDIO_CAPTURE_EVENT_TYPE_STOPPED(1);

  final int value;
  const native_audio_capture_event_type_t(this.value);
  static native_audio_capture_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_capture_event_type_t: $value',
        ),
      );
}

final class native_audio_capture_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_audio_capture_event_type_t get type =>
      native_audio_capture_event_type_t.fromValue(typeAsInt);
  set type(native_audio_capture_event_type_t value) => typeAsInt = value.value;
  external _native_audio_capture_event_data_t data;
}

final class _native_audio_capture_event_data_t extends Union {
  external _native_audio_capture_event_samples_t samples;
  external _native_audio_capture_event_stopped_t stopped;
}

final class _native_audio_capture_event_samples_t extends Struct {
  external Pointer<Char> pcm_base64;
}

final class _native_audio_capture_event_stopped_t extends Struct {
  external Pointer<Char> message;
}

typedef native_audio_capture_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_audio_capture_event_t>, Pointer<Void>)
      >
    >;
typedef native_audio_capture_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_audio_capture_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_audio_session_category_t {
  NATIVE_AUDIO_SESSION_CATEGORY_AMBIENT(0),
  NATIVE_AUDIO_SESSION_CATEGORY_PLAYBACK(1),
  NATIVE_AUDIO_SESSION_CATEGORY_RECORD(2),
  NATIVE_AUDIO_SESSION_CATEGORY_PLAY_AND_RECORD(3),
  NATIVE_AUDIO_SESSION_CATEGORY_VOICE_PROMPT(4);

  final int value;
  const native_audio_session_category_t(this.value);
  static native_audio_session_category_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_session_category_t: $value',
        ),
      );
}

enum native_audio_route_t {
  NATIVE_AUDIO_ROUTE_UNKNOWN(0),
  NATIVE_AUDIO_ROUTE_BUILT_IN_EARPIECE(1),
  NATIVE_AUDIO_ROUTE_BUILT_IN_SPEAKER(2),
  NATIVE_AUDIO_ROUTE_WIRED_HEADSET(3),
  NATIVE_AUDIO_ROUTE_BLUETOOTH(4),
  NATIVE_AUDIO_ROUTE_USB(5),
  NATIVE_AUDIO_ROUTE_EXTERNAL(6);

  final int value;
  const native_audio_route_t(this.value);
  static native_audio_route_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_audio_route_t: $value'),
  );
}

enum native_audio_interruption_type_t {
  NATIVE_AUDIO_INTERRUPTION_TYPE_ENDED(0),
  NATIVE_AUDIO_INTERRUPTION_TYPE_BEGAN(1);

  final int value;
  const native_audio_interruption_type_t(this.value);
  static native_audio_interruption_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_interruption_type_t: $value',
        ),
      );
}

enum native_audio_route_change_reason_t {
  NATIVE_AUDIO_ROUTE_CHANGE_REASON_UNKNOWN(0),
  NATIVE_AUDIO_ROUTE_CHANGE_REASON_NEW_DEVICE_AVAILABLE(1),
  NATIVE_AUDIO_ROUTE_CHANGE_REASON_OLD_DEVICE_UNAVAILABLE(2),
  NATIVE_AUDIO_ROUTE_CHANGE_REASON_CATEGORY_CHANGE(3),
  NATIVE_AUDIO_ROUTE_CHANGE_REASON_OVERRIDE(4);

  final int value;
  const native_audio_route_change_reason_t(this.value);
  static native_audio_route_change_reason_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_route_change_reason_t: $value',
        ),
      );
}

enum native_audio_session_event_type_t {
  NATIVE_AUDIO_SESSION_EVENT_TYPE_INTERRUPTED(0),
  NATIVE_AUDIO_SESSION_EVENT_TYPE_ROUTE_CHANGED(1);

  final int value;
  const native_audio_session_event_type_t(this.value);
  static native_audio_session_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_session_event_type_t: $value',
        ),
      );
}

final class native_audio_session_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_audio_session_event_type_t get type =>
      native_audio_session_event_type_t.fromValue(typeAsInt);
  set type(native_audio_session_event_type_t value) => typeAsInt = value.value;
  external _native_audio_session_event_data_t data;
}

final class _native_audio_session_event_data_t extends Union {
  external _native_audio_session_event_interrupted_t interrupted;
  external _native_audio_session_event_route_changed_t route_changed;
}

final class _native_audio_session_event_interrupted_t extends Struct {
  @UnsignedInt()
  external int interruption_typeAsInt;
  native_audio_interruption_type_t get interruption_type =>
      native_audio_interruption_type_t.fromValue(interruption_typeAsInt);
  set interruption_type(native_audio_interruption_type_t value) =>
      interruption_typeAsInt = value.value;
  @Bool()
  external bool should_resume;
}

final class _native_audio_session_event_route_changed_t extends Struct {
  @UnsignedInt()
  external int reasonAsInt;
  native_audio_route_change_reason_t get reason =>
      native_audio_route_change_reason_t.fromValue(reasonAsInt);
  set reason(native_audio_route_change_reason_t value) =>
      reasonAsInt = value.value;
  @UnsignedInt()
  external int current_routeAsInt;
  native_audio_route_t get current_route =>
      native_audio_route_t.fromValue(current_routeAsInt);
  set current_route(native_audio_route_t value) =>
      current_routeAsInt = value.value;
}

typedef native_audio_session_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_audio_session_event_t>, Pointer<Void>)
      >
    >;
typedef native_audio_session_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_audio_session_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_audio_player_state_t {
  NATIVE_AUDIO_PLAYER_STATE_IDLE(0),
  NATIVE_AUDIO_PLAYER_STATE_LOADING(1),
  NATIVE_AUDIO_PLAYER_STATE_READY(2),
  NATIVE_AUDIO_PLAYER_STATE_PLAYING(3),
  NATIVE_AUDIO_PLAYER_STATE_PAUSED(4),
  NATIVE_AUDIO_PLAYER_STATE_COMPLETED(5),
  NATIVE_AUDIO_PLAYER_STATE_ERROR(6);

  final int value;
  const native_audio_player_state_t(this.value);
  static native_audio_player_state_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_audio_player_state_t: $value',
    ),
  );
}

typedef native_audio_player_t = Uint64;
const int NATIVE_INVALID_AUDIO_PLAYER = 0;

enum native_audio_player_event_type_t {
  NATIVE_AUDIO_PLAYER_EVENT_TYPE_STATE_CHANGED(0),
  NATIVE_AUDIO_PLAYER_EVENT_TYPE_COMPLETED(1),
  NATIVE_AUDIO_PLAYER_EVENT_TYPE_FAILED(2);

  final int value;
  const native_audio_player_event_type_t(this.value);
  static native_audio_player_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_player_event_type_t: $value',
        ),
      );
}

final class native_audio_player_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_audio_player_event_type_t get type =>
      native_audio_player_event_type_t.fromValue(typeAsInt);
  set type(native_audio_player_event_type_t value) => typeAsInt = value.value;
  external _native_audio_player_event_data_t data;
}

final class _native_audio_player_event_data_t extends Union {
  external _native_audio_player_event_state_changed_t state_changed;
  external _native_audio_player_event_failed_t failed;
}

final class _native_audio_player_event_state_changed_t extends Struct {
  @UnsignedInt()
  external int stateAsInt;
  native_audio_player_state_t get state =>
      native_audio_player_state_t.fromValue(stateAsInt);
  set state(native_audio_player_state_t value) => stateAsInt = value.value;
}

final class _native_audio_player_event_failed_t extends Struct {
  external Pointer<Char> message;
}

typedef native_audio_player_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_audio_player_event_t>, Pointer<Void>)
      >
    >;
typedef native_audio_player_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_audio_player_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_audio_record_format_t {
  NATIVE_AUDIO_RECORD_FORMAT_AAC_M4A(0),
  NATIVE_AUDIO_RECORD_FORMAT_WAV_PCM16(1),
  NATIVE_AUDIO_RECORD_FORMAT_OPUS_OGG(2);

  final int value;
  const native_audio_record_format_t(this.value);
  static native_audio_record_format_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_audio_record_format_t: $value',
    ),
  );
}

enum native_audio_recorder_state_t {
  NATIVE_AUDIO_RECORDER_STATE_IDLE(0),
  NATIVE_AUDIO_RECORDER_STATE_RECORDING(1),
  NATIVE_AUDIO_RECORDER_STATE_PAUSED(2),
  NATIVE_AUDIO_RECORDER_STATE_STOPPING(3),
  NATIVE_AUDIO_RECORDER_STATE_ERROR(4);

  final int value;
  const native_audio_recorder_state_t(this.value);
  static native_audio_recorder_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_recorder_state_t: $value',
        ),
      );
}

final class native_audio_file_record_options_t extends Struct {
  external Pointer<Char> output_path;
  @UnsignedInt()
  external int formatAsInt;
  native_audio_record_format_t get format =>
      native_audio_record_format_t.fromValue(formatAsInt);
  set format(native_audio_record_format_t value) => formatAsInt = value.value;
  @Int()
  external int sample_rate;
  @Int()
  external int channels;
  @Int()
  external int bit_rate;
  @Int()
  external int meter_interval_ms;
}

final class native_audio_stream_record_options_t extends Struct {
  @Int()
  external int sample_rate;
  @Int()
  external int channels;
  @Int()
  external int frame_duration_ms;
  @Int()
  external int meter_interval_ms;
}

typedef native_audio_recorder_t = Uint64;
const int NATIVE_INVALID_AUDIO_RECORDER = 0;

enum native_audio_recorder_event_type_t {
  NATIVE_AUDIO_RECORDER_EVENT_TYPE_STARTED(0),
  NATIVE_AUDIO_RECORDER_EVENT_TYPE_SAMPLES(1),
  NATIVE_AUDIO_RECORDER_EVENT_TYPE_METER(2),
  NATIVE_AUDIO_RECORDER_EVENT_TYPE_COMPLETED(3),
  NATIVE_AUDIO_RECORDER_EVENT_TYPE_CANCELLED(4),
  NATIVE_AUDIO_RECORDER_EVENT_TYPE_FAILED(5);

  final int value;
  const native_audio_recorder_event_type_t(this.value);
  static native_audio_recorder_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_audio_recorder_event_type_t: $value',
        ),
      );
}

final class native_audio_recorder_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_audio_recorder_event_type_t get type =>
      native_audio_recorder_event_type_t.fromValue(typeAsInt);
  set type(native_audio_recorder_event_type_t value) => typeAsInt = value.value;
  external _native_audio_recorder_event_data_t data;
}

final class _native_audio_recorder_event_data_t extends Union {
  external _native_audio_recorder_event_samples_t samples;
  external _native_audio_recorder_event_meter_t meter;
  external _native_audio_recorder_event_completed_t completed;
  external _native_audio_recorder_event_failed_t failed;
}

final class _native_audio_recorder_event_samples_t extends Struct {
  external Pointer<Char> pcm_base64;
  @Int()
  external int sample_rate;
  @Int()
  external int channels;
  @Int()
  external int frame_count;
}

final class _native_audio_recorder_event_meter_t extends Struct {
  @Double()
  external double peak_decibels;
  @Double()
  external double rms_decibels;
}

final class _native_audio_recorder_event_completed_t extends Struct {
  external Pointer<Char> file_path;
  @Double()
  external double duration;
}

final class _native_audio_recorder_event_failed_t extends Struct {
  external Pointer<Char> message;
}

typedef native_audio_recorder_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_audio_recorder_event_t>, Pointer<Void>)
      >
    >;
typedef native_audio_recorder_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_audio_recorder_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_speech_synthesizer_state_t {
  NATIVE_SPEECH_SYNTHESIZER_STATE_IDLE(0),
  NATIVE_SPEECH_SYNTHESIZER_STATE_SPEAKING(1),
  NATIVE_SPEECH_SYNTHESIZER_STATE_PAUSED(2);

  final int value;
  const native_speech_synthesizer_state_t(this.value);
  static native_speech_synthesizer_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_speech_synthesizer_state_t: $value',
        ),
      );
}

final class native_speech_synthesis_options_t extends Struct {
  external Pointer<Char> language;
  external Pointer<Char> voice_id;
  @Double()
  external double rate;
  @Double()
  external double pitch;
  @Double()
  external double volume;
}

typedef native_speech_voice_t = Uint64;
const int NATIVE_INVALID_SPEECH_VOICE = 0;

final class native_speech_voice_list_t extends Struct {
  external Pointer<native_speech_voice_t> speech_voices;
  @Long()
  external int count;
}

typedef native_speech_synthesizer_t = Uint64;
const int NATIVE_INVALID_SPEECH_SYNTHESIZER = 0;

enum native_speech_synthesizer_event_type_t {
  NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_STATE_CHANGED(0),
  NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_COMPLETED(1),
  NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_CANCELLED(2),
  NATIVE_SPEECH_SYNTHESIZER_EVENT_TYPE_FAILED(3);

  final int value;
  const native_speech_synthesizer_event_type_t(this.value);
  static native_speech_synthesizer_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_speech_synthesizer_event_type_t: $value',
        ),
      );
}

final class native_speech_synthesizer_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_speech_synthesizer_event_type_t get type =>
      native_speech_synthesizer_event_type_t.fromValue(typeAsInt);
  set type(native_speech_synthesizer_event_type_t value) =>
      typeAsInt = value.value;
  external _native_speech_synthesizer_event_data_t data;
}

final class _native_speech_synthesizer_event_data_t extends Union {
  external _native_speech_synthesizer_event_state_changed_t state_changed;
  external _native_speech_synthesizer_event_failed_t failed;
}

final class _native_speech_synthesizer_event_state_changed_t extends Struct {
  @UnsignedInt()
  external int stateAsInt;
  native_speech_synthesizer_state_t get state =>
      native_speech_synthesizer_state_t.fromValue(stateAsInt);
  set state(native_speech_synthesizer_state_t value) =>
      stateAsInt = value.value;
}

final class _native_speech_synthesizer_event_failed_t extends Struct {
  external Pointer<Char> message;
}

typedef native_speech_synthesizer_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_speech_synthesizer_event_t>, Pointer<Void>)
      >
    >;
typedef native_speech_synthesizer_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_speech_synthesizer_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_speech_authorization_status_t {
  NATIVE_SPEECH_AUTHORIZATION_STATUS_NOT_DETERMINED(0),
  NATIVE_SPEECH_AUTHORIZATION_STATUS_AUTHORIZED(1),
  NATIVE_SPEECH_AUTHORIZATION_STATUS_DENIED(2),
  NATIVE_SPEECH_AUTHORIZATION_STATUS_UNAVAILABLE(3);

  final int value;
  const native_speech_authorization_status_t(this.value);
  static native_speech_authorization_status_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_speech_authorization_status_t: $value',
        ),
      );
}

enum native_speech_recognizer_error_code_t {
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_NONE(0),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_MICROPHONE_PERMISSION_DENIED(1),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_SPEECH_PERMISSION_DENIED(2),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_UNSUPPORTED_PLATFORM(3),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_LANGUAGE_UNSUPPORTED(4),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_RECOGNIZER_UNAVAILABLE(5),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_AUDIO_INPUT_UNAVAILABLE(6),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_START_FAILED(7),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_INTERRUPTED(8),
  NATIVE_SPEECH_RECOGNIZER_ERROR_CODE_RECOGNITION_FAILED(9);

  final int value;
  const native_speech_recognizer_error_code_t(this.value);
  static native_speech_recognizer_error_code_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_speech_recognizer_error_code_t: $value',
        ),
      );
}

typedef native_speech_recognizer_request_authorization_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_speech_authorization_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_speech_authorization_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_speech_authorization_status_t get status =>
      native_speech_authorization_status_t.fromValue(statusAsInt);
  set status(native_speech_authorization_status_t value) =>
      statusAsInt = value.value;
}

final class native_speech_recognition_options_t extends Struct {
  external Pointer<Char> language;
  @Bool()
  external bool report_partial_results;
  @Bool()
  external bool enable_audio_level;
}

typedef native_speech_recognizer_t = Uint64;
const int NATIVE_INVALID_SPEECH_RECOGNIZER = 0;

enum native_speech_recognizer_event_type_t {
  NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_PARTIAL(0),
  NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FINAL(1),
  NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_AUDIO_LEVEL(2),
  NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_INTERRUPTED(3),
  NATIVE_SPEECH_RECOGNIZER_EVENT_TYPE_SPEECH_RECOGNITION_FAILED(4);

  final int value;
  const native_speech_recognizer_event_type_t(this.value);
  static native_speech_recognizer_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_speech_recognizer_event_type_t: $value',
        ),
      );
}

final class native_speech_recognizer_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_speech_recognizer_event_type_t get type =>
      native_speech_recognizer_event_type_t.fromValue(typeAsInt);
  set type(native_speech_recognizer_event_type_t value) =>
      typeAsInt = value.value;
  external _native_speech_recognizer_event_data_t data;
}

final class _native_speech_recognizer_event_data_t extends Union {
  external _native_speech_recognizer_event_speech_recognition_partial_t
  speech_recognition_partial;
  external _native_speech_recognizer_event_speech_recognition_final_t
  speech_recognition_final;
  external _native_speech_recognizer_event_speech_recognition_audio_level_t
  speech_recognition_audio_level;
  external _native_speech_recognizer_event_speech_recognition_interrupted_t
  speech_recognition_interrupted;
  external _native_speech_recognizer_event_speech_recognition_failed_t
  speech_recognition_failed;
}

final class _native_speech_recognizer_event_speech_recognition_partial_t
    extends Struct {
  external Pointer<Char> transcript;
}

final class _native_speech_recognizer_event_speech_recognition_final_t
    extends Struct {
  external Pointer<Char> transcript;
}

final class _native_speech_recognizer_event_speech_recognition_audio_level_t
    extends Struct {
  @Double()
  external double level;
}

final class _native_speech_recognizer_event_speech_recognition_interrupted_t
    extends Struct {
  external Pointer<Char> partial_transcript;
}

final class _native_speech_recognizer_event_speech_recognition_failed_t
    extends Struct {
  @UnsignedInt()
  external int error_codeAsInt;
  native_speech_recognizer_error_code_t get error_code =>
      native_speech_recognizer_error_code_t.fromValue(error_codeAsInt);
  set error_code(native_speech_recognizer_error_code_t value) =>
      error_codeAsInt = value.value;
  external Pointer<Char> error_message;
  external Pointer<Char> partial_transcript;
}

typedef native_speech_recognizer_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_speech_recognizer_event_t>, Pointer<Void>)
      >
    >;
typedef native_speech_recognizer_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_speech_recognizer_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_haptic_impact_style_t {
  NATIVE_HAPTIC_IMPACT_STYLE_MEDIUM(0),
  NATIVE_HAPTIC_IMPACT_STYLE_LIGHT(1),
  NATIVE_HAPTIC_IMPACT_STYLE_HEAVY(2),
  NATIVE_HAPTIC_IMPACT_STYLE_SOFT(3),
  NATIVE_HAPTIC_IMPACT_STYLE_RIGID(4);

  final int value;
  const native_haptic_impact_style_t(this.value);
  static native_haptic_impact_style_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_haptic_impact_style_t: $value',
    ),
  );
}

enum native_haptic_notification_type_t {
  NATIVE_HAPTIC_NOTIFICATION_TYPE_SUCCESS(0),
  NATIVE_HAPTIC_NOTIFICATION_TYPE_WARNING(1),
  NATIVE_HAPTIC_NOTIFICATION_TYPE_ERROR(2);

  final int value;
  const native_haptic_notification_type_t(this.value);
  static native_haptic_notification_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_haptic_notification_type_t: $value',
        ),
      );
}

enum native_share_status_t {
  NATIVE_SHARE_STATUS_NONE(0),
  NATIVE_SHARE_STATUS_COMPLETED(1),
  NATIVE_SHARE_STATUS_CANCELED(2),
  NATIVE_SHARE_STATUS_FAILED(3),
  NATIVE_SHARE_STATUS_UNSUPPORTED(4);

  final int value;
  const native_share_status_t(this.value);
  static native_share_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_share_status_t: $value'),
  );
}

typedef native_share_manager_share_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_share_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_share_manager_share_anchored_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_share_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_share_content_t extends Struct {
  external Pointer<Char> text;
  external Pointer<Char> url;
  external Pointer<Char> title;
  @native_image_t()
  external int image;
  external native_string_list_t file_paths;
  external Pointer<Char> mime_type;
  @native_window_t()
  external int parent_window;
}

final class native_share_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_share_status_t get status =>
      native_share_status_t.fromValue(statusAsInt);
  set status(native_share_status_t value) => statusAsInt = value.value;
  external Pointer<Char> chosen_target;
  external Pointer<Char> error_message;
}

enum native_media_playback_state_t {
  NATIVE_MEDIA_PLAYBACK_STATE_NONE(0),
  NATIVE_MEDIA_PLAYBACK_STATE_STOPPED(1),
  NATIVE_MEDIA_PLAYBACK_STATE_PAUSED(2),
  NATIVE_MEDIA_PLAYBACK_STATE_PLAYING(3),
  NATIVE_MEDIA_PLAYBACK_STATE_BUFFERING(4);

  final int value;
  const native_media_playback_state_t(this.value);
  static native_media_playback_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_media_playback_state_t: $value',
        ),
      );
}

enum native_media_remote_command_t {
  NATIVE_MEDIA_REMOTE_COMMAND_NONE(0),
  NATIVE_MEDIA_REMOTE_COMMAND_PLAY(1),
  NATIVE_MEDIA_REMOTE_COMMAND_PAUSE(2),
  NATIVE_MEDIA_REMOTE_COMMAND_TOGGLE_PLAY_PAUSE(3),
  NATIVE_MEDIA_REMOTE_COMMAND_STOP(4),
  NATIVE_MEDIA_REMOTE_COMMAND_NEXT_TRACK(5),
  NATIVE_MEDIA_REMOTE_COMMAND_PREVIOUS_TRACK(6),
  NATIVE_MEDIA_REMOTE_COMMAND_SEEK_FORWARD(7),
  NATIVE_MEDIA_REMOTE_COMMAND_SEEK_BACKWARD(8),
  NATIVE_MEDIA_REMOTE_COMMAND_SEEK_TO(9);

  final int value;
  const native_media_remote_command_t(this.value);
  static native_media_remote_command_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_media_remote_command_t: $value',
        ),
      );
}

final class native_now_playing_metadata_t extends Struct {
  external Pointer<Char> title;
  external Pointer<Char> artist;
  external Pointer<Char> album;
  @Double()
  external double duration_seconds;
  @Double()
  external double elapsed_seconds;
  @Double()
  external double playback_rate;
  @native_image_t()
  external int artwork;
}

enum native_media_session_event_type_t {
  NATIVE_MEDIA_SESSION_EVENT_TYPE_MEDIA_REMOTE_COMMAND(0);

  final int value;
  const native_media_session_event_type_t(this.value);
  static native_media_session_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_media_session_event_type_t: $value',
        ),
      );
}

final class native_media_session_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_media_session_event_type_t get type =>
      native_media_session_event_type_t.fromValue(typeAsInt);
  set type(native_media_session_event_type_t value) => typeAsInt = value.value;
  external _native_media_session_event_data_t data;
}

final class _native_media_session_event_data_t extends Union {
  external _native_media_session_event_media_remote_command_t
  media_remote_command;
}

final class _native_media_session_event_media_remote_command_t extends Struct {
  @UnsignedInt()
  external int commandAsInt;
  native_media_remote_command_t get command =>
      native_media_remote_command_t.fromValue(commandAsInt);
  set command(native_media_remote_command_t value) =>
      commandAsInt = value.value;
  @Double()
  external double seek_position_seconds;
}

typedef native_media_session_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_media_session_event_t>, Pointer<Void>)
      >
    >;
typedef native_media_session_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_media_session_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_ble_adapter_state_t {
  NATIVE_BLE_ADAPTER_STATE_UNKNOWN(0),
  NATIVE_BLE_ADAPTER_STATE_UNSUPPORTED(1),
  NATIVE_BLE_ADAPTER_STATE_UNAUTHORIZED(2),
  NATIVE_BLE_ADAPTER_STATE_POWERED_OFF(3),
  NATIVE_BLE_ADAPTER_STATE_POWERED_ON(4);

  final int value;
  const native_ble_adapter_state_t(this.value);
  static native_ble_adapter_state_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_ble_adapter_state_t: $value',
    ),
  );
}

enum native_ble_connection_state_t {
  NATIVE_BLE_CONNECTION_STATE_DISCONNECTED(0),
  NATIVE_BLE_CONNECTION_STATE_CONNECTING(1),
  NATIVE_BLE_CONNECTION_STATE_CONNECTED(2),
  NATIVE_BLE_CONNECTION_STATE_DISCONNECTING(3);

  final int value;
  const native_ble_connection_state_t(this.value);
  static native_ble_connection_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_ble_connection_state_t: $value',
        ),
      );
}

typedef native_ble_peripheral_connect_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_ble_peripheral_discover_services_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<native_string_list_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_ble_peripheral_discover_characteristics_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<native_string_list_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_ble_peripheral_read_characteristic_base64_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Bool,
          Pointer<Char>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_ble_peripheral_write_characteristic_base64_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_ble_peripheral_set_characteristic_notification_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_ble_peripheral_t = Uint64;
const int NATIVE_INVALID_BLE_PERIPHERAL = 0;

final class native_ble_peripheral_list_t extends Struct {
  external Pointer<native_ble_peripheral_t> ble_peripherals;
  @Long()
  external int count;
}

enum native_ble_peripheral_event_type_t {
  NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CONNECTION_STATE_CHANGED(0),
  NATIVE_BLE_PERIPHERAL_EVENT_TYPE_BLE_CHARACTERISTIC_CHANGED(1);

  final int value;
  const native_ble_peripheral_event_type_t(this.value);
  static native_ble_peripheral_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_ble_peripheral_event_type_t: $value',
        ),
      );
}

final class native_ble_peripheral_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_ble_peripheral_event_type_t get type =>
      native_ble_peripheral_event_type_t.fromValue(typeAsInt);
  set type(native_ble_peripheral_event_type_t value) => typeAsInt = value.value;
  external _native_ble_peripheral_event_data_t data;
}

final class _native_ble_peripheral_event_data_t extends Union {
  external _native_ble_peripheral_event_ble_connection_state_changed_t
  ble_connection_state_changed;
  external _native_ble_peripheral_event_ble_characteristic_changed_t
  ble_characteristic_changed;
}

final class _native_ble_peripheral_event_ble_connection_state_changed_t
    extends Struct {
  @UnsignedInt()
  external int stateAsInt;
  native_ble_connection_state_t get state =>
      native_ble_connection_state_t.fromValue(stateAsInt);
  set state(native_ble_connection_state_t value) => stateAsInt = value.value;
}

final class _native_ble_peripheral_event_ble_characteristic_changed_t
    extends Struct {
  external Pointer<Char> service_uuid;
  external Pointer<Char> characteristic_uuid;
  external Pointer<Char> value_base64;
}

typedef native_ble_peripheral_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_ble_peripheral_event_t>, Pointer<Void>)
      >
    >;
typedef native_ble_peripheral_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_ble_peripheral_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_ble_event_type_t {
  NATIVE_BLE_EVENT_TYPE_STATE_CHANGED(0),
  NATIVE_BLE_EVENT_TYPE_PERIPHERAL_DISCOVERED(1);

  final int value;
  const native_ble_event_type_t(this.value);
  static native_ble_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_ble_event_type_t: $value',
    ),
  );
}

final class native_ble_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_ble_event_type_t get type =>
      native_ble_event_type_t.fromValue(typeAsInt);
  set type(native_ble_event_type_t value) => typeAsInt = value.value;
  external _native_ble_event_data_t data;
}

final class _native_ble_event_data_t extends Union {
  external _native_ble_event_state_changed_t state_changed;
  external _native_ble_event_peripheral_discovered_t peripheral_discovered;
}

final class _native_ble_event_state_changed_t extends Struct {
  @UnsignedInt()
  external int stateAsInt;
  native_ble_adapter_state_t get state =>
      native_ble_adapter_state_t.fromValue(stateAsInt);
  set state(native_ble_adapter_state_t value) => stateAsInt = value.value;
}

final class _native_ble_event_peripheral_discovered_t extends Struct {
  @native_ble_peripheral_t()
  external int peripheral;
  @Int()
  external int rssi;
  external native_string_list_t service_uuids;
}

typedef native_ble_event_callback_t =
    Pointer<
      NativeFunction<Void Function(Pointer<native_ble_event_t>, Pointer<Void>)>
    >;
typedef native_ble_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_ble_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_nfc_tnf_type_t {
  NATIVE_NFC_TNF_TYPE_EMPTY(0),
  NATIVE_NFC_TNF_TYPE_WELL_KNOWN(1),
  NATIVE_NFC_TNF_TYPE_MIME_MEDIA(2),
  NATIVE_NFC_TNF_TYPE_ABSOLUTE_URI(3),
  NATIVE_NFC_TNF_TYPE_EXTERNAL(4),
  NATIVE_NFC_TNF_TYPE_UNKNOWN(5),
  NATIVE_NFC_TNF_TYPE_UNCHANGED(6);

  final int value;
  const native_nfc_tnf_type_t(this.value);
  static native_nfc_tnf_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_nfc_tnf_type_t: $value'),
  );
}

enum native_nfc_session_stop_reason_t {
  NATIVE_NFC_SESSION_STOP_REASON_USER_CANCELLED(0),
  NATIVE_NFC_SESSION_STOP_REASON_COMPLETED(1),
  NATIVE_NFC_SESSION_STOP_REASON_TIMEOUT(2),
  NATIVE_NFC_SESSION_STOP_REASON_SYSTEM_ERROR(3),
  NATIVE_NFC_SESSION_STOP_REASON_UNSUPPORTED(4);

  final int value;
  const native_nfc_session_stop_reason_t(this.value);
  static native_nfc_session_stop_reason_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_nfc_session_stop_reason_t: $value',
        ),
      );
}

typedef native_nfc_tag_write_ndef_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;

final class native_nfc_ndef_record_t extends Struct {
  @UnsignedInt()
  external int tnfAsInt;
  native_nfc_tnf_type_t get tnf => native_nfc_tnf_type_t.fromValue(tnfAsInt);
  set tnf(native_nfc_tnf_type_t value) => tnfAsInt = value.value;
  external Pointer<Char> type_base64;
  external Pointer<Char> id_base64;
  external Pointer<Char> payload_base64;
  external Pointer<Char> decoded_text_or_uri;
}

typedef native_nfc_tag_t = Uint64;
const int NATIVE_INVALID_NFC_TAG = 0;

enum native_nfc_event_type_t {
  NATIVE_NFC_EVENT_TYPE_TAG_DISCOVERED(0),
  NATIVE_NFC_EVENT_TYPE_SESSION_STOPPED(1);

  final int value;
  const native_nfc_event_type_t(this.value);
  static native_nfc_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_nfc_event_type_t: $value',
    ),
  );
}

final class native_nfc_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_nfc_event_type_t get type =>
      native_nfc_event_type_t.fromValue(typeAsInt);
  set type(native_nfc_event_type_t value) => typeAsInt = value.value;
  external _native_nfc_event_data_t data;
}

final class _native_nfc_event_data_t extends Union {
  external _native_nfc_event_tag_discovered_t tag_discovered;
  external _native_nfc_event_session_stopped_t session_stopped;
}

final class _native_nfc_event_tag_discovered_t extends Struct {
  @native_nfc_tag_t()
  external int tag;
}

final class _native_nfc_event_session_stopped_t extends Struct {
  @UnsignedInt()
  external int reasonAsInt;
  native_nfc_session_stop_reason_t get reason =>
      native_nfc_session_stop_reason_t.fromValue(reasonAsInt);
  set reason(native_nfc_session_stop_reason_t value) =>
      reasonAsInt = value.value;
  external Pointer<Char> message;
}

typedef native_nfc_event_callback_t =
    Pointer<
      NativeFunction<Void Function(Pointer<native_nfc_event_t>, Pointer<Void>)>
    >;
typedef native_nfc_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_nfc_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_background_task_id_t = UnsignedLongLong;
typedef native_background_task_manager_begin_task_callback_t =
    Pointer<NativeFunction<Void Function(Pointer<Void>)>>;
typedef native_window_shape_t = Uint64;
const int NATIVE_INVALID_WINDOW_SHAPE = 0;
typedef native_window_shadow_t = Uint64;
const int NATIVE_INVALID_WINDOW_SHADOW = 0;
typedef native_view_id_t = UnsignedInt;

enum native_view_layout_t {
  NATIVE_VIEW_LAYOUT_ABSOLUTE(0),
  NATIVE_VIEW_LAYOUT_ROW(1),
  NATIVE_VIEW_LAYOUT_COLUMN(2);

  final int value;
  const native_view_layout_t(this.value);
  static native_view_layout_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_view_layout_t: $value'),
  );
}

enum native_view_alignment_t {
  NATIVE_VIEW_ALIGNMENT_STRETCH(0),
  NATIVE_VIEW_ALIGNMENT_START(1),
  NATIVE_VIEW_ALIGNMENT_CENTER(2),
  NATIVE_VIEW_ALIGNMENT_END(3);

  final int value;
  const native_view_alignment_t(this.value);
  static native_view_alignment_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_view_alignment_t: $value',
    ),
  );
}

enum native_text_alignment_t {
  NATIVE_TEXT_ALIGNMENT_START(0),
  NATIVE_TEXT_ALIGNMENT_CENTER(1),
  NATIVE_TEXT_ALIGNMENT_END(2);

  final int value;
  const native_text_alignment_t(this.value);
  static native_text_alignment_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_text_alignment_t: $value',
    ),
  );
}

enum native_text_vertical_alignment_t {
  NATIVE_TEXT_VERTICAL_ALIGNMENT_TOP(0),
  NATIVE_TEXT_VERTICAL_ALIGNMENT_CENTER(1),
  NATIVE_TEXT_VERTICAL_ALIGNMENT_BOTTOM(2);

  final int value;
  const native_text_vertical_alignment_t(this.value);
  static native_text_vertical_alignment_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_text_vertical_alignment_t: $value',
        ),
      );
}

enum native_text_truncation_mode_t {
  NATIVE_TEXT_TRUNCATION_MODE_TAIL(0),
  NATIVE_TEXT_TRUNCATION_MODE_HEAD(1),
  NATIVE_TEXT_TRUNCATION_MODE_MIDDLE(2),
  NATIVE_TEXT_TRUNCATION_MODE_NONE(3);

  final int value;
  const native_text_truncation_mode_t(this.value);
  static native_text_truncation_mode_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_text_truncation_mode_t: $value',
        ),
      );
}

enum native_view_cursor_t {
  NATIVE_VIEW_CURSOR_INHERIT(0),
  NATIVE_VIEW_CURSOR_DEFAULT(1),
  NATIVE_VIEW_CURSOR_POINTER(2),
  NATIVE_VIEW_CURSOR_TEXT(3),
  NATIVE_VIEW_CURSOR_CROSSHAIR(4),
  NATIVE_VIEW_CURSOR_GRAB(5),
  NATIVE_VIEW_CURSOR_GRABBING(6),
  NATIVE_VIEW_CURSOR_RESIZE_HORIZONTAL(7),
  NATIVE_VIEW_CURSOR_RESIZE_VERTICAL(8),
  NATIVE_VIEW_CURSOR_NOT_ALLOWED(9);

  final int value;
  const native_view_cursor_t(this.value);
  static native_view_cursor_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_view_cursor_t: $value'),
  );
}

enum native_view_backend_t {
  NATIVE_VIEW_BACKEND_NATIVE(0),
  NATIVE_VIEW_BACKEND_WIN_UI3(1);

  final int value;
  const native_view_backend_t(this.value);
  static native_view_backend_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_view_backend_t: $value'),
  );
}

enum native_text_ink_metrics_source_t {
  NATIVE_TEXT_INK_METRICS_SOURCE_UNAVAILABLE(0),
  NATIVE_TEXT_INK_METRICS_SOURCE_NATIVE_GLYPH_BOUNDS(1),
  NATIVE_TEXT_INK_METRICS_SOURCE_NATIVE_OVERHANG(2);

  final int value;
  const native_text_ink_metrics_source_t(this.value);
  static native_text_ink_metrics_source_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_text_ink_metrics_source_t: $value',
        ),
      );
}

enum native_view_feature_t {
  NATIVE_VIEW_FEATURE_FIXED_LINE_HEIGHT(0),
  NATIVE_VIEW_FEATURE_TEXT_TRUNCATION(1),
  NATIVE_VIEW_FEATURE_FONT_WEIGHT_RESOLUTION(2),
  NATIVE_VIEW_FEATURE_ROUNDED_CORNER_CLIPPING(3),
  NATIVE_VIEW_FEATURE_ANTIALIASING(4),
  NATIVE_VIEW_FEATURE_PARTIAL_CAPTURE(5),
  NATIVE_VIEW_FEATURE_FRAME_NOTIFICATION(6);

  final int value;
  const native_view_feature_t(this.value);
  static native_view_feature_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_view_feature_t: $value'),
  );
}

enum native_view_feature_support_t {
  NATIVE_VIEW_FEATURE_SUPPORT_UNKNOWN(0),
  NATIVE_VIEW_FEATURE_SUPPORT_NATIVE(1),
  NATIVE_VIEW_FEATURE_SUPPORT_APPROXIMATE(2),
  NATIVE_VIEW_FEATURE_SUPPORT_STORED_ONLY(3),
  NATIVE_VIEW_FEATURE_SUPPORT_UNAVAILABLE(4);

  final int value;
  const native_view_feature_support_t(this.value);
  static native_view_feature_support_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_view_feature_support_t: $value',
        ),
      );
}

enum native_control_kind_t {
  NATIVE_CONTROL_KIND_BUTTON(0),
  NATIVE_CONTROL_KIND_CHECKBOX(1),
  NATIVE_CONTROL_KIND_PICKER(2);

  final int value;
  const native_control_kind_t(this.value);
  static native_control_kind_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_control_kind_t: $value'),
  );
}

enum native_view_pointer_event_kind_t {
  NATIVE_VIEW_POINTER_EVENT_KIND_DOWN(0),
  NATIVE_VIEW_POINTER_EVENT_KIND_MOVE(1),
  NATIVE_VIEW_POINTER_EVENT_KIND_UP(2),
  NATIVE_VIEW_POINTER_EVENT_KIND_CANCEL(3),
  NATIVE_VIEW_POINTER_EVENT_KIND_ENTER(4),
  NATIVE_VIEW_POINTER_EVENT_KIND_LEAVE(5),
  NATIVE_VIEW_POINTER_EVENT_KIND_SECONDARY_DOWN(6);

  final int value;
  const native_view_pointer_event_kind_t(this.value);
  static native_view_pointer_event_kind_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_view_pointer_event_kind_t: $value',
        ),
      );
}

enum native_view_state_value_t {
  NATIVE_VIEW_STATE_VALUE_UNSUPPORTED(0),
  NATIVE_VIEW_STATE_VALUE_NOT_APPLICABLE(1),
  NATIVE_VIEW_STATE_VALUE_INACTIVE(2),
  NATIVE_VIEW_STATE_VALUE_ACTIVE(3);

  final int value;
  const native_view_state_value_t(this.value);
  static native_view_state_value_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_view_state_value_t: $value',
    ),
  );
}

enum native_text_view_submit_mode_t {
  NATIVE_TEXT_VIEW_SUBMIT_MODE_NEWLINE(0),
  NATIVE_TEXT_VIEW_SUBMIT_MODE_RETURN(1),
  NATIVE_TEXT_VIEW_SUBMIT_MODE_COMMAND_RETURN(2);

  final int value;
  const native_text_view_submit_mode_t(this.value);
  static native_text_view_submit_mode_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_text_view_submit_mode_t: $value',
        ),
      );
}

enum native_view_frame_stage_t {
  NATIVE_VIEW_FRAME_STAGE_NONE(0),
  NATIVE_VIEW_FRAME_STAGE_LAYOUT_COMMITTED(1),
  NATIVE_VIEW_FRAME_STAGE_PAINTED(2),
  NATIVE_VIEW_FRAME_STAGE_PRESENTED(3),
  NATIVE_VIEW_FRAME_STAGE_CAPTURABLE(4);

  final int value;
  const native_view_frame_stage_t(this.value);
  static native_view_frame_stage_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_view_frame_stage_t: $value',
    ),
  );
}

enum native_view_frame_notification_status_t {
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_NONE(0),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_COMPLETED(1),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_COALESCED(2),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_WINDOW_HIDDEN(3),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_WINDOW_MINIMIZED(4),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_WINDOW_CLOSED(5),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_VIEW_DETACHED(6),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_UNSUPPORTED(7),
  NATIVE_VIEW_FRAME_NOTIFICATION_STATUS_UNAVAILABLE(8);

  final int value;
  const native_view_frame_notification_status_t(this.value);
  static native_view_frame_notification_status_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_view_frame_notification_status_t: $value',
        ),
      );
}

final class native_text_range_t extends Struct {
  @UnsignedLong()
  external int start;
  @UnsignedLong()
  external int length;
}

final class native_text_measure_options_t extends Struct {
  external Pointer<Char> font_family;
  @Double()
  external double font_size;
  @Int()
  external int font_weight;
  @Bool()
  external bool italic;
  @Double()
  external double max_width;
  @Int()
  external int line_limit;
  @Double()
  external double line_spacing;
  @Double()
  external double tracking;
  @UnsignedInt()
  external int truncation_modeAsInt;
  native_text_truncation_mode_t get truncation_mode =>
      native_text_truncation_mode_t.fromValue(truncation_modeAsInt);
  set truncation_mode(native_text_truncation_mode_t value) =>
      truncation_modeAsInt = value.value;
}

final class native_font_metrics_options_t extends Struct {
  external Pointer<Char> font_family;
  @Double()
  external double font_size;
  @Int()
  external int font_weight;
  @Bool()
  external bool italic;
}

final class native_font_metrics_t extends Struct {
  @Bool()
  external bool valid;
  @Bool()
  external bool is_fallback;
  external Pointer<Char> resolved_family;
  @Double()
  external double font_size;
  @Double()
  external double ascent;
  @Double()
  external double descent;
  @Double()
  external double leading;
  @Double()
  external double line_height;
  @Double()
  external double cap_height;
  @Double()
  external double x_height;
}

final class native_view_frame_update_t extends Struct {
  @native_view_id_t()
  external int view_id;
  external native_rectangle_t frame;
}

final class native_text_run_t extends Struct {
  external Pointer<Char> text;
  external Pointer<Char> font_family;
  @Double()
  external double font_size;
  @Int()
  external int font_weight;
  @Bool()
  external bool italic;
  @Bool()
  external bool underline;
  @Bool()
  external bool strikethrough;
  @Bool()
  external bool has_foreground;
  external native_color_t foreground;
  @Double()
  external double tracking;
  @Int()
  external int link_index;
}

final class native_text_layout_options_t extends Struct {
  external Pointer<Char> font_family;
  @Double()
  external double font_size;
  @Int()
  external int font_weight;
  @Bool()
  external bool italic;
  @Double()
  external double max_width;
  @Int()
  external int line_limit;
  @Double()
  external double line_height;
  @Double()
  external double line_spacing;
  @Double()
  external double tracking;
  @Double()
  external double scale_factor;
  @UnsignedInt()
  external int text_alignmentAsInt;
  native_text_alignment_t get text_alignment =>
      native_text_alignment_t.fromValue(text_alignmentAsInt);
  set text_alignment(native_text_alignment_t value) =>
      text_alignmentAsInt = value.value;
}

final class native_text_layout_metrics_t extends Struct {
  @Bool()
  external bool valid;
  @UnsignedInt()
  external int backendAsInt;
  native_view_backend_t get backend =>
      native_view_backend_t.fromValue(backendAsInt);
  set backend(native_view_backend_t value) => backendAsInt = value.value;
  @Double()
  external double scale_factor;
  external native_size_t size;
  @Int()
  external int line_count;
  @Double()
  external double first_baseline;
  @Double()
  external double last_baseline;
  external native_rectangle_t logical_bounds;
  external native_rectangle_t ink_bounds;
  external native_edge_insets_t content_insets;
  external native_edge_insets_t clip_margins;
}

final class native_text_metrics_t extends Struct {
  @Bool()
  external bool valid;
  @UnsignedInt()
  external int backendAsInt;
  native_view_backend_t get backend =>
      native_view_backend_t.fromValue(backendAsInt);
  set backend(native_view_backend_t value) => backendAsInt = value.value;
  @UnsignedInt()
  external int ink_sourceAsInt;
  native_text_ink_metrics_source_t get ink_source =>
      native_text_ink_metrics_source_t.fromValue(ink_sourceAsInt);
  set ink_source(native_text_ink_metrics_source_t value) =>
      ink_sourceAsInt = value.value;
  @Bool()
  external bool has_ink;
  @Bool()
  external bool is_truncated;
  @Int()
  external int line_count;
  @Double()
  external double first_baseline;
  @Double()
  external double last_baseline;
  external native_rectangle_t layout_bounds;
  external native_rectangle_t ink_bounds;
  external native_rectangle_t clipped_ink_bounds;
  external native_edge_insets_t ink_overhang;
  external native_edge_insets_t safety_margin;
  external native_size_t measured_size;
}

final class native_view_text_diagnostics_t extends Struct {
  @Bool()
  external bool is_text_control;
  @Bool()
  external bool available;
  @Bool()
  external bool is_secure;
  external Pointer<Char> requested_font_family;
  @Bool()
  external bool has_actual_font_family;
  external Pointer<Char> actual_font_family;
  @Bool()
  external bool has_font_fallback;
  @Bool()
  external bool is_font_fallback;
  @Bool()
  external bool has_actual_font_weight;
  @Int()
  external int actual_font_weight;
  @Bool()
  external bool has_actual_font_size;
  @Double()
  external double actual_font_size;
  @Bool()
  external bool has_line_count;
  @Int()
  external int line_count;
  @Bool()
  external bool has_baselines;
  @Double()
  external double first_baseline;
  @Double()
  external double last_baseline;
  @Bool()
  external bool has_ink_bounds;
  external native_rectangle_t ink_bounds;
  @Bool()
  external bool has_layout_bounds;
  external native_rectangle_t layout_bounds;
  @Bool()
  external bool has_truncation;
  @Bool()
  external bool is_truncated;
}

final class native_view_diagnostics_t extends Struct {
  @Bool()
  external bool valid;
  @Bool()
  external bool mounted;
  @Bool()
  external bool is_visible;
  @native_view_id_t()
  external int view_id;
  @UnsignedInt()
  external int requested_backendAsInt;
  native_view_backend_t get requested_backend =>
      native_view_backend_t.fromValue(requested_backendAsInt);
  set requested_backend(native_view_backend_t value) =>
      requested_backendAsInt = value.value;
  @UnsignedInt()
  external int actual_backendAsInt;
  native_view_backend_t get actual_backend =>
      native_view_backend_t.fromValue(actual_backendAsInt);
  set actual_backend(native_view_backend_t value) =>
      actual_backendAsInt = value.value;
  @Bool()
  external bool backend_fell_back;
  external Pointer<Char> backend_name;
  @Bool()
  external bool has_window_scale_factor;
  @Double()
  external double window_scale_factor;
  @Bool()
  external bool has_requested_frame;
  external native_rectangle_t requested_frame;
  @Bool()
  external bool has_actual_frame;
  external native_rectangle_t actual_frame;
  @Bool()
  external bool has_bounds_in_root;
  external native_rectangle_t bounds_in_root;
  @Bool()
  external bool has_visible_bounds;
  external native_rectangle_t visible_bounds_in_root;
  @Bool()
  external bool has_screen_bounds;
  external native_rectangle_t screen_bounds;
  @Bool()
  external bool has_visible_screen_bounds;
  external native_rectangle_t visible_screen_bounds;
  @Bool()
  external bool clipped_by_parent;
  @Bool()
  external bool has_parent_clip_bounds;
  external native_rectangle_t parent_clip_bounds_in_root;
  @Bool()
  external bool inside_scroll_viewport;
  @Int()
  external int scroll_viewport_depth;
  @Bool()
  external bool clipped_by_scroll_viewport;
  @Bool()
  external bool has_scroll_viewport_bounds;
  external native_rectangle_t scroll_viewport_bounds_in_root;
  @Bool()
  external bool has_content_overflow;
  @Bool()
  external bool clipped_by_self_overflow;
  @Bool()
  external bool overflows_horizontally;
  @Bool()
  external bool overflows_vertically;
  external native_view_text_diagnostics_t text;
}

final class native_control_measure_options_t extends Struct {
  @UnsignedInt()
  external int kindAsInt;
  native_control_kind_t get kind => native_control_kind_t.fromValue(kindAsInt);
  set kind(native_control_kind_t value) => kindAsInt = value.value;
  external Pointer<Char> text;
  external Pointer<Char> font_family;
  @Double()
  external double font_size;
  @Int()
  external int font_weight;
  @Bool()
  external bool italic;
  @Bool()
  external bool checked;
  @Int()
  external int selected_index;
}

final class native_control_measure_result_t extends Struct {
  @Bool()
  external bool valid;
  @UnsignedInt()
  external int backendAsInt;
  native_view_backend_t get backend =>
      native_view_backend_t.fromValue(backendAsInt);
  set backend(native_view_backend_t value) => backendAsInt = value.value;
  external native_size_t natural_size;
  @Bool()
  external bool has_minimum_size;
  external native_size_t minimum_size;
  @Bool()
  external bool has_content_insets;
  external native_edge_insets_t content_insets;
  @Bool()
  external bool has_baseline;
  @Double()
  external double baseline_from_top;
  @Double()
  external double scale_factor;
}

final class native_view_interaction_state_t extends Struct {
  @UnsignedInt()
  external int hoveredAsInt;
  native_view_state_value_t get hovered =>
      native_view_state_value_t.fromValue(hoveredAsInt);
  set hovered(native_view_state_value_t value) => hoveredAsInt = value.value;
  @UnsignedInt()
  external int pressedAsInt;
  native_view_state_value_t get pressed =>
      native_view_state_value_t.fromValue(pressedAsInt);
  set pressed(native_view_state_value_t value) => pressedAsInt = value.value;
  @UnsignedInt()
  external int disabledAsInt;
  native_view_state_value_t get disabled =>
      native_view_state_value_t.fromValue(disabledAsInt);
  set disabled(native_view_state_value_t value) => disabledAsInt = value.value;
  @UnsignedInt()
  external int focusedAsInt;
  native_view_state_value_t get focused =>
      native_view_state_value_t.fromValue(focusedAsInt);
  set focused(native_view_state_value_t value) => focusedAsInt = value.value;
  @UnsignedInt()
  external int window_focusedAsInt;
  native_view_state_value_t get window_focused =>
      native_view_state_value_t.fromValue(window_focusedAsInt);
  set window_focused(native_view_state_value_t value) =>
      window_focusedAsInt = value.value;
  @UnsignedInt()
  external int checkedAsInt;
  native_view_state_value_t get checked =>
      native_view_state_value_t.fromValue(checkedAsInt);
  set checked(native_view_state_value_t value) => checkedAsInt = value.value;
  @UnsignedInt()
  external int selectedAsInt;
  native_view_state_value_t get selected =>
      native_view_state_value_t.fromValue(selectedAsInt);
  set selected(native_view_state_value_t value) => selectedAsInt = value.value;
}

typedef native_view_t = Uint64;
const int NATIVE_INVALID_VIEW = 0;

final class native_view_list_t extends Struct {
  external Pointer<native_view_t> views;
  @Long()
  external int count;
}

typedef native_label_t = Uint64;
const int NATIVE_INVALID_LABEL = 0;
typedef native_button_t = Uint64;
const int NATIVE_INVALID_BUTTON = 0;
typedef native_text_field_t = Uint64;
const int NATIVE_INVALID_TEXT_FIELD = 0;
typedef native_text_view_t = Uint64;
const int NATIVE_INVALID_TEXT_VIEW = 0;
typedef native_image_view_t = Uint64;
const int NATIVE_INVALID_IMAGE_VIEW = 0;

enum native_view_event_type_t {
  NATIVE_VIEW_EVENT_TYPE_FOCUSED(0),
  NATIVE_VIEW_EVENT_TYPE_BLURRED(1),
  NATIVE_VIEW_EVENT_TYPE_INTERACTION_STATE_CHANGED(2),
  NATIVE_VIEW_EVENT_TYPE_BUTTON_CLICKED(3),
  NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_CHANGED(4),
  NATIVE_VIEW_EVENT_TYPE_TEXT_FIELD_SUBMITTED(5),
  NATIVE_VIEW_EVENT_TYPE_UPDATING(6),
  NATIVE_VIEW_EVENT_TYPE_RESIZED(7),
  NATIVE_VIEW_EVENT_TYPE_POINTER(8),
  NATIVE_VIEW_EVENT_TYPE_SCROLL(9),
  NATIVE_VIEW_EVENT_TYPE_KEY(10),
  NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CHANGED(11),
  NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_SUBMITTED(12),
  NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_CONTENT_HEIGHT_CHANGED(13),
  NATIVE_VIEW_EVENT_TYPE_TEXT_VIEW_PASTE_REQUESTED(14),
  NATIVE_VIEW_EVENT_TYPE_FRAME_NOTIFICATION(15),
  NATIVE_VIEW_EVENT_TYPE_MOUSE_ENTERED(16),
  NATIVE_VIEW_EVENT_TYPE_MOUSE_EXITED(17);

  final int value;
  const native_view_event_type_t(this.value);
  static native_view_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_view_event_type_t: $value',
    ),
  );
}

final class native_view_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_view_event_type_t get type =>
      native_view_event_type_t.fromValue(typeAsInt);
  set type(native_view_event_type_t value) => typeAsInt = value.value;
  @native_view_id_t()
  external int view_id;
  external _native_view_event_data_t data;
}

final class _native_view_event_data_t extends Union {
  external _native_view_event_interaction_state_changed_t
  interaction_state_changed;
  external _native_view_event_text_field_changed_t text_field_changed;
  external _native_view_event_resized_t resized;
  external _native_view_event_pointer_t pointer;
  external _native_view_event_scroll_t scroll;
  external _native_view_event_key_t key;
  external _native_view_event_text_view_changed_t text_view_changed;
  external _native_view_event_text_view_content_height_changed_t
  text_view_content_height_changed;
  external _native_view_event_text_view_paste_requested_t
  text_view_paste_requested;
  external _native_view_event_frame_notification_t frame_notification;
}

final class _native_view_event_interaction_state_changed_t extends Struct {
  external native_view_interaction_state_t state;
}

final class _native_view_event_text_field_changed_t extends Struct {
  external Pointer<Char> text;
}

final class _native_view_event_resized_t extends Struct {
  external native_size_t new_size;
}

final class _native_view_event_pointer_t extends Struct {
  @UnsignedInt()
  external int kindAsInt;
  native_view_pointer_event_kind_t get kind =>
      native_view_pointer_event_kind_t.fromValue(kindAsInt);
  set kind(native_view_pointer_event_kind_t value) => kindAsInt = value.value;
  @Double()
  external double root_x;
  @Double()
  external double root_y;
  @Int()
  external int modifiers;
  @Int()
  external int click_count;
}

final class _native_view_event_scroll_t extends Struct {
  @Double()
  external double root_x;
  @Double()
  external double root_y;
  @Double()
  external double delta_x;
  @Double()
  external double delta_y;
  @Int()
  external int modifiers;
}

final class _native_view_event_key_t extends Struct {
  @Int()
  external int key_code;
  @Bool()
  external bool key_down;
  @Int()
  external int modifiers;
  external Pointer<Char> characters;
  @native_event_request_t()
  external int request;
}

final class _native_view_event_text_view_changed_t extends Struct {
  external Pointer<Char> text;
}

final class _native_view_event_text_view_content_height_changed_t
    extends Struct {
  @Double()
  external double content_height;
}

final class _native_view_event_text_view_paste_requested_t extends Struct {
  @native_event_request_t()
  external int request;
}

final class _native_view_event_frame_notification_t extends Struct {
  @UnsignedLongLong()
  external int update_id;
  @UnsignedLongLong()
  external int presented_update_id;
  @UnsignedInt()
  external int backendAsInt;
  native_view_backend_t get backend =>
      native_view_backend_t.fromValue(backendAsInt);
  set backend(native_view_backend_t value) => backendAsInt = value.value;
  @UnsignedInt()
  external int requested_stageAsInt;
  native_view_frame_stage_t get requested_stage =>
      native_view_frame_stage_t.fromValue(requested_stageAsInt);
  set requested_stage(native_view_frame_stage_t value) =>
      requested_stageAsInt = value.value;
  @UnsignedInt()
  external int reached_stageAsInt;
  native_view_frame_stage_t get reached_stage =>
      native_view_frame_stage_t.fromValue(reached_stageAsInt);
  set reached_stage(native_view_frame_stage_t value) =>
      reached_stageAsInt = value.value;
  @UnsignedInt()
  external int statusAsInt;
  native_view_frame_notification_status_t get status =>
      native_view_frame_notification_status_t.fromValue(statusAsInt);
  set status(native_view_frame_notification_status_t value) =>
      statusAsInt = value.value;
}

typedef native_view_event_callback_t =
    Pointer<
      NativeFunction<Void Function(Pointer<native_view_event_t>, Pointer<Void>)>
    >;
typedef native_view_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_view_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_separator_orientation_t {
  NATIVE_SEPARATOR_ORIENTATION_HORIZONTAL(0),
  NATIVE_SEPARATOR_ORIENTATION_VERTICAL(1);

  final int value;
  const native_separator_orientation_t(this.value);
  static native_separator_orientation_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_separator_orientation_t: $value',
        ),
      );
}

typedef native_toggle_set_changed_handler_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_checkbox_set_changed_handler_callback_t =
    Pointer<NativeFunction<Void Function(Bool, Pointer<Void>)>>;
typedef native_slider_set_value_changed_handler_callback_t =
    Pointer<NativeFunction<Void Function(Double, Pointer<Void>)>>;
typedef native_picker_set_selection_changed_handler_callback_t =
    Pointer<NativeFunction<Void Function(Int, Pointer<Void>)>>;
typedef native_toggle_t = Uint64;
const int NATIVE_INVALID_TOGGLE = 0;
typedef native_checkbox_t = Uint64;
const int NATIVE_INVALID_CHECKBOX = 0;
typedef native_slider_t = Uint64;
const int NATIVE_INVALID_SLIDER = 0;
typedef native_picker_t = Uint64;
const int NATIVE_INVALID_PICKER = 0;
typedef native_progress_bar_t = Uint64;
const int NATIVE_INVALID_PROGRESS_BAR = 0;
typedef native_separator_t = Uint64;
const int NATIVE_INVALID_SEPARATOR = 0;
typedef native_scroll_view_set_scrolled_handler_callback_t =
    Pointer<NativeFunction<Void Function(Double, Double, Pointer<Void>)>>;
typedef native_scroll_view_t = Uint64;
const int NATIVE_INVALID_SCROLL_VIEW = 0;
typedef native_virtual_list_set_bind_slot_handler_callback_t =
    Pointer<NativeFunction<Void Function(LongLong, Int, Pointer<Void>)>>;
typedef native_virtual_list_set_recycle_slot_handler_callback_t =
    Pointer<NativeFunction<Void Function(LongLong, Pointer<Void>)>>;
typedef native_virtual_list_set_teardown_slot_handler_callback_t =
    Pointer<NativeFunction<Void Function(LongLong, Pointer<Void>)>>;
typedef native_virtual_list_set_scrolled_handler_callback_t =
    Pointer<NativeFunction<Void Function(Double, Double, Pointer<Void>)>>;
typedef native_virtual_list_t = Uint64;
const int NATIVE_INVALID_VIRTUAL_LIST = 0;

enum native_stroke_line_cap_t {
  NATIVE_STROKE_LINE_CAP_BUTT(0),
  NATIVE_STROKE_LINE_CAP_ROUND(1),
  NATIVE_STROKE_LINE_CAP_SQUARE(2);

  final int value;
  const native_stroke_line_cap_t(this.value);
  static native_stroke_line_cap_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_stroke_line_cap_t: $value',
    ),
  );
}

enum native_stroke_line_join_t {
  NATIVE_STROKE_LINE_JOIN_MITER(0),
  NATIVE_STROKE_LINE_JOIN_ROUND(1),
  NATIVE_STROKE_LINE_JOIN_BEVEL(2);

  final int value;
  const native_stroke_line_join_t(this.value);
  static native_stroke_line_join_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_stroke_line_join_t: $value',
    ),
  );
}

final class native_path_command_t extends Struct {
  @Int()
  external int op;
  @Double()
  external double x1;
  @Double()
  external double y1;
  @Double()
  external double x2;
  @Double()
  external double y2;
  @Double()
  external double x3;
  @Double()
  external double y3;
}

final class native_gradient_stop_t extends Struct {
  external native_color_t color;
  @Double()
  external double location;
}

final class native_stroke_dash_t extends Struct {
  @Double()
  external double length;
}

final class native_canvas_stroke_style_t extends Struct {
  @Double()
  external double width;
  @UnsignedInt()
  external int line_capAsInt;
  native_stroke_line_cap_t get line_cap =>
      native_stroke_line_cap_t.fromValue(line_capAsInt);
  set line_cap(native_stroke_line_cap_t value) => line_capAsInt = value.value;
  @UnsignedInt()
  external int line_joinAsInt;
  native_stroke_line_join_t get line_join =>
      native_stroke_line_join_t.fromValue(line_joinAsInt);
  set line_join(native_stroke_line_join_t value) =>
      line_joinAsInt = value.value;
  @Double()
  external double miter_limit;
  @Double()
  external double dash_phase;
}

typedef native_canvas_view_t = Uint64;
const int NATIVE_INVALID_CANVAS_VIEW = 0;
typedef native_taskbar_thumbnail_button_id_t = UnsignedInt;

enum native_taskbar_progress_state_t {
  NATIVE_TASKBAR_PROGRESS_STATE_NONE(0),
  NATIVE_TASKBAR_PROGRESS_STATE_INDETERMINATE(1),
  NATIVE_TASKBAR_PROGRESS_STATE_NORMAL(2),
  NATIVE_TASKBAR_PROGRESS_STATE_PAUSED(3),
  NATIVE_TASKBAR_PROGRESS_STATE_ERROR(4);

  final int value;
  const native_taskbar_progress_state_t(this.value);
  static native_taskbar_progress_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_taskbar_progress_state_t: $value',
        ),
      );
}

enum native_taskbar_flash_target_t {
  NATIVE_TASKBAR_FLASH_TARGET_ALL(0),
  NATIVE_TASKBAR_FLASH_TARGET_CAPTION(1),
  NATIVE_TASKBAR_FLASH_TARGET_TASKBAR(2);

  final int value;
  const native_taskbar_flash_target_t(this.value);
  static native_taskbar_flash_target_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_taskbar_flash_target_t: $value',
        ),
      );
}

final class native_taskbar_flash_options_t extends Struct {
  @UnsignedInt()
  external int targetAsInt;
  native_taskbar_flash_target_t get target =>
      native_taskbar_flash_target_t.fromValue(targetAsInt);
  set target(native_taskbar_flash_target_t value) => targetAsInt = value.value;
  @Int()
  external int count;
  @Int()
  external int timeout_ms;
  @Bool()
  external bool stop_on_foreground;
}

typedef native_taskbar_thumbnail_button_t = Uint64;
const int NATIVE_INVALID_TASKBAR_THUMBNAIL_BUTTON = 0;

final class native_taskbar_thumbnail_button_list_t extends Struct {
  external Pointer<native_taskbar_thumbnail_button_t> taskbar_thumbnail_buttons;
  @Long()
  external int count;
}

typedef native_window_taskbar_t = Uint64;
const int NATIVE_INVALID_WINDOW_TASKBAR = 0;

enum native_taskbar_event_type_t {
  NATIVE_TASKBAR_EVENT_TYPE_THUMBNAIL_BUTTON_CLICKED(0);

  final int value;
  const native_taskbar_event_type_t(this.value);
  static native_taskbar_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_taskbar_event_type_t: $value',
    ),
  );
}

final class native_taskbar_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_taskbar_event_type_t get type =>
      native_taskbar_event_type_t.fromValue(typeAsInt);
  set type(native_taskbar_event_type_t value) => typeAsInt = value.value;
  external _native_taskbar_event_data_t data;
}

final class _native_taskbar_event_data_t extends Union {
  external _native_taskbar_event_thumbnail_button_clicked_t
  thumbnail_button_clicked;
}

final class _native_taskbar_event_thumbnail_button_clicked_t extends Struct {
  @native_taskbar_thumbnail_button_id_t()
  external int button_id;
}

typedef native_taskbar_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_taskbar_event_t>, Pointer<Void>)
      >
    >;
typedef native_taskbar_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_taskbar_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_window_id_t = UnsignedInt;
typedef native_window_focus_id_t = UnsignedInt;
typedef native_window_number_t = LongLong;

enum native_brightness_t {
  NATIVE_BRIGHTNESS_SYSTEM(0),
  NATIVE_BRIGHTNESS_LIGHT(1),
  NATIVE_BRIGHTNESS_DARK(2);

  final int value;
  const native_brightness_t(this.value);
  static native_brightness_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_brightness_t: $value'),
  );
}

enum native_title_bar_style_t {
  NATIVE_TITLE_BAR_STYLE_NORMAL(0),
  NATIVE_TITLE_BAR_STYLE_HIDDEN(1),
  NATIVE_TITLE_BAR_STYLE_COMPACT(2);

  final int value;
  const native_title_bar_style_t(this.value);
  static native_title_bar_style_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_title_bar_style_t: $value',
    ),
  );
}

enum native_window_dock_side_t {
  NATIVE_WINDOW_DOCK_SIDE_NONE(0),
  NATIVE_WINDOW_DOCK_SIDE_LEFT(1),
  NATIVE_WINDOW_DOCK_SIDE_RIGHT(2);

  final int value;
  const native_window_dock_side_t(this.value);
  static native_window_dock_side_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_window_dock_side_t: $value',
    ),
  );
}

enum native_window_corner_preference_t {
  NATIVE_WINDOW_CORNER_PREFERENCE_DEFAULT(0),
  NATIVE_WINDOW_CORNER_PREFERENCE_DO_NOT_ROUND(1),
  NATIVE_WINDOW_CORNER_PREFERENCE_ROUND(2),
  NATIVE_WINDOW_CORNER_PREFERENCE_ROUND_SMALL(3);

  final int value;
  const native_window_corner_preference_t(this.value);
  static native_window_corner_preference_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_window_corner_preference_t: $value',
        ),
      );
}

enum native_window_level_t {
  NATIVE_WINDOW_LEVEL_NORMAL(0),
  NATIVE_WINDOW_LEVEL_FLOATING(1),
  NATIVE_WINDOW_LEVEL_STATUS(2),
  NATIVE_WINDOW_LEVEL_SCREEN_SAVER(3);

  final int value;
  const native_window_level_t(this.value);
  static native_window_level_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_window_level_t: $value'),
  );
}

enum native_window_property_t {
  NATIVE_WINDOW_PROPERTY_TITLE(0),
  NATIVE_WINDOW_PROPERTY_RESIZABLE(1),
  NATIVE_WINDOW_PROPERTY_MOVABLE(2),
  NATIVE_WINDOW_PROPERTY_MINIMIZABLE(3),
  NATIVE_WINDOW_PROPERTY_MAXIMIZABLE(4),
  NATIVE_WINDOW_PROPERTY_FULL_SCREENABLE(5),
  NATIVE_WINDOW_PROPERTY_CLOSABLE(6),
  NATIVE_WINDOW_PROPERTY_WINDOW_CONTROL_BUTTONS_VISIBLE(7),
  NATIVE_WINDOW_PROPERTY_ALWAYS_ON_TOP(8),
  NATIVE_WINDOW_PROPERTY_ALWAYS_ON_BOTTOM(9),
  NATIVE_WINDOW_PROPERTY_TITLE_BAR_STYLE(10),
  NATIVE_WINDOW_PROPERTY_FRAMELESS(11);

  final int value;
  const native_window_property_t(this.value);
  static native_window_property_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_window_property_t: $value',
    ),
  );
}

enum native_window_occlusion_state_t {
  NATIVE_WINDOW_OCCLUSION_STATE_UNKNOWN(0),
  NATIVE_WINDOW_OCCLUSION_STATE_VISIBLE(1),
  NATIVE_WINDOW_OCCLUSION_STATE_OCCLUDED(2);

  final int value;
  const native_window_occlusion_state_t(this.value);
  static native_window_occlusion_state_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_window_occlusion_state_t: $value',
        ),
      );
}

enum native_visual_effect_t {
  NATIVE_VISUAL_EFFECT_NONE(0),
  NATIVE_VISUAL_EFFECT_BLUR(1),
  NATIVE_VISUAL_EFFECT_ACRYLIC(2),
  NATIVE_VISUAL_EFFECT_MICA(3),
  NATIVE_VISUAL_EFFECT_MICA_ALT(4),
  NATIVE_VISUAL_EFFECT_HUD(5),
  NATIVE_VISUAL_EFFECT_POPOVER(6),
  NATIVE_VISUAL_EFFECT_MENU(7);

  final int value;
  const native_visual_effect_t(this.value);
  static native_visual_effect_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_visual_effect_t: $value'),
  );
}

enum native_resize_edge_t {
  NATIVE_RESIZE_EDGE_TOP(0),
  NATIVE_RESIZE_EDGE_LEFT(1),
  NATIVE_RESIZE_EDGE_RIGHT(2),
  NATIVE_RESIZE_EDGE_BOTTOM(3),
  NATIVE_RESIZE_EDGE_TOP_LEFT(4),
  NATIVE_RESIZE_EDGE_TOP_RIGHT(5),
  NATIVE_RESIZE_EDGE_BOTTOM_LEFT(6),
  NATIVE_RESIZE_EDGE_BOTTOM_RIGHT(7);

  final int value;
  const native_resize_edge_t(this.value);
  static native_resize_edge_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_resize_edge_t: $value'),
  );
}

enum native_window_orientation_t {
  NATIVE_WINDOW_ORIENTATION_UNSPECIFIED(0),
  NATIVE_WINDOW_ORIENTATION_PORTRAIT(1),
  NATIVE_WINDOW_ORIENTATION_LANDSCAPE(2),
  NATIVE_WINDOW_ORIENTATION_PORTRAIT_INVERTED(3),
  NATIVE_WINDOW_ORIENTATION_LANDSCAPE_INVERTED(4),
  NATIVE_WINDOW_ORIENTATION_SENSOR(5),
  NATIVE_WINDOW_ORIENTATION_SENSOR_LANDSCAPE(6),
  NATIVE_WINDOW_ORIENTATION_USER_LOCKED(7);

  final int value;
  const native_window_orientation_t(this.value);
  static native_window_orientation_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_window_orientation_t: $value',
    ),
  );
}

final class native_popup_window_options_t extends Struct {
  @Bool()
  external bool non_activating;
  @Bool()
  external bool frameless;
  @Bool()
  external bool visible_in_taskbar;
  @Bool()
  external bool light_dismiss;
  @Bool()
  external bool has_shadow;
  @UnsignedInt()
  external int levelAsInt;
  native_window_level_t get level =>
      native_window_level_t.fromValue(levelAsInt);
  set level(native_window_level_t value) => levelAsInt = value.value;
}

typedef native_window_t = Uint64;
const int NATIVE_INVALID_WINDOW = 0;

final class native_window_list_t extends Struct {
  external Pointer<native_window_t> windows;
  @Long()
  external int count;
}

enum native_window_event_type_t {
  NATIVE_WINDOW_EVENT_TYPE_FOCUSED(0),
  NATIVE_WINDOW_EVENT_TYPE_BLURRED(1),
  NATIVE_WINDOW_EVENT_TYPE_MINIMIZED(2),
  NATIVE_WINDOW_EVENT_TYPE_MAXIMIZED(3),
  NATIVE_WINDOW_EVENT_TYPE_RESTORED(4),
  NATIVE_WINDOW_EVENT_TYPE_MOVED(5),
  NATIVE_WINDOW_EVENT_TYPE_RESIZED(6),
  NATIVE_WINDOW_EVENT_TYPE_CREATED(7),
  NATIVE_WINDOW_EVENT_TYPE_CLOSED(8),
  NATIVE_WINDOW_EVENT_TYPE_ENTERED_FULL_SCREEN(9),
  NATIVE_WINDOW_EVENT_TYPE_EXITED_FULL_SCREEN(10),
  NATIVE_WINDOW_EVENT_TYPE_CLOSE_REQUESTED(11),
  NATIVE_WINDOW_EVENT_TYPE_PROPERTY_CHANGED(12),
  NATIVE_WINDOW_EVENT_TYPE_OCCLUSION_CHANGED(13),
  NATIVE_WINDOW_EVENT_TYPE_DOCKED(14),
  NATIVE_WINDOW_EVENT_TYPE_UNDOCKED(15),
  NATIVE_WINDOW_EVENT_TYPE_SCALE_FACTOR_CHANGED(16),
  NATIVE_WINDOW_EVENT_TYPE_DISMISS_REQUESTED(17),
  NATIVE_WINDOW_EVENT_TYPE_MODIFIERS_CHANGED(18),
  NATIVE_WINDOW_EVENT_TYPE_SAFE_AREA_INSETS_CHANGED(19),
  NATIVE_WINDOW_EVENT_TYPE_BECAME_KEY(20),
  NATIVE_WINDOW_EVENT_TYPE_RESIGNED_KEY(21),
  NATIVE_WINDOW_EVENT_TYPE_BECAME_MAIN(22),
  NATIVE_WINDOW_EVENT_TYPE_RESIGNED_MAIN(23),
  NATIVE_WINDOW_EVENT_TYPE_PASTE_REQUESTED(24);

  final int value;
  const native_window_event_type_t(this.value);
  static native_window_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_window_event_type_t: $value',
    ),
  );
}

final class native_window_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_window_event_type_t get type =>
      native_window_event_type_t.fromValue(typeAsInt);
  set type(native_window_event_type_t value) => typeAsInt = value.value;
  @native_window_id_t()
  external int window_id;
  external _native_window_event_data_t data;
}

final class _native_window_event_data_t extends Union {
  external _native_window_event_moved_t moved;
  external _native_window_event_resized_t resized;
  external _native_window_event_close_requested_t close_requested;
  external _native_window_event_property_changed_t property_changed;
  external _native_window_event_occlusion_changed_t occlusion_changed;
  external _native_window_event_docked_t docked;
  external _native_window_event_scale_factor_changed_t scale_factor_changed;
  external _native_window_event_modifiers_changed_t modifiers_changed;
  external _native_window_event_safe_area_insets_changed_t
  safe_area_insets_changed;
}

final class _native_window_event_moved_t extends Struct {
  external native_point_t new_position;
}

final class _native_window_event_resized_t extends Struct {
  external native_size_t new_size;
}

final class _native_window_event_close_requested_t extends Struct {
  @native_event_request_t()
  external int request;
}

final class _native_window_event_property_changed_t extends Struct {
  @UnsignedInt()
  external int propertyAsInt;
  native_window_property_t get property =>
      native_window_property_t.fromValue(propertyAsInt);
  set property(native_window_property_t value) => propertyAsInt = value.value;
}

final class _native_window_event_occlusion_changed_t extends Struct {
  @UnsignedInt()
  external int occlusion_stateAsInt;
  native_window_occlusion_state_t get occlusion_state =>
      native_window_occlusion_state_t.fromValue(occlusion_stateAsInt);
  set occlusion_state(native_window_occlusion_state_t value) =>
      occlusion_stateAsInt = value.value;
}

final class _native_window_event_docked_t extends Struct {
  @UnsignedInt()
  external int sideAsInt;
  native_window_dock_side_t get side =>
      native_window_dock_side_t.fromValue(sideAsInt);
  set side(native_window_dock_side_t value) => sideAsInt = value.value;
}

final class _native_window_event_scale_factor_changed_t extends Struct {
  @Double()
  external double scale_factor;
}

final class _native_window_event_modifiers_changed_t extends Struct {
  @UnsignedInt()
  external int modifiers;
}

final class _native_window_event_safe_area_insets_changed_t extends Struct {
  external native_edge_insets_t safe_area_insets;
  external native_edge_insets_t keyboard_insets;
}

typedef native_window_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_window_event_t>, Pointer<Void>)
      >
    >;
typedef native_window_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_window_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_web_auth_status_t {
  NATIVE_WEB_AUTH_STATUS_COMPLETED(0),
  NATIVE_WEB_AUTH_STATUS_USER_CANCELED(1),
  NATIVE_WEB_AUTH_STATUS_INVALID_URL(2),
  NATIVE_WEB_AUTH_STATUS_PRESENTATION_CONTEXT_MISSING(3),
  NATIVE_WEB_AUTH_STATUS_SESSION_ALREADY_ACTIVE(4),
  NATIVE_WEB_AUTH_STATUS_BROWSER_UNAVAILABLE(5),
  NATIVE_WEB_AUTH_STATUS_FAILED(6);

  final int value;
  const native_web_auth_status_t(this.value);
  static native_web_auth_status_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_web_auth_status_t: $value',
    ),
  );
}

typedef native_web_auth_session_start_callback_t =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_web_auth_result_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

final class native_web_auth_result_t extends Struct {
  @UnsignedInt()
  external int statusAsInt;
  native_web_auth_status_t get status =>
      native_web_auth_status_t.fromValue(statusAsInt);
  set status(native_web_auth_status_t value) => statusAsInt = value.value;
  external Pointer<Char> callback_url;
  external Pointer<Char> error_message;
}

typedef native_web_auth_session_t = Uint64;
const int NATIVE_INVALID_WEB_AUTH_SESSION = 0;
typedef native_window_manager_set_will_show_hook_callback_t =
    Pointer<NativeFunction<Void Function(UnsignedInt, Pointer<Void>)>>;
typedef native_window_manager_set_will_hide_hook_callback_t =
    Pointer<NativeFunction<Void Function(UnsignedInt, Pointer<Void>)>>;
typedef native_window_drag_session_t = Uint64;
const int NATIVE_INVALID_WINDOW_DRAG_SESSION = 0;

enum native_window_drag_event_type_t {
  NATIVE_WINDOW_DRAG_EVENT_TYPE_MOVED(0),
  NATIVE_WINDOW_DRAG_EVENT_TYPE_ENDED(1),
  NATIVE_WINDOW_DRAG_EVENT_TYPE_CANCELLED(2);

  final int value;
  const native_window_drag_event_type_t(this.value);
  static native_window_drag_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_window_drag_event_type_t: $value',
        ),
      );
}

final class native_window_drag_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_window_drag_event_type_t get type =>
      native_window_drag_event_type_t.fromValue(typeAsInt);
  set type(native_window_drag_event_type_t value) => typeAsInt = value.value;
  @native_window_id_t()
  external int window_id;
  external native_point_t cursor_position;
}

typedef native_window_drag_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_window_drag_event_t>, Pointer<Void>)
      >
    >;
typedef native_window_drag_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_window_drag_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_drag_operation_t {
  NATIVE_DRAG_OPERATION_NONE(0),
  NATIVE_DRAG_OPERATION_COPY(1),
  NATIVE_DRAG_OPERATION_MOVE(2),
  NATIVE_DRAG_OPERATION_LINK(3);

  final int value;
  const native_drag_operation_t(this.value);
  static native_drag_operation_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_drag_operation_t: $value',
    ),
  );
}

typedef native_drag_source_t = Uint64;
const int NATIVE_INVALID_DRAG_SOURCE = 0;

enum native_drag_source_event_type_t {
  NATIVE_DRAG_SOURCE_EVENT_TYPE_ENDED(0);

  final int value;
  const native_drag_source_event_type_t(this.value);
  static native_drag_source_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_drag_source_event_type_t: $value',
        ),
      );
}

final class native_drag_source_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_drag_source_event_type_t get type =>
      native_drag_source_event_type_t.fromValue(typeAsInt);
  set type(native_drag_source_event_type_t value) => typeAsInt = value.value;
  @native_window_id_t()
  external int window_id;
  external native_point_t position;
  external _native_drag_source_event_data_t data;
}

final class _native_drag_source_event_data_t extends Union {
  external _native_drag_source_event_ended_t ended;
}

final class _native_drag_source_event_ended_t extends Struct {
  @UnsignedInt()
  external int operationAsInt;
  native_drag_operation_t get operation =>
      native_drag_operation_t.fromValue(operationAsInt);
  set operation(native_drag_operation_t value) => operationAsInt = value.value;
}

typedef native_drag_source_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_drag_source_event_t>, Pointer<Void>)
      >
    >;
typedef native_drag_source_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_drag_source_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_drop_target_t = Uint64;
const int NATIVE_INVALID_DROP_TARGET = 0;

enum native_drop_target_event_type_t {
  NATIVE_DROP_TARGET_EVENT_TYPE_ENTERED(0),
  NATIVE_DROP_TARGET_EVENT_TYPE_MOVED(1),
  NATIVE_DROP_TARGET_EVENT_TYPE_EXITED(2),
  NATIVE_DROP_TARGET_EVENT_TYPE_DROPPED(3),
  NATIVE_DROP_TARGET_EVENT_TYPE_VALIDATING(4),
  NATIVE_DROP_TARGET_EVENT_TYPE_RECEIVING(5),
  NATIVE_DROP_TARGET_EVENT_TYPE_FAILED(6);

  final int value;
  const native_drop_target_event_type_t(this.value);
  static native_drop_target_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_drop_target_event_type_t: $value',
        ),
      );
}

final class native_drop_target_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_drop_target_event_type_t get type =>
      native_drop_target_event_type_t.fromValue(typeAsInt);
  set type(native_drop_target_event_type_t value) => typeAsInt = value.value;
  @native_window_id_t()
  external int window_id;
  external native_point_t position;
  external _native_drop_target_event_data_t data;
}

final class _native_drop_target_event_data_t extends Union {
  external _native_drop_target_event_dropped_t dropped;
  external _native_drop_target_event_failed_t failed;
}

final class _native_drop_target_event_dropped_t extends Struct {
  external native_string_list_t file_paths;
  external Pointer<Char> text;
}

final class _native_drop_target_event_failed_t extends Struct {
  external Pointer<Char> message;
}

typedef native_drop_target_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_drop_target_event_t>, Pointer<Void>)
      >
    >;
typedef native_drop_target_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_drop_target_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;

enum native_positioning_strategy_type_t {
  NATIVE_POSITIONING_STRATEGY_TYPE_ABSOLUTE(0),
  NATIVE_POSITIONING_STRATEGY_TYPE_CURSOR_POSITION(1),
  NATIVE_POSITIONING_STRATEGY_TYPE_RELATIVE(2);

  final int value;
  const native_positioning_strategy_type_t(this.value);
  static native_positioning_strategy_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_positioning_strategy_type_t: $value',
        ),
      );
}

final class native_popup_layout_result_t extends Struct {
  external native_rectangle_t bounds;
  @UnsignedInt()
  external int resolved_edgeAsInt;
  native_placement_t get resolved_edge =>
      native_placement_t.fromValue(resolved_edgeAsInt);
  set resolved_edge(native_placement_t value) =>
      resolved_edgeAsInt = value.value;
  @Double()
  external double arrow_offset;
  @Bool()
  external bool flipped;
}

typedef native_positioning_strategy_t = Uint64;
const int NATIVE_INVALID_POSITIONING_STRATEGY = 0;
typedef native_menu_id_t = UnsignedInt;
typedef native_menu_item_id_t = UnsignedInt;

enum native_menu_item_role_t {
  NATIVE_MENU_ITEM_ROLE_NONE(0),
  NATIVE_MENU_ITEM_ROLE_ABOUT(1),
  NATIVE_MENU_ITEM_ROLE_SERVICES(2),
  NATIVE_MENU_ITEM_ROLE_HIDE(3),
  NATIVE_MENU_ITEM_ROLE_HIDE_OTHERS(4),
  NATIVE_MENU_ITEM_ROLE_SHOW_ALL(5),
  NATIVE_MENU_ITEM_ROLE_QUIT(6),
  NATIVE_MENU_ITEM_ROLE_UNDO(7),
  NATIVE_MENU_ITEM_ROLE_REDO(8),
  NATIVE_MENU_ITEM_ROLE_CUT(9),
  NATIVE_MENU_ITEM_ROLE_COPY(10),
  NATIVE_MENU_ITEM_ROLE_PASTE(11),
  NATIVE_MENU_ITEM_ROLE_PASTE_AND_MATCH_STYLE(12),
  NATIVE_MENU_ITEM_ROLE_DELETE(13),
  NATIVE_MENU_ITEM_ROLE_SELECT_ALL(14),
  NATIVE_MENU_ITEM_ROLE_FIND(15),
  NATIVE_MENU_ITEM_ROLE_FIND_NEXT(16),
  NATIVE_MENU_ITEM_ROLE_FIND_PREVIOUS(17),
  NATIVE_MENU_ITEM_ROLE_USE_SELECTION_FOR_FIND(18),
  NATIVE_MENU_ITEM_ROLE_SPELLING(19),
  NATIVE_MENU_ITEM_ROLE_CHECK_SPELLING(20),
  NATIVE_MENU_ITEM_ROLE_CHECK_SPELLING_WHILE_TYPING(21),
  NATIVE_MENU_ITEM_ROLE_CLOSE_WINDOW(22),
  NATIVE_MENU_ITEM_ROLE_MINIMIZE(23),
  NATIVE_MENU_ITEM_ROLE_ZOOM(24),
  NATIVE_MENU_ITEM_ROLE_TOGGLE_FULL_SCREEN(25),
  NATIVE_MENU_ITEM_ROLE_BRING_ALL_TO_FRONT(26),
  NATIVE_MENU_ITEM_ROLE_WINDOWS(27),
  NATIVE_MENU_ITEM_ROLE_HELP(28),
  NATIVE_MENU_ITEM_ROLE_FIND_AND_REPLACE(29),
  NATIVE_MENU_ITEM_ROLE_JUMP_TO_SELECTION(30),
  NATIVE_MENU_ITEM_ROLE_CHECK_GRAMMAR_WITH_SPELLING(31),
  NATIVE_MENU_ITEM_ROLE_CORRECT_SPELLING_AUTOMATICALLY(32),
  NATIVE_MENU_ITEM_ROLE_SHOW_SUBSTITUTIONS(33),
  NATIVE_MENU_ITEM_ROLE_SMART_COPY_PASTE(34),
  NATIVE_MENU_ITEM_ROLE_SMART_QUOTES(35),
  NATIVE_MENU_ITEM_ROLE_SMART_DASHES(36),
  NATIVE_MENU_ITEM_ROLE_SMART_LINKS(37),
  NATIVE_MENU_ITEM_ROLE_DATA_DETECTORS(38),
  NATIVE_MENU_ITEM_ROLE_TEXT_REPLACEMENT(39),
  NATIVE_MENU_ITEM_ROLE_UPPERCASE(40),
  NATIVE_MENU_ITEM_ROLE_LOWERCASE(41),
  NATIVE_MENU_ITEM_ROLE_CAPITALIZE(42),
  NATIVE_MENU_ITEM_ROLE_START_SPEAKING(43),
  NATIVE_MENU_ITEM_ROLE_STOP_SPEAKING(44);

  final int value;
  const native_menu_item_role_t(this.value);
  static native_menu_item_role_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_menu_item_role_t: $value',
    ),
  );
}

enum native_menu_backend_t {
  NATIVE_MENU_BACKEND_NATIVE(0),
  NATIVE_MENU_BACKEND_WIN_UI3(1);

  final int value;
  const native_menu_backend_t(this.value);
  static native_menu_backend_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_menu_backend_t: $value'),
  );
}

enum native_menu_item_type_t {
  NATIVE_MENU_ITEM_TYPE_NORMAL(0),
  NATIVE_MENU_ITEM_TYPE_CHECKBOX(1),
  NATIVE_MENU_ITEM_TYPE_RADIO(2),
  NATIVE_MENU_ITEM_TYPE_SEPARATOR(3),
  NATIVE_MENU_ITEM_TYPE_SUBMENU(4);

  final int value;
  const native_menu_item_type_t(this.value);
  static native_menu_item_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_menu_item_type_t: $value',
    ),
  );
}

enum native_menu_item_state_t {
  NATIVE_MENU_ITEM_STATE_UNCHECKED(0),
  NATIVE_MENU_ITEM_STATE_CHECKED(1),
  NATIVE_MENU_ITEM_STATE_MIXED(2);

  final int value;
  const native_menu_item_state_t(this.value);
  static native_menu_item_state_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_menu_item_state_t: $value',
    ),
  );
}

typedef native_menu_item_t = Uint64;
const int NATIVE_INVALID_MENU_ITEM = 0;

final class native_menu_item_list_t extends Struct {
  external Pointer<native_menu_item_t> menu_items;
  @Long()
  external int count;
}

typedef native_menu_t = Uint64;
const int NATIVE_INVALID_MENU = 0;

enum native_menu_event_type_t {
  NATIVE_MENU_EVENT_TYPE_OPENED(0),
  NATIVE_MENU_EVENT_TYPE_CLOSED(1),
  NATIVE_MENU_EVENT_TYPE_ITEM_CLICKED(2),
  NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_OPENED(3),
  NATIVE_MENU_EVENT_TYPE_ITEM_SUBMENU_CLOSED(4),
  NATIVE_MENU_EVENT_TYPE_ITEM_VALIDATING(5);

  final int value;
  const native_menu_event_type_t(this.value);
  static native_menu_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_menu_event_type_t: $value',
    ),
  );
}

final class native_menu_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_menu_event_type_t get type =>
      native_menu_event_type_t.fromValue(typeAsInt);
  set type(native_menu_event_type_t value) => typeAsInt = value.value;
  external _native_menu_event_data_t data;
}

final class _native_menu_event_data_t extends Union {
  external _native_menu_event_opened_t opened;
  external _native_menu_event_closed_t closed;
  external _native_menu_event_item_clicked_t item_clicked;
  external _native_menu_event_item_submenu_opened_t item_submenu_opened;
  external _native_menu_event_item_submenu_closed_t item_submenu_closed;
  external _native_menu_event_item_validating_t item_validating;
}

final class _native_menu_event_opened_t extends Struct {
  @native_menu_id_t()
  external int menu_id;
}

final class _native_menu_event_closed_t extends Struct {
  @native_menu_id_t()
  external int menu_id;
}

final class _native_menu_event_item_clicked_t extends Struct {
  @native_menu_item_id_t()
  external int item_id;
}

final class _native_menu_event_item_submenu_opened_t extends Struct {
  @native_menu_item_id_t()
  external int item_id;
}

final class _native_menu_event_item_submenu_closed_t extends Struct {
  @native_menu_item_id_t()
  external int item_id;
}

final class _native_menu_event_item_validating_t extends Struct {
  @native_menu_item_id_t()
  external int item_id;
}

typedef native_menu_event_callback_t =
    Pointer<
      NativeFunction<Void Function(Pointer<native_menu_event_t>, Pointer<Void>)>
    >;
typedef native_menu_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_menu_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_tray_icon_id_t = UnsignedInt;

enum native_context_menu_trigger_t {
  NATIVE_CONTEXT_MENU_TRIGGER_NONE(0),
  NATIVE_CONTEXT_MENU_TRIGGER_CLICKED(1),
  NATIVE_CONTEXT_MENU_TRIGGER_RIGHT_CLICKED(2),
  NATIVE_CONTEXT_MENU_TRIGGER_DOUBLE_CLICKED(3);

  final int value;
  const native_context_menu_trigger_t(this.value);
  static native_context_menu_trigger_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_context_menu_trigger_t: $value',
        ),
      );
}

enum native_tray_icon_position_t {
  NATIVE_TRAY_ICON_POSITION_LEFT(0),
  NATIVE_TRAY_ICON_POSITION_RIGHT(1);

  final int value;
  const native_tray_icon_position_t(this.value);
  static native_tray_icon_position_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_tray_icon_position_t: $value',
    ),
  );
}

typedef native_tray_icon_t = Uint64;
const int NATIVE_INVALID_TRAY_ICON = 0;

final class native_tray_icon_list_t extends Struct {
  external Pointer<native_tray_icon_t> tray_icons;
  @Long()
  external int count;
}

enum native_tray_icon_event_type_t {
  NATIVE_TRAY_ICON_EVENT_TYPE_CLICKED(0),
  NATIVE_TRAY_ICON_EVENT_TYPE_RIGHT_CLICKED(1),
  NATIVE_TRAY_ICON_EVENT_TYPE_DOUBLE_CLICKED(2);

  final int value;
  const native_tray_icon_event_type_t(this.value);
  static native_tray_icon_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_tray_icon_event_type_t: $value',
        ),
      );
}

final class native_tray_icon_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_tray_icon_event_type_t get type =>
      native_tray_icon_event_type_t.fromValue(typeAsInt);
  set type(native_tray_icon_event_type_t value) => typeAsInt = value.value;
  external _native_tray_icon_event_data_t data;
}

final class _native_tray_icon_event_data_t extends Union {
  external _native_tray_icon_event_clicked_t clicked;
  external _native_tray_icon_event_right_clicked_t right_clicked;
  external _native_tray_icon_event_double_clicked_t double_clicked;
}

final class _native_tray_icon_event_clicked_t extends Struct {
  @native_tray_icon_id_t()
  external int tray_icon_id;
}

final class _native_tray_icon_event_right_clicked_t extends Struct {
  @native_tray_icon_id_t()
  external int tray_icon_id;
}

final class _native_tray_icon_event_double_clicked_t extends Struct {
  @native_tray_icon_id_t()
  external int tray_icon_id;
}

typedef native_tray_icon_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_tray_icon_event_t>, Pointer<Void>)
      >
    >;
typedef native_tray_icon_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_tray_icon_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_shortcut_id_t = UnsignedInt;

enum native_shortcut_scope_t {
  NATIVE_SHORTCUT_SCOPE_GLOBAL(0),
  NATIVE_SHORTCUT_SCOPE_APPLICATION(1);

  final int value;
  const native_shortcut_scope_t(this.value);
  static native_shortcut_scope_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_shortcut_scope_t: $value',
    ),
  );
}

typedef native_shortcut_options_callback_t =
    Pointer<NativeFunction<Void Function(Pointer<Void>)>>;
typedef native_shortcut_create_with_id_and_accelerator_and_callback_t =
    Pointer<NativeFunction<Void Function(Pointer<Void>)>>;
typedef native_shortcut_set_callback_t =
    Pointer<NativeFunction<Void Function(Pointer<Void>)>>;

final class native_shortcut_options_t extends Struct {
  external Pointer<Char> accelerator;
  external native_shortcut_options_callback_t callback;
  external Pointer<Void> callback_user_data;
  external native_release_user_data_t callback_release_user_data;
  external Pointer<Char> description;
  @UnsignedInt()
  external int scopeAsInt;
  native_shortcut_scope_t get scope =>
      native_shortcut_scope_t.fromValue(scopeAsInt);
  set scope(native_shortcut_scope_t value) => scopeAsInt = value.value;
  @Bool()
  external bool enabled;
}

typedef native_shortcut_t = Uint64;
const int NATIVE_INVALID_SHORTCUT = 0;

final class native_shortcut_list_t extends Struct {
  external Pointer<native_shortcut_t> shortcuts;
  @Long()
  external int count;
}

enum native_shortcut_event_type_t {
  NATIVE_SHORTCUT_EVENT_TYPE_ACTIVATED(0),
  NATIVE_SHORTCUT_EVENT_TYPE_REGISTERED(1),
  NATIVE_SHORTCUT_EVENT_TYPE_UNREGISTERED(2),
  NATIVE_SHORTCUT_EVENT_TYPE_REGISTRATION_FAILED(3),
  NATIVE_SHORTCUT_EVENT_TYPE_RELEASED(4);

  final int value;
  const native_shortcut_event_type_t(this.value);
  static native_shortcut_event_type_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () => throw ArgumentError(
      'Unknown value for native_shortcut_event_type_t: $value',
    ),
  );
}

final class native_shortcut_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_shortcut_event_type_t get type =>
      native_shortcut_event_type_t.fromValue(typeAsInt);
  set type(native_shortcut_event_type_t value) => typeAsInt = value.value;
  @native_shortcut_id_t()
  external int shortcut_id;
  external Pointer<Char> accelerator;
  external _native_shortcut_event_data_t data;
}

final class _native_shortcut_event_data_t extends Union {
  external _native_shortcut_event_registration_failed_t registration_failed;
}

final class _native_shortcut_event_registration_failed_t extends Struct {
  external Pointer<Char> error_message;
}

typedef native_shortcut_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_shortcut_event_t>, Pointer<Void>)
      >
    >;
typedef native_shortcut_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_shortcut_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
typedef native_shortcut_manager_register_callback_t =
    Pointer<NativeFunction<Void Function(Pointer<Void>)>>;
typedef native_keyboard_monitor_t = Uint64;
const int NATIVE_INVALID_KEYBOARD_MONITOR = 0;

enum native_log_level_t {
  NATIVE_LOG_LEVEL_OFF(0),
  NATIVE_LOG_LEVEL_ERROR(1),
  NATIVE_LOG_LEVEL_WARNING(2),
  NATIVE_LOG_LEVEL_INFO(3),
  NATIVE_LOG_LEVEL_DEBUG(4),
  NATIVE_LOG_LEVEL_TRACE(5);

  final int value;
  const native_log_level_t(this.value);
  static native_log_level_t fromValue(int value) => values.firstWhere(
    (e) => e.value == value,
    orElse: () =>
        throw ArgumentError('Unknown value for native_log_level_t: $value'),
  );
}

enum native_system_shutdown_reason_t {
  NATIVE_SYSTEM_SHUTDOWN_REASON_UNKNOWN(0),
  NATIVE_SYSTEM_SHUTDOWN_REASON_SHUTDOWN(1),
  NATIVE_SYSTEM_SHUTDOWN_REASON_LOGOFF(2);

  final int value;
  const native_system_shutdown_reason_t(this.value);
  static native_system_shutdown_reason_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_system_shutdown_reason_t: $value',
        ),
      );
}

enum native_system_session_change_reason_t {
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_UNKNOWN(0),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_CONSOLE_CONNECT(1),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_CONSOLE_DISCONNECT(2),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_CONNECT(3),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_DISCONNECT(4),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOGON(5),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOGOFF(6),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_LOCK(7),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_SESSION_UNLOCK(8),
  NATIVE_SYSTEM_SESSION_CHANGE_REASON_REMOTE_CONTROL(9);

  final int value;
  const native_system_session_change_reason_t(this.value);
  static native_system_session_change_reason_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_system_session_change_reason_t: $value',
        ),
      );
}

enum native_application_lifecycle_phase_t {
  NATIVE_APPLICATION_LIFECYCLE_PHASE_ACTIVE(0),
  NATIVE_APPLICATION_LIFECYCLE_PHASE_INACTIVE(1),
  NATIVE_APPLICATION_LIFECYCLE_PHASE_BACKGROUND(2);

  final int value;
  const native_application_lifecycle_phase_t(this.value);
  static native_application_lifecycle_phase_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_application_lifecycle_phase_t: $value',
        ),
      );
}

enum native_memory_pressure_level_t {
  NATIVE_MEMORY_PRESSURE_LEVEL_MODERATE(0),
  NATIVE_MEMORY_PRESSURE_LEVEL_LOW(1),
  NATIVE_MEMORY_PRESSURE_LEVEL_CRITICAL(2);

  final int value;
  const native_memory_pressure_level_t(this.value);
  static native_memory_pressure_level_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_memory_pressure_level_t: $value',
        ),
      );
}

final class native_application_metadata_t extends Struct {
  external Pointer<Char> identifier;
  external Pointer<Char> name;
  @native_image_t()
  external int icon;
}

final class native_frontmost_application_t extends Struct {
  @UnsignedLong()
  external int process_id;
  external Pointer<Char> identifier;
  external Pointer<Char> name;
}

typedef native_running_application_t = Uint64;
const int NATIVE_INVALID_RUNNING_APPLICATION = 0;

final class native_running_application_list_t extends Struct {
  external Pointer<native_running_application_t> running_applications;
  @Long()
  external int count;
}

enum native_application_event_type_t {
  NATIVE_APPLICATION_EVENT_TYPE_STARTED(0),
  NATIVE_APPLICATION_EVENT_TYPE_EXITING(1),
  NATIVE_APPLICATION_EVENT_TYPE_ACTIVATED(2),
  NATIVE_APPLICATION_EVENT_TYPE_DEACTIVATED(3),
  NATIVE_APPLICATION_EVENT_TYPE_QUIT_REQUESTED(4),
  NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_BRIGHTNESS_CHANGED(5),
  NATIVE_APPLICATION_EVENT_TYPE_SECOND_INSTANCE(6),
  NATIVE_APPLICATION_EVENT_TYPE_REOPENED(7),
  NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SHUTDOWN(8),
  NATIVE_APPLICATION_EVENT_TYPE_SYSTEM_SESSION_CHANGED(9),
  NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_LAUNCHED(10),
  NATIVE_APPLICATION_EVENT_TYPE_RUNNING_APPLICATION_TERMINATED(11),
  NATIVE_APPLICATION_EVENT_TYPE_LIFECYCLE_PHASE_CHANGED(12),
  NATIVE_APPLICATION_EVENT_TYPE_MEMORY_WARNING(13),
  NATIVE_APPLICATION_EVENT_TYPE_LOCALE_CHANGED(14);

  final int value;
  const native_application_event_type_t(this.value);
  static native_application_event_type_t fromValue(int value) =>
      values.firstWhere(
        (e) => e.value == value,
        orElse: () => throw ArgumentError(
          'Unknown value for native_application_event_type_t: $value',
        ),
      );
}

final class native_application_event_t extends Struct {
  @UnsignedInt()
  external int typeAsInt;
  native_application_event_type_t get type =>
      native_application_event_type_t.fromValue(typeAsInt);
  set type(native_application_event_type_t value) => typeAsInt = value.value;
  external _native_application_event_data_t data;
}

final class _native_application_event_data_t extends Union {
  external _native_application_event_exiting_t exiting;
  external _native_application_event_quit_requested_t quit_requested;
  external _native_application_event_system_brightness_changed_t
  system_brightness_changed;
  external _native_application_event_second_instance_t second_instance;
  external _native_application_event_reopened_t reopened;
  external _native_application_event_system_shutdown_t system_shutdown;
  external _native_application_event_system_session_changed_t
  system_session_changed;
  external _native_application_event_running_application_launched_t
  running_application_launched;
  external _native_application_event_running_application_terminated_t
  running_application_terminated;
  external _native_application_event_lifecycle_phase_changed_t
  lifecycle_phase_changed;
  external _native_application_event_memory_warning_t memory_warning;
  external _native_application_event_locale_changed_t locale_changed;
}

final class _native_application_event_exiting_t extends Struct {
  @Int()
  external int exit_code;
}

final class _native_application_event_quit_requested_t extends Struct {
  @native_event_request_t()
  external int request;
}

final class _native_application_event_system_brightness_changed_t
    extends Struct {
  @UnsignedInt()
  external int brightnessAsInt;
  native_brightness_t get brightness =>
      native_brightness_t.fromValue(brightnessAsInt);
  set brightness(native_brightness_t value) => brightnessAsInt = value.value;
}

final class _native_application_event_second_instance_t extends Struct {
  external native_string_list_t arguments;
  external Pointer<Char> working_directory;
}

final class _native_application_event_reopened_t extends Struct {
  @Bool()
  external bool has_visible_windows;
}

final class _native_application_event_system_shutdown_t extends Struct {
  @UnsignedInt()
  external int shutdown_reasonAsInt;
  native_system_shutdown_reason_t get shutdown_reason =>
      native_system_shutdown_reason_t.fromValue(shutdown_reasonAsInt);
  set shutdown_reason(native_system_shutdown_reason_t value) =>
      shutdown_reasonAsInt = value.value;
}

final class _native_application_event_system_session_changed_t extends Struct {
  @UnsignedInt()
  external int session_change_reasonAsInt;
  native_system_session_change_reason_t get session_change_reason =>
      native_system_session_change_reason_t.fromValue(
        session_change_reasonAsInt,
      );
  set session_change_reason(native_system_session_change_reason_t value) =>
      session_change_reasonAsInt = value.value;
  @Int()
  external int session_id;
}

final class _native_application_event_running_application_launched_t
    extends Struct {
  @native_running_application_t()
  external int application;
}

final class _native_application_event_running_application_terminated_t
    extends Struct {
  @native_running_application_t()
  external int application;
}

final class _native_application_event_lifecycle_phase_changed_t extends Struct {
  @UnsignedInt()
  external int phaseAsInt;
  native_application_lifecycle_phase_t get phase =>
      native_application_lifecycle_phase_t.fromValue(phaseAsInt);
  set phase(native_application_lifecycle_phase_t value) =>
      phaseAsInt = value.value;
}

final class _native_application_event_memory_warning_t extends Struct {
  @UnsignedInt()
  external int levelAsInt;
  native_memory_pressure_level_t get level =>
      native_memory_pressure_level_t.fromValue(levelAsInt);
  set level(native_memory_pressure_level_t value) => levelAsInt = value.value;
}

final class _native_application_event_locale_changed_t extends Struct {
  external Pointer<Char> locale;
}

typedef native_application_event_callback_t =
    Pointer<
      NativeFunction<
        Void Function(Pointer<native_application_event_t>, Pointer<Void>)
      >
    >;
typedef native_application_event_callback_t_async =
    Pointer<
      NativeFunction<
        Void Function(
          Pointer<native_application_event_t>,
          native_event_delivery_t,
          Pointer<Void>,
        )
      >
    >;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_TRANSPARENT;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_BLACK;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_WHITE;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_RED;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_GREEN;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_BLUE;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_YELLOW;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_CYAN;
@Native<native_color_t>()
external final native_color_t NATIVE_COLOR_MAGENTA;
@Native<Uint64 Function(Uint64)>()
external int native_handle_retain(int handle);
@Native<Bool Function(native_event_delivery_t)>()
external bool native_event_delivery_is_active(int delivery);
@Native<Bool Function(native_event_delivery_t, Bool)>()
external bool native_event_delivery_complete(int delivery, bool accept);
@Native<Void Function(Pointer<Void>)>()
external void native_handle_finalize(Pointer<Void> handle);
@Native<Void Function(Uint64)>()
external void native_handle_finalize_u64(int handle);
@Native<Pointer<Void> Function(Uint64)>()
external Pointer<Void> native_handle_box(int handle);
@Native<Void Function(Pointer<Void>)>()
external void native_handle_box_free(Pointer<Void> boxed_handle);
@Native<Void Function(Pointer<Void>)>()
external void native_handle_finalize_box(Pointer<Void> boxed_handle);
@Native<Void Function(Pointer<Void>)>()
external void native_user_data_revoke(Pointer<Void> user_data);
@Native<Void Function(native_bytes_t)>()
external void free_native_bytes(native_bytes_t bytes);
@Native<Void Function(Pointer<Char>)>()
external void free_c_str(Pointer<Char> str);
@Native<Void Function(Pointer<native_string_list_t>)>()
external void native_string_list_free(Pointer<native_string_list_t> list);
@Native<Void Function(Pointer<native_string_map_t>)>()
external void native_string_map_free(Pointer<native_string_map_t> map);
@Native<Void Function(Pointer<native_clipboard_data_t>)>()
external void native_clipboard_data_free(
  Pointer<native_clipboard_data_t> value,
);
@Native<Bool Function()>()
external bool native_clipboard_is_supported();
@Native<Bool Function()>()
external bool native_clipboard_is_change_monitoring_supported();
@Native<
  Void Function(
    native_clipboard_read_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_read(
  native_clipboard_read_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_read_text_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_read_text(
  native_clipboard_read_text_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_read_html_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_read_html(
  native_clipboard_read_html_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_read_rtf_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_read_rtf(
  native_clipboard_read_rtf_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_read_image_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_read_image(
  native_clipboard_read_image_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_read_file_paths_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_read_file_paths(
  native_clipboard_read_file_paths_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<Char>,
    native_clipboard_read_format_base64_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_read_format_base64(
  Pointer<Char> format,
  native_clipboard_read_format_base64_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_clipboard_data_t)>()
external bool native_clipboard_write(native_clipboard_data_t data);
@Native<Bool Function(Pointer<Char>)>()
external bool native_clipboard_write_text(Pointer<Char> text);
@Native<
  Void Function(
    native_clipboard_data_t,
    native_clipboard_write_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_write_async(
  native_clipboard_data_t data,
  native_clipboard_write_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<Char>,
    native_clipboard_write_text_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_write_text_async(
  Pointer<Char> text,
  native_clipboard_write_text_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(Pointer<Char>)>()
external bool native_clipboard_write_html(Pointer<Char> html);
@Native<Bool Function(Pointer<Char>)>()
external bool native_clipboard_write_rtf(Pointer<Char> rtf);
@Native<Bool Function(native_image_t)>()
external bool native_clipboard_write_image(int image);
@Native<Bool Function(native_string_list_t)>()
external bool native_clipboard_write_file_paths(
  native_string_list_t file_paths,
);
@Native<Bool Function(Pointer<Char>, Pointer<Char>)>()
external bool native_clipboard_write_format_base64(
  Pointer<Char> format,
  Pointer<Char> base64_data,
);
@Native<Bool Function()>()
external bool native_clipboard_clear();
@Native<LongLong Function()>()
external int native_clipboard_get_change_count();
@Native<Bool Function()>()
external bool native_clipboard_is_concealed();
@Native<Bool Function()>()
external bool native_clipboard_has_text();
@Native<Bool Function()>()
external bool native_clipboard_has_html();
@Native<Bool Function()>()
external bool native_clipboard_has_rtf();
@Native<Bool Function()>()
external bool native_clipboard_has_image();
@Native<Bool Function()>()
external bool native_clipboard_has_file_paths();
@Native<Bool Function()>()
external bool native_clipboard_has_image_file();
@Native<Bool Function(Pointer<Char>)>()
external bool native_clipboard_has_format(Pointer<Char> format);
@Native<Bool Function()>()
external bool native_clipboard_is_monitoring();
@Native<
  native_listener_id_t Function(
    native_clipboard_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_clipboard_add_listener(
  native_clipboard_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_clipboard_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_clipboard_add_listener_async(
  native_clipboard_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_clipboard_remove_listener(int listener_id);
@Native<Bool Function()>()
external bool native_clipboard_scope_is_supported();
@Native<native_clipboard_scope_t Function()>()
external int native_clipboard_scope_create_unique();
@Native<native_clipboard_scope_t Function(Pointer<Char>)>()
external int native_clipboard_scope_from_name(Pointer<Char> name);
@Native<Pointer<Char> Function(native_clipboard_scope_t)>()
external Pointer<Char> native_clipboard_scope_get_name(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_is_unique(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_is_released(int clipboard_scope);
@Native<Void Function(native_clipboard_scope_t)>()
external void native_clipboard_scope_release(int clipboard_scope);
@Native<
  Void Function(
    native_clipboard_scope_t,
    native_clipboard_scope_read_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_scope_read(
  int clipboard_scope,
  native_clipboard_scope_read_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_scope_t,
    native_clipboard_scope_read_text_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_scope_read_text(
  int clipboard_scope,
  native_clipboard_scope_read_text_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_scope_t,
    native_clipboard_scope_read_html_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_scope_read_html(
  int clipboard_scope,
  native_clipboard_scope_read_html_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_scope_t,
    native_clipboard_scope_read_rtf_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_scope_read_rtf(
  int clipboard_scope,
  native_clipboard_scope_read_rtf_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_scope_t,
    native_clipboard_scope_read_image_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_scope_read_image(
  int clipboard_scope,
  native_clipboard_scope_read_image_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_scope_t,
    native_clipboard_scope_read_file_paths_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_scope_read_file_paths(
  int clipboard_scope,
  native_clipboard_scope_read_file_paths_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_clipboard_scope_t,
    Pointer<Char>,
    native_clipboard_scope_read_format_base64_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_clipboard_scope_read_format_base64(
  int clipboard_scope,
  Pointer<Char> format,
  native_clipboard_scope_read_format_base64_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_clipboard_scope_t, native_clipboard_data_t)>()
external bool native_clipboard_scope_write(
  int clipboard_scope,
  native_clipboard_data_t data,
);
@Native<Bool Function(native_clipboard_scope_t, Pointer<Char>)>()
external bool native_clipboard_scope_write_text(
  int clipboard_scope,
  Pointer<Char> text,
);
@Native<Bool Function(native_clipboard_scope_t, Pointer<Char>)>()
external bool native_clipboard_scope_write_html(
  int clipboard_scope,
  Pointer<Char> html,
);
@Native<Bool Function(native_clipboard_scope_t, Pointer<Char>)>()
external bool native_clipboard_scope_write_rtf(
  int clipboard_scope,
  Pointer<Char> rtf,
);
@Native<Bool Function(native_clipboard_scope_t, native_image_t)>()
external bool native_clipboard_scope_write_image(
  int clipboard_scope,
  int image,
);
@Native<Bool Function(native_clipboard_scope_t, native_string_list_t)>()
external bool native_clipboard_scope_write_file_paths(
  int clipboard_scope,
  native_string_list_t file_paths,
);
@Native<Bool Function(native_clipboard_scope_t, Pointer<Char>, Pointer<Char>)>()
external bool native_clipboard_scope_write_format_base64(
  int clipboard_scope,
  Pointer<Char> format,
  Pointer<Char> base64_data,
);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_clear(int clipboard_scope);
@Native<LongLong Function(native_clipboard_scope_t)>()
external int native_clipboard_scope_get_change_count(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_is_concealed(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_has_text(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_has_html(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_has_rtf(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_has_image(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_has_file_paths(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_has_image_file(int clipboard_scope);
@Native<Bool Function(native_clipboard_scope_t, Pointer<Char>)>()
external bool native_clipboard_scope_has_format(
  int clipboard_scope,
  Pointer<Char> format,
);
@Native<Bool Function(native_clipboard_scope_t)>()
external bool native_clipboard_scope_is_monitoring(int clipboard_scope);
@Native<Void Function(native_clipboard_scope_t)>()
external void native_clipboard_scope_free(int clipboard_scope);
@Native<
  native_listener_id_t Function(
    native_clipboard_scope_t,
    native_clipboard_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_clipboard_scope_add_listener(
  int clipboard_scope,
  native_clipboard_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_clipboard_scope_t,
    native_clipboard_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_clipboard_scope_add_listener_async(
  int clipboard_scope,
  native_clipboard_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_clipboard_scope_t, native_listener_id_t)>()
external bool native_clipboard_scope_remove_listener(
  int clipboard_scope,
  int listener_id,
);
@Native<Void Function(Pointer<native_point_t>)>()
external void native_point_free(Pointer<native_point_t> value);
@Native<Void Function(Pointer<native_size_t>)>()
external void native_size_free(Pointer<native_size_t> value);
@Native<Void Function(Pointer<native_rectangle_t>)>()
external void native_rectangle_free(Pointer<native_rectangle_t> value);
@Native<native_edge_insets_t Function(Double)>()
external native_edge_insets_t native_edge_insets_all(double value);
@Native<native_edge_insets_t Function(Double, Double)>()
external native_edge_insets_t native_edge_insets_symmetric(
  double vertical,
  double horizontal,
);
@Native<Void Function(Pointer<native_edge_insets_t>)>()
external void native_edge_insets_free(Pointer<native_edge_insets_t> value);
@Native<
  native_color_t Function(
    UnsignedChar,
    UnsignedChar,
    UnsignedChar,
    UnsignedChar,
  )
>()
external native_color_t native_color_from_rgba(
  int red,
  int green,
  int blue,
  int alpha,
);
@Native<native_color_t Function(Pointer<Char>)>()
external native_color_t native_color_from_hex(Pointer<Char> hex);
@Native<UnsignedInt Function(native_color_t)>()
external int native_color_to_rgba(native_color_t color);
@Native<UnsignedInt Function(native_color_t)>()
external int native_color_to_argb(native_color_t color);
@Native<Void Function(Pointer<native_color_t>)>()
external void native_color_free(Pointer<native_color_t> value);
@Native<Pointer<Char> Function(native_keyboard_accelerator_t)>()
external Pointer<Char> native_keyboard_accelerator_to_string(
  native_keyboard_accelerator_t keyboard_accelerator,
);
@Native<Bool Function(native_keyboard_accelerator_t)>()
external bool native_keyboard_accelerator_is_empty(
  native_keyboard_accelerator_t keyboard_accelerator,
);
@Native<Void Function(Pointer<native_keyboard_accelerator_t>)>()
external void native_keyboard_accelerator_free(
  Pointer<native_keyboard_accelerator_t> value,
);
@Native<Bool Function(native_event_decision_t)>()
external bool native_event_decision_accept(int event_decision);
@Native<Bool Function(native_event_decision_t)>()
external bool native_event_decision_cancel(int event_decision);
@Native<Bool Function(native_event_decision_t)>()
external bool native_event_decision_is_pending(int event_decision);
@Native<Void Function(native_event_decision_t)>()
external void native_event_decision_free(int event_decision);
@Native<Bool Function(native_event_request_t)>()
external bool native_event_request_is_cancelable(int event_request);
@Native<Bool Function(native_event_request_t)>()
external bool native_event_request_is_cancelled(int event_request);
@Native<Bool Function(native_event_request_t)>()
external bool native_event_request_is_pending(int event_request);
@Native<Bool Function(native_event_request_t)>()
external bool native_event_request_cancel(int event_request);
@Native<native_event_decision_t Function(native_event_request_t)>()
external int native_event_request_defer(int event_request);
@Native<Void Function(native_event_request_t)>()
external void native_event_request_free(int event_request);
@Native<Void Function(Pointer<native_accessibility_display_preferences_t>)>()
external void native_accessibility_display_preferences_free(
  Pointer<native_accessibility_display_preferences_t> value,
);
@Native<Void Function()>()
external void native_accessibility_manager_enable();
@Native<Bool Function()>()
external bool native_accessibility_manager_is_enabled();
@Native<Bool Function()>()
external bool native_accessibility_manager_open_permission_settings();
@Native<Bool Function()>()
external bool native_accessibility_manager_is_display_preferences_supported();
@Native<native_accessibility_display_preferences_t Function()>()
external native_accessibility_display_preferences_t
native_accessibility_manager_get_display_preferences();
@Native<Bool Function()>()
external bool native_accessibility_manager_is_announcement_supported();
@Native<Bool Function(Pointer<Char>, UnsignedInt)>(
  symbol: 'native_accessibility_manager_announce',
)
external bool _native_accessibility_manager_announce(
  Pointer<Char> message,
  int priority,
);
bool native_accessibility_manager_announce(
  Pointer<Char> message,
  native_accessibility_announcement_priority_t priority,
) => _native_accessibility_manager_announce(message, priority.value);
@Native<
  native_listener_id_t Function(
    native_accessibility_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_accessibility_manager_add_listener(
  native_accessibility_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_accessibility_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_accessibility_manager_add_listener_async(
  native_accessibility_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_accessibility_manager_remove_listener(int listener_id);
@Native<native_display_t Function(Pointer<Void>)>()
external int native_display_create(Pointer<Void> display);
@Native<native_display_id_t Function(native_display_t)>()
external int native_display_get_id(int display);
@Native<Pointer<Char> Function(native_display_t)>()
external Pointer<Char> native_display_get_name(int display);
@Native<native_point_t Function(native_display_t)>()
external native_point_t native_display_get_position(int display);
@Native<native_size_t Function(native_display_t)>()
external native_size_t native_display_get_size(int display);
@Native<native_rectangle_t Function(native_display_t)>()
external native_rectangle_t native_display_get_work_area(int display);
@Native<Double Function(native_display_t)>()
external double native_display_get_scale_factor(int display);
@Native<Bool Function(native_display_t)>()
external bool native_display_is_primary(int display);
@Native<UnsignedInt Function(native_display_t)>(
  symbol: 'native_display_get_orientation',
)
external int _native_display_get_orientation(int display);
native_display_orientation_t native_display_get_orientation(int display) =>
    native_display_orientation_t.fromValue(
      _native_display_get_orientation(display),
    );
@Native<Int Function(native_display_t)>()
external int native_display_get_refresh_rate(int display);
@Native<Int Function(native_display_t)>()
external int native_display_get_bit_depth(int display);
@Native<Pointer<Void> Function(native_display_t)>()
external Pointer<Void> native_display_get_native_object(int display);
@Native<Void Function(native_display_t)>()
external void native_display_free(int display);
@Native<Void Function(Pointer<native_display_list_t>)>()
external void native_display_list_free(Pointer<native_display_list_t> list);
@Native<Void Function(Pointer<native_display_list_t>)>()
external void native_display_list_release(Pointer<native_display_list_t> list);
@Native<native_display_list_t Function()>()
external native_display_list_t native_display_manager_get_all();
@Native<native_display_t Function()>()
external int native_display_manager_get_primary();
@Native<native_point_t Function()>()
external native_point_t native_display_manager_get_cursor_position();
@Native<native_display_t Function(native_point_t)>()
external int native_display_manager_get_display_containing(
  native_point_t point,
);
@Native<native_display_t Function()>()
external int native_display_manager_get_display_at_cursor();
@Native<
  native_listener_id_t Function(
    native_display_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_display_manager_add_listener(
  native_display_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_display_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_display_manager_add_listener_async(
  native_display_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_display_manager_remove_listener(int listener_id);
@Native<Void Function(Pointer<native_url_open_result_t>)>()
external void native_url_open_result_free(
  Pointer<native_url_open_result_t> value,
);
@Native<Bool Function()>()
external bool native_url_opener_is_supported();
@Native<Bool Function(Pointer<Char>)>()
external bool native_url_opener_can_open(Pointer<Char> url);
@Native<native_url_open_result_t Function(Pointer<Char>)>()
external native_url_open_result_t native_url_opener_open(Pointer<Char> url);
@Native<
  Void Function(
    Pointer<Char>,
    native_url_opener_open_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_url_opener_open_async(
  Pointer<Char> url,
  native_url_opener_open_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function()>()
external bool native_in_app_review_is_supported();
@Native<
  Void Function(
    native_in_app_review_request_review_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_in_app_review_request_review(
  native_in_app_review_request_review_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<Char>,
    native_in_app_review_open_store_listing_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_in_app_review_open_store_listing(
  Pointer<Char> app_id,
  native_in_app_review_open_store_listing_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(Pointer<native_file_read_text_result_t>)>()
external void native_file_read_text_result_free(
  Pointer<native_file_read_text_result_t> value,
);
@Native<Void Function(Pointer<native_disk_space_t>)>()
external void native_disk_space_free(Pointer<native_disk_space_t> value);
@Native<Void Function(Pointer<native_file_import_result_t>)>()
external void native_file_import_result_free(
  Pointer<native_file_import_result_t> value,
);
@Native<Bool Function()>()
external bool native_file_manager_is_supported();
@Native<UnsignedInt Function(Pointer<Char>)>(
  symbol: 'native_file_manager_get_path_kind',
)
external int _native_file_manager_get_path_kind(Pointer<Char> path);
native_file_path_kind_t native_file_manager_get_path_kind(Pointer<Char> path) =>
    native_file_path_kind_t.fromValue(_native_file_manager_get_path_kind(path));
@Native<Bool Function()>()
external bool native_file_manager_is_disk_space_supported();
@Native<native_string_list_t Function()>()
external native_string_list_t native_file_manager_get_disk_mount_points();
@Native<native_disk_space_t Function(Pointer<Char>)>()
external native_disk_space_t native_file_manager_get_disk_space_for_path(
  Pointer<Char> path,
);
@Native<Bool Function()>()
external bool native_file_manager_is_directory_watching_supported();
@Native<Bool Function(Pointer<Char>)>()
external bool native_file_manager_reveal(Pointer<Char> path);
@Native<Bool Function(Pointer<Char>)>()
external bool native_file_manager_open_path(Pointer<Char> path);
@Native<Bool Function(Pointer<Char>)>()
external bool native_file_manager_move_to_trash(Pointer<Char> path);
@Native<Bool Function(Pointer<Char>, Pointer<Char>)>()
external bool native_file_manager_open_path_with_application(
  Pointer<Char> path,
  Pointer<Char> application_path,
);
@Native<native_file_watch_id_t Function(Pointer<Char>)>()
external int native_file_manager_watch_directory(Pointer<Char> path);
@Native<Bool Function(native_file_watch_id_t)>()
external bool native_file_manager_unwatch_directory(int watch_id);
@Native<Bool Function(native_file_watch_id_t)>()
external bool native_file_manager_is_watching_directory(int watch_id);
@Native<native_file_read_text_result_t Function(Pointer<Char>, UnsignedLong)>()
external native_file_read_text_result_t native_file_manager_read_utf8_text_file(
  Pointer<Char> path,
  int max_bytes,
);
@Native<Bool Function(Pointer<Char>, Pointer<Char>)>()
external bool native_file_manager_write_private_utf8_text_file_atomically(
  Pointer<Char> path,
  Pointer<Char> text,
);
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_file_manager_get_user_config_directory();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_file_manager_get_user_state_directory();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_file_manager_get_documents_directory();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_file_manager_get_cache_directory();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_file_manager_get_temp_directory();
@Native<
  Void Function(
    Pointer<Char>,
    native_file_manager_import_uri_to_cache_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_file_manager_import_uri_to_cache_async(
  Pointer<Char> uri,
  native_file_manager_import_uri_to_cache_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<Char>,
    Pointer<Char>,
    native_file_manager_export_file_to_uri_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_file_manager_export_file_to_uri_async(
  Pointer<Char> source_path,
  Pointer<Char> destination_uri,
  native_file_manager_export_file_to_uri_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_file_watch_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_file_manager_add_listener(
  native_file_watch_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_file_watch_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_file_manager_add_listener_async(
  native_file_watch_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_file_manager_remove_listener(int listener_id);
@Native<native_file_lock_t Function(Pointer<Char>)>()
external int native_file_lock_create(Pointer<Char> path);
@Native<Bool Function()>()
external bool native_file_lock_is_supported();
@Native<native_file_lock_id_t Function(native_file_lock_t)>()
external int native_file_lock_get_id(int file_lock);
@Native<Pointer<Char> Function(native_file_lock_t)>()
external Pointer<Char> native_file_lock_get_path(int file_lock);
@Native<Bool Function(native_file_lock_t)>()
external bool native_file_lock_lock(int file_lock);
@Native<Bool Function(native_file_lock_t)>()
external bool native_file_lock_try_lock(int file_lock);
@Native<Bool Function(native_file_lock_t)>()
external bool native_file_lock_unlock(int file_lock);
@Native<Bool Function(native_file_lock_t)>()
external bool native_file_lock_is_locked(int file_lock);
@Native<Void Function(native_file_lock_t)>()
external void native_file_lock_free(int file_lock);
@Native<native_timer_t Function()>()
external int native_timer_create();
@Native<Bool Function()>()
external bool native_timer_is_supported();
@Native<native_timer_id_t Function(native_timer_t)>()
external int native_timer_get_id(int timer);
@Native<Void Function(native_timer_t, Double)>()
external void native_timer_set_interval(int timer, double interval_ms);
@Native<Double Function(native_timer_t)>()
external double native_timer_get_interval(int timer);
@Native<Bool Function(native_timer_t, Bool)>()
external bool native_timer_set_repeating(int timer, bool is_repeating);
@Native<Bool Function(native_timer_t)>()
external bool native_timer_is_repeating(int timer);
@Native<Bool Function(native_timer_t)>()
external bool native_timer_start(int timer);
@Native<Bool Function(native_timer_t)>()
external bool native_timer_stop(int timer);
@Native<Bool Function(native_timer_t)>()
external bool native_timer_is_active(int timer);
@Native<Void Function(native_timer_t)>()
external void native_timer_free(int timer);
@Native<
  native_listener_id_t Function(
    native_timer_t,
    native_timer_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_timer_add_listener(
  int timer,
  native_timer_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_timer_t,
    native_timer_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_timer_add_listener_async(
  int timer,
  native_timer_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_timer_t, native_listener_id_t)>()
external bool native_timer_remove_listener(int timer, int listener_id);
@Native<native_frame_clock_t Function()>()
external int native_frame_clock_create();
@Native<Bool Function()>()
external bool native_frame_clock_is_supported();
@Native<native_frame_clock_id_t Function(native_frame_clock_t)>()
external int native_frame_clock_get_id(int frame_clock);
@Native<Bool Function(native_frame_clock_t, Double)>()
external bool native_frame_clock_set_frame_rate(
  int frame_clock,
  double frame_rate,
);
@Native<Double Function(native_frame_clock_t)>()
external double native_frame_clock_get_frame_rate(int frame_clock);
@Native<Double Function(native_frame_clock_t)>()
external double native_frame_clock_get_interval(int frame_clock);
@Native<Bool Function(native_frame_clock_t)>()
external bool native_frame_clock_start(int frame_clock);
@Native<Bool Function(native_frame_clock_t)>()
external bool native_frame_clock_stop(int frame_clock);
@Native<Bool Function(native_frame_clock_t)>()
external bool native_frame_clock_is_active(int frame_clock);
@Native<Void Function(native_frame_clock_t)>()
external void native_frame_clock_free(int frame_clock);
@Native<
  native_listener_id_t Function(
    native_frame_clock_t,
    native_frame_clock_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_frame_clock_add_listener(
  int frame_clock,
  native_frame_clock_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_frame_clock_t,
    native_frame_clock_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_frame_clock_add_listener_async(
  int frame_clock,
  native_frame_clock_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_frame_clock_t, native_listener_id_t)>()
external bool native_frame_clock_remove_listener(
  int frame_clock,
  int listener_id,
);
@Native<Void Function(Pointer<native_http_request_options_t>)>()
external void native_http_request_options_free(
  Pointer<native_http_request_options_t> value,
);
@Native<Void Function(Pointer<native_http_response_t>)>()
external void native_http_response_free(Pointer<native_http_response_t> value);
@Native<native_http_client_t Function()>()
external int native_http_client_create();
@Native<Bool Function()>()
external bool native_http_client_is_supported();
@Native<native_http_client_id_t Function(native_http_client_t)>()
external int native_http_client_get_id(int http_client);
@Native<
  Bool Function(
    native_http_client_t,
    Pointer<Char>,
    native_http_request_options_t,
  )
>()
external bool native_http_client_start(
  int http_client,
  Pointer<Char> url,
  native_http_request_options_t options,
);
@Native<Void Function(native_http_client_t)>()
external void native_http_client_cancel(int http_client);
@Native<Bool Function(native_http_client_t)>()
external bool native_http_client_is_active(int http_client);
@Native<Pointer<Char> Function(native_http_client_t)>()
external Pointer<Char> native_http_client_get_url(int http_client);
@Native<Void Function(native_http_client_t)>()
external void native_http_client_free(int http_client);
@Native<
  native_listener_id_t Function(
    native_http_client_t,
    native_http_client_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_http_client_add_listener(
  int http_client,
  native_http_client_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_http_client_t,
    native_http_client_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_http_client_add_listener_async(
  int http_client,
  native_http_client_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_http_client_t, native_listener_id_t)>()
external bool native_http_client_remove_listener(
  int http_client,
  int listener_id,
);
@Native<Bool Function()>()
external bool native_protocol_handler_is_supported();
@Native<Bool Function(Pointer<Char>)>()
external bool native_protocol_handler_register(Pointer<Char> scheme);
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_protocol_handler_get_initial_url();
@Native<
  native_listener_id_t Function(
    native_protocol_handler_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_protocol_handler_add_listener(
  native_protocol_handler_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_protocol_handler_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_protocol_handler_add_listener_async(
  native_protocol_handler_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_protocol_handler_remove_listener(int listener_id);
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_app_info_get_name();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_app_info_get_identifier();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_app_info_get_version();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_app_info_get_build_number();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_device_info_get_name();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_device_info_get_model();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_device_info_get_manufacturer();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_device_info_get_os_name();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_device_info_get_os_version();
@Native<Int Function()>()
external int native_device_info_get_os_api_level();
@Native<UnsignedInt Function()>(symbol: 'native_device_info_get_form_factor')
external int _native_device_info_get_form_factor();
native_device_form_factor_t native_device_info_get_form_factor() =>
    native_device_form_factor_t.fromValue(
      _native_device_info_get_form_factor(),
    );
@Native<UnsignedInt Function()>(
  symbol: 'native_device_info_get_desktop_environment',
)
external int _native_device_info_get_desktop_environment();
native_desktop_environment_t native_device_info_get_desktop_environment() =>
    native_desktop_environment_t.fromValue(
      _native_device_info_get_desktop_environment(),
    );
@Native<UnsignedInt Function(native_string_list_t, Pointer<Char>)>(
  symbol: 'native_device_info_resolve_desktop_environment',
)
external int _native_device_info_resolve_desktop_environment(
  native_string_list_t environment,
  Pointer<Char> os_name,
);
native_desktop_environment_t native_device_info_resolve_desktop_environment(
  native_string_list_t environment,
  Pointer<Char> os_name,
) => native_desktop_environment_t.fromValue(
  _native_device_info_resolve_desktop_environment(environment, os_name),
);
@Native<Bool Function()>()
external bool native_device_info_is_touch_input_detection_supported();
@Native<Bool Function()>()
external bool native_device_info_has_touch_input();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_device_info_get_kernel_version();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_device_info_get_architecture();
@Native<Void Function(Pointer<native_network_transport_list_t>)>()
external void native_network_transport_list_free(
  Pointer<native_network_transport_list_t> list,
);
@Native<Void Function(Pointer<native_network_state_t>)>()
external void native_network_state_free(Pointer<native_network_state_t> value);
@Native<Bool Function()>()
external bool native_network_monitor_is_supported();
@Native<native_network_state_t Function()>()
external native_network_state_t native_network_monitor_get_state();
@Native<native_network_transport_list_t Function()>()
external native_network_transport_list_t
native_network_monitor_get_active_transports();
@Native<Bool Function()>()
external bool native_network_monitor_is_online();
@Native<Bool Function()>()
external bool native_network_monitor_is_metered();
@Native<Bool Function()>()
external bool native_network_monitor_is_constrained();
@Native<
  native_listener_id_t Function(
    native_network_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_network_monitor_add_listener(
  native_network_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_network_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_network_monitor_add_listener_async(
  native_network_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_network_monitor_remove_listener(int listener_id);
@Native<Bool Function()>()
external bool native_power_monitor_is_supported();
@Native<Int Function()>()
external int native_power_monitor_get_battery_level();
@Native<UnsignedInt Function()>(
  symbol: 'native_power_monitor_get_battery_state',
)
external int _native_power_monitor_get_battery_state();
native_battery_state_t native_power_monitor_get_battery_state() =>
    native_battery_state_t.fromValue(_native_power_monitor_get_battery_state());
@Native<Bool Function()>()
external bool native_power_monitor_is_power_save_mode();
@Native<UnsignedInt Function()>(
  symbol: 'native_power_monitor_get_thermal_state',
)
external int _native_power_monitor_get_thermal_state();
native_thermal_state_t native_power_monitor_get_thermal_state() =>
    native_thermal_state_t.fromValue(_native_power_monitor_get_thermal_state());
@Native<
  native_listener_id_t Function(
    native_power_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_power_monitor_add_listener(
  native_power_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_power_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_power_monitor_add_listener_async(
  native_power_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_power_monitor_remove_listener(int listener_id);
@Native<Void Function(Pointer<native_control_size_list_t>)>()
external void native_control_size_list_free(
  Pointer<native_control_size_list_t> list,
);
@Native<Void Function(Pointer<native_system_font_info_t>)>()
external void native_system_font_info_free(
  Pointer<native_system_font_info_t> value,
);
@Native<Void Function(Pointer<native_control_sizing_metrics_t>)>()
external void native_control_sizing_metrics_free(
  Pointer<native_control_sizing_metrics_t> value,
);
@Native<Void Function(Pointer<native_system_typography_snapshot_t>)>()
external void native_system_typography_snapshot_free(
  Pointer<native_system_typography_snapshot_t> value,
);
@Native<Bool Function()>()
external bool native_system_typography_is_supported();
@Native<native_system_typography_snapshot_t Function()>()
external native_system_typography_snapshot_t
native_system_typography_get_snapshot();
@Native<native_system_font_info_t Function()>()
external native_system_font_info_t native_system_typography_get_body_font();
@Native<native_control_sizing_metrics_t Function(UnsignedInt)>(
  symbol: 'native_system_typography_get_control_sizing',
)
external native_control_sizing_metrics_t
_native_system_typography_get_control_sizing(int size);
native_control_sizing_metrics_t native_system_typography_get_control_sizing(
  native_control_size_t size,
) => _native_system_typography_get_control_sizing(size.value);
@Native<native_control_size_list_t Function()>()
external native_control_size_list_t
native_system_typography_get_supported_control_sizes();
@Native<Bool Function()>()
external bool native_system_typography_refresh();
@Native<
  native_listener_id_t Function(
    native_system_typography_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_system_typography_add_listener(
  native_system_typography_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_system_typography_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_system_typography_add_listener_async(
  native_system_typography_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_system_typography_remove_listener(int listener_id);
@Native<Void Function(Pointer<native_system_color_entry_t>)>()
external void native_system_color_entry_free(
  Pointer<native_system_color_entry_t> value,
);
@Native<
  native_system_color_entry_t Function(
    native_system_colors_snapshot_t,
    UnsignedInt,
  )
>(symbol: 'native_system_colors_snapshot_get_color')
external native_system_color_entry_t _native_system_colors_snapshot_get_color(
  native_system_colors_snapshot_t system_colors_snapshot,
  int role,
);
native_system_color_entry_t native_system_colors_snapshot_get_color(
  native_system_colors_snapshot_t system_colors_snapshot,
  native_system_color_role_t role,
) => _native_system_colors_snapshot_get_color(
  system_colors_snapshot,
  role.value,
);
@Native<Void Function(Pointer<native_system_colors_snapshot_t>)>()
external void native_system_colors_snapshot_free(
  Pointer<native_system_colors_snapshot_t> value,
);
@Native<Bool Function()>()
external bool native_system_colors_is_supported();
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_system_colors_is_backend_supported',
)
external bool _native_system_colors_is_backend_supported(int backend);
bool native_system_colors_is_backend_supported(
  native_system_color_backend_t backend,
) => _native_system_colors_is_backend_supported(backend.value);
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_system_colors_is_per_window_appearance_supported',
)
external bool _native_system_colors_is_per_window_appearance_supported(
  int backend,
);
bool native_system_colors_is_per_window_appearance_supported(
  native_system_color_backend_t backend,
) => _native_system_colors_is_per_window_appearance_supported(backend.value);
@Native<native_system_colors_snapshot_t Function(UnsignedInt)>(
  symbol: 'native_system_colors_get_system_snapshot',
)
external native_system_colors_snapshot_t
_native_system_colors_get_system_snapshot(int backend);
native_system_colors_snapshot_t native_system_colors_get_system_snapshot(
  native_system_color_backend_t backend,
) => _native_system_colors_get_system_snapshot(backend.value);
@Native<native_system_colors_snapshot_t Function(native_window_t, UnsignedInt)>(
  symbol: 'native_system_colors_get_window_snapshot',
)
external native_system_colors_snapshot_t
_native_system_colors_get_window_snapshot(int window, int backend);
native_system_colors_snapshot_t native_system_colors_get_window_snapshot(
  int window,
  native_system_color_backend_t backend,
) => _native_system_colors_get_window_snapshot(window, backend.value);
@Native<native_system_color_entry_t Function(UnsignedInt, UnsignedInt)>(
  symbol: 'native_system_colors_get_system_color',
)
external native_system_color_entry_t _native_system_colors_get_system_color(
  int role,
  int backend,
);
native_system_color_entry_t native_system_colors_get_system_color(
  native_system_color_role_t role,
  native_system_color_backend_t backend,
) => _native_system_colors_get_system_color(role.value, backend.value);
@Native<
  native_system_color_entry_t Function(
    native_window_t,
    UnsignedInt,
    UnsignedInt,
  )
>(symbol: 'native_system_colors_get_window_color')
external native_system_color_entry_t _native_system_colors_get_window_color(
  int window,
  int role,
  int backend,
);
native_system_color_entry_t native_system_colors_get_window_color(
  int window,
  native_system_color_role_t role,
  native_system_color_backend_t backend,
) => _native_system_colors_get_window_color(window, role.value, backend.value);
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_system_colors_observe_window',
)
external bool _native_system_colors_observe_window(int window, int backend);
bool native_system_colors_observe_window(
  int window,
  native_system_color_backend_t backend,
) => _native_system_colors_observe_window(window, backend.value);
@Native<Bool Function(native_window_id_t)>()
external bool native_system_colors_unobserve_window(int window_id);
@Native<Bool Function(native_window_id_t)>()
external bool native_system_colors_is_observing_window(int window_id);
@Native<Bool Function()>()
external bool native_system_colors_refresh();
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_system_colors_refresh_window',
)
external bool _native_system_colors_refresh_window(int window, int backend);
bool native_system_colors_refresh_window(
  int window,
  native_system_color_backend_t backend,
) => _native_system_colors_refresh_window(window, backend.value);
@Native<
  native_listener_id_t Function(
    native_system_colors_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_system_colors_add_listener(
  native_system_colors_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_system_colors_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_system_colors_add_listener_async(
  native_system_colors_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_system_colors_remove_listener(int listener_id);
@Native<Void Function(Pointer<native_font_family_info_t>)>()
external void native_font_family_info_free(
  Pointer<native_font_family_info_t> value,
);
@Native<Void Function(Pointer<native_font_match_options_t>)>()
external void native_font_match_options_free(
  Pointer<native_font_match_options_t> value,
);
@Native<Void Function(Pointer<native_font_match_result_t>)>()
external void native_font_match_result_free(
  Pointer<native_font_match_result_t> value,
);
@Native<Void Function(Pointer<native_font_face_info_t>)>()
external void native_font_face_info_free(
  Pointer<native_font_face_info_t> value,
);
@Native<Void Function(Pointer<native_font_family_capabilities_t>)>()
external void native_font_family_capabilities_free(
  Pointer<native_font_family_capabilities_t> value,
);
@Native<Bool Function()>()
external bool native_font_manager_is_supported();
@Native<Bool Function()>()
external bool native_font_manager_is_font_matching_supported();
@Native<native_string_list_t Function()>()
external native_string_list_t native_font_manager_get_families();
@Native<native_string_map_t Function()>()
external native_string_map_t native_font_manager_get_family_display_names();
@Native<native_font_family_info_t Function(Pointer<Char>)>()
external native_font_family_info_t native_font_manager_get_family_info(
  Pointer<Char> family_name,
);
@Native<Bool Function(Pointer<Char>)>()
external bool native_font_manager_has_family(Pointer<Char> family_name);
@Native<native_font_match_result_t Function(native_font_match_options_t)>()
external native_font_match_result_t native_font_manager_resolve_font(
  native_font_match_options_t options,
);
@Native<native_font_family_capabilities_t Function(Pointer<Char>)>()
external native_font_family_capabilities_t
native_font_manager_get_family_capabilities(Pointer<Char> family_name);
@Native<native_font_face_info_t Function(Pointer<Char>, UnsignedLong)>()
external native_font_face_info_t native_font_manager_get_family_face_at(
  Pointer<Char> family_name,
  int index,
);
@Native<Bool Function()>()
external bool native_font_manager_refresh();
@Native<
  native_listener_id_t Function(
    native_font_manager_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_font_manager_add_listener(
  native_font_manager_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_font_manager_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_font_manager_add_listener_async(
  native_font_manager_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_font_manager_remove_listener(int listener_id);
@Native<native_preferences_t Function()>()
external int native_preferences_create();
@Native<native_preferences_t Function(Pointer<Char>)>()
external int native_preferences_create_with_scope(Pointer<Char> scope);
@Native<Bool Function()>()
external bool native_preferences_is_supported();
@Native<Bool Function(native_preferences_t, Pointer<Char>, Pointer<Char>)>()
external bool native_preferences_set(
  int preferences,
  Pointer<Char> key,
  Pointer<Char> value,
);
@Native<
  Pointer<Char> Function(native_preferences_t, Pointer<Char>, Pointer<Char>)
>()
external Pointer<Char> native_preferences_get(
  int preferences,
  Pointer<Char> key,
  Pointer<Char> default_value,
);
@Native<Pointer<Char> Function(native_preferences_t, Pointer<Char>)>()
external Pointer<Char> native_preferences_get_optional(
  int preferences,
  Pointer<Char> key,
);
@Native<Bool Function(native_preferences_t, Pointer<Char>)>()
external bool native_preferences_remove(int preferences, Pointer<Char> key);
@Native<Bool Function(native_preferences_t)>()
external bool native_preferences_clear(int preferences);
@Native<Bool Function(native_preferences_t, Pointer<Char>)>()
external bool native_preferences_contains(int preferences, Pointer<Char> key);
@Native<native_string_list_t Function(native_preferences_t)>()
external native_string_list_t native_preferences_get_keys(int preferences);
@Native<UnsignedLong Function(native_preferences_t)>()
external int native_preferences_get_size(int preferences);
@Native<native_string_map_t Function(native_preferences_t)>()
external native_string_map_t native_preferences_get_all(int preferences);
@Native<Pointer<Char> Function(native_preferences_t)>()
external Pointer<Char> native_preferences_get_scope(int preferences);
@Native<Void Function(native_preferences_t)>()
external void native_preferences_free(int preferences);
@Native<Void Function(Pointer<native_secure_read_result_t>)>()
external void native_secure_read_result_free(
  Pointer<native_secure_read_result_t> value,
);
@Native<native_secure_storage_t Function()>()
external int native_secure_storage_create();
@Native<native_secure_storage_t Function(Pointer<Char>)>()
external int native_secure_storage_create_with_scope(Pointer<Char> scope);
@Native<Bool Function()>()
external bool native_secure_storage_is_supported();
@Native<Bool Function()>()
external bool native_secure_storage_is_available();
@Native<Void Function(native_secure_storage_t, UnsignedInt)>(
  symbol: 'native_secure_storage_set_accessibility',
)
external void _native_secure_storage_set_accessibility(
  int secure_storage,
  int accessibility,
);
void native_secure_storage_set_accessibility(
  int secure_storage,
  native_secure_storage_accessibility_t accessibility,
) => _native_secure_storage_set_accessibility(
  secure_storage,
  accessibility.value,
);
@Native<UnsignedInt Function(native_secure_storage_t)>(
  symbol: 'native_secure_storage_get_accessibility',
)
external int _native_secure_storage_get_accessibility(int secure_storage);
native_secure_storage_accessibility_t native_secure_storage_get_accessibility(
  int secure_storage,
) => native_secure_storage_accessibility_t.fromValue(
  _native_secure_storage_get_accessibility(secure_storage),
);
@Native<Void Function(native_secure_storage_t, Bool)>()
external void native_secure_storage_set_interaction_allowed(
  int secure_storage,
  bool is_interaction_allowed,
);
@Native<Bool Function(native_secure_storage_t)>()
external bool native_secure_storage_is_interaction_allowed(int secure_storage);
@Native<Bool Function(native_secure_storage_t, Pointer<Char>, Pointer<Char>)>()
external bool native_secure_storage_set(
  int secure_storage,
  Pointer<Char> key,
  Pointer<Char> value,
);
@Native<
  Pointer<Char> Function(native_secure_storage_t, Pointer<Char>, Pointer<Char>)
>()
external Pointer<Char> native_secure_storage_get(
  int secure_storage,
  Pointer<Char> key,
  Pointer<Char> default_value,
);
@Native<Bool Function(native_secure_storage_t, Pointer<Char>)>()
external bool native_secure_storage_remove(
  int secure_storage,
  Pointer<Char> key,
);
@Native<Bool Function(native_secure_storage_t)>()
external bool native_secure_storage_clear(int secure_storage);
@Native<Bool Function(native_secure_storage_t, Pointer<Char>)>()
external bool native_secure_storage_contains(
  int secure_storage,
  Pointer<Char> key,
);
@Native<native_string_list_t Function(native_secure_storage_t)>()
external native_string_list_t native_secure_storage_get_keys(
  int secure_storage,
);
@Native<UnsignedLong Function(native_secure_storage_t)>()
external int native_secure_storage_get_size(int secure_storage);
@Native<native_string_map_t Function(native_secure_storage_t)>()
external native_string_map_t native_secure_storage_get_all(int secure_storage);
@Native<
  native_secure_read_result_t Function(native_secure_storage_t, Pointer<Char>)
>()
external native_secure_read_result_t native_secure_storage_read(
  int secure_storage,
  Pointer<Char> key,
);
@Native<Bool Function(native_secure_storage_t, Pointer<Char>, Pointer<Char>)>()
external bool native_secure_storage_write_base64(
  int secure_storage,
  Pointer<Char> key,
  Pointer<Char> base64_data,
);
@Native<
  native_secure_read_result_t Function(native_secure_storage_t, Pointer<Char>)
>()
external native_secure_read_result_t native_secure_storage_read_base64(
  int secure_storage,
  Pointer<Char> key,
);
@Native<native_string_list_t Function(native_secure_storage_t, Pointer<Char>)>()
external native_string_list_t native_secure_storage_get_keys_with_prefix(
  int secure_storage,
  Pointer<Char> prefix,
);
@Native<Pointer<Char> Function(native_secure_storage_t)>()
external Pointer<Char> native_secure_storage_get_scope(int secure_storage);
@Native<Void Function(native_secure_storage_t)>()
external void native_secure_storage_free(int secure_storage);
@Native<Void Function(Pointer<native_biometric_type_list_t>)>()
external void native_biometric_type_list_free(
  Pointer<native_biometric_type_list_t> list,
);
@Native<Void Function(Pointer<native_biometric_auth_options_t>)>()
external void native_biometric_auth_options_free(
  Pointer<native_biometric_auth_options_t> value,
);
@Native<Void Function(Pointer<native_biometric_auth_result_t>)>()
external void native_biometric_auth_result_free(
  Pointer<native_biometric_auth_result_t> value,
);
@Native<Bool Function()>()
external bool native_biometric_auth_is_supported();
@Native<UnsignedInt Function()>(
  symbol: 'native_biometric_auth_get_availability',
)
external int _native_biometric_auth_get_availability();
native_biometric_availability_t native_biometric_auth_get_availability() =>
    native_biometric_availability_t.fromValue(
      _native_biometric_auth_get_availability(),
    );
@Native<Bool Function()>()
external bool native_biometric_auth_is_device_credential_available();
@Native<native_biometric_type_list_t Function()>()
external native_biometric_type_list_t
native_biometric_auth_get_available_types();
@Native<
  native_biometric_auth_request_id_t Function(
    Pointer<Char>,
    native_biometric_auth_options_t,
    native_biometric_auth_authenticate_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_biometric_auth_authenticate(
  Pointer<Char> reason,
  native_biometric_auth_options_t options,
  native_biometric_auth_authenticate_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_biometric_auth_request_id_t)>()
external bool native_biometric_auth_cancel_authentication(int request_id);
@Native<Bool Function(native_biometric_auth_request_id_t)>()
external bool native_biometric_auth_is_authentication_pending(int request_id);
@Native<Void Function(Pointer<native_barcode_scan_options_t>)>()
external void native_barcode_scan_options_free(
  Pointer<native_barcode_scan_options_t> value,
);
@Native<UnsignedInt Function(native_barcode_t)>(
  symbol: 'native_barcode_get_format',
)
external int _native_barcode_get_format(int barcode);
native_barcode_format_t native_barcode_get_format(int barcode) =>
    native_barcode_format_t.fromValue(_native_barcode_get_format(barcode));
@Native<Pointer<Char> Function(native_barcode_t)>()
external Pointer<Char> native_barcode_get_text(int barcode);
@Native<Pointer<Char> Function(native_barcode_t)>()
external Pointer<Char> native_barcode_get_raw_bytes_base64(int barcode);
@Native<native_rectangle_t Function(native_barcode_t)>()
external native_rectangle_t native_barcode_get_bounds(int barcode);
@Native<Void Function(native_barcode_t)>()
external void native_barcode_free(int barcode);
@Native<Void Function(Pointer<native_barcode_list_t>)>()
external void native_barcode_list_free(Pointer<native_barcode_list_t> list);
@Native<Void Function(Pointer<native_barcode_list_t>)>()
external void native_barcode_list_release(Pointer<native_barcode_list_t> list);
@Native<UnsignedInt Function(native_barcode_scan_session_t)>(
  symbol: 'native_barcode_scan_session_get_status',
)
external int _native_barcode_scan_session_get_status(int barcode_scan_session);
native_barcode_scan_status_t native_barcode_scan_session_get_status(
  int barcode_scan_session,
) => native_barcode_scan_status_t.fromValue(
  _native_barcode_scan_session_get_status(barcode_scan_session),
);
@Native<Pointer<Char> Function(native_barcode_scan_session_t)>()
external Pointer<Char> native_barcode_scan_session_get_error_message(
  int barcode_scan_session,
);
@Native<native_barcode_list_t Function(native_barcode_scan_session_t)>()
external native_barcode_list_t native_barcode_scan_session_get_barcodes(
  int barcode_scan_session,
);
@Native<Void Function(native_barcode_scan_session_t)>()
external void native_barcode_scan_session_free(int barcode_scan_session);
@Native<Bool Function()>()
external bool native_barcode_scanner_is_system_scanner_supported();
@Native<Bool Function()>()
external bool native_barcode_scanner_is_image_detection_supported();
@Native<
  Void Function(
    native_barcode_scan_options_t,
    native_barcode_scanner_scan_with_system_ui_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_barcode_scanner_scan_with_system_ui(
  native_barcode_scan_options_t options,
  native_barcode_scanner_scan_with_system_ui_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_image_t,
    UnsignedInt,
    native_barcode_scanner_detect_in_image_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_barcode_scanner_detect_in_image(
  int image,
  int format_mask,
  native_barcode_scanner_detect_in_image_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<native_image_t Function(Pointer<Char>, UnsignedInt, native_size_t)>(
  symbol: 'native_barcode_scanner_generate_barcode',
)
external int _native_barcode_scanner_generate_barcode(
  Pointer<Char> content,
  int format,
  native_size_t pixel_size,
);
int native_barcode_scanner_generate_barcode(
  Pointer<Char> content,
  native_barcode_format_t format,
  native_size_t pixel_size,
) =>
    _native_barcode_scanner_generate_barcode(content, format.value, pixel_size);
@Native<Void Function(Pointer<native_location_options_t>)>()
external void native_location_options_free(
  Pointer<native_location_options_t> value,
);
@Native<Void Function(Pointer<native_location_t>)>()
external void native_location_free(Pointer<native_location_t> value);
@Native<Void Function(Pointer<native_location_query_result_t>)>()
external void native_location_query_result_free(
  Pointer<native_location_query_result_t> value,
);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_name(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_formatted_address(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_country(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_country_code(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_administrative_area(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_locality(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_sub_locality(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_thoroughfare(int geo_place);
@Native<Pointer<Char> Function(native_geo_place_t)>()
external Pointer<Char> native_geo_place_get_postal_code(int geo_place);
@Native<Double Function(native_geo_place_t)>()
external double native_geo_place_get_latitude(int geo_place);
@Native<Double Function(native_geo_place_t)>()
external double native_geo_place_get_longitude(int geo_place);
@Native<Void Function(native_geo_place_t)>()
external void native_geo_place_free(int geo_place);
@Native<Void Function(Pointer<native_geo_place_list_t>)>()
external void native_geo_place_list_free(Pointer<native_geo_place_list_t> list);
@Native<Void Function(Pointer<native_geo_place_list_t>)>()
external void native_geo_place_list_release(
  Pointer<native_geo_place_list_t> list,
);
@Native<UnsignedInt Function(native_geocode_session_t)>(
  symbol: 'native_geocode_session_get_status',
)
external int _native_geocode_session_get_status(int geocode_session);
native_location_status_t native_geocode_session_get_status(
  int geocode_session,
) => native_location_status_t.fromValue(
  _native_geocode_session_get_status(geocode_session),
);
@Native<Pointer<Char> Function(native_geocode_session_t)>()
external Pointer<Char> native_geocode_session_get_error_message(
  int geocode_session,
);
@Native<native_geo_place_list_t Function(native_geocode_session_t)>()
external native_geo_place_list_t native_geocode_session_get_places(
  int geocode_session,
);
@Native<Void Function(native_geocode_session_t)>()
external void native_geocode_session_free(int geocode_session);
@Native<Bool Function()>()
external bool native_location_manager_is_supported();
@Native<Bool Function()>()
external bool native_location_manager_is_geocoding_supported();
@Native<Bool Function()>()
external bool native_location_manager_is_location_service_enabled();
@Native<
  native_location_request_id_t Function(
    native_location_options_t,
    native_location_manager_request_single_location_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_location_manager_request_single_location(
  native_location_options_t options,
  native_location_manager_request_single_location_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_location_request_id_t)>()
external bool native_location_manager_cancel_single_location(int request_id);
@Native<Bool Function(native_location_request_id_t)>()
external bool native_location_manager_is_single_location_pending(
  int request_id,
);
@Native<Bool Function(native_location_options_t)>()
external bool native_location_manager_start_updating(
  native_location_options_t options,
);
@Native<Void Function()>()
external void native_location_manager_stop_updating();
@Native<Bool Function()>()
external bool native_location_manager_is_updating();
@Native<
  Void Function(
    Double,
    Double,
    Pointer<Char>,
    native_location_manager_reverse_geocode_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_location_manager_reverse_geocode(
  double latitude,
  double longitude,
  Pointer<Char> locale,
  native_location_manager_reverse_geocode_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<Char>,
    Pointer<Char>,
    native_location_manager_geocode_address_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_location_manager_geocode_address(
  Pointer<Char> address,
  Pointer<Char> locale,
  native_location_manager_geocode_address_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_location_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_location_manager_add_listener(
  native_location_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_location_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_location_manager_add_listener_async(
  native_location_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_location_manager_remove_listener(int listener_id);
@Native<Bool Function()>()
external bool native_sensor_manager_is_supported();
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_sensor_manager_is_sensor_available',
)
external bool _native_sensor_manager_is_sensor_available(int type);
bool native_sensor_manager_is_sensor_available(native_sensor_type_t type) =>
    _native_sensor_manager_is_sensor_available(type.value);
@Native<Bool Function(UnsignedInt, UnsignedInt)>(
  symbol: 'native_sensor_manager_start_sensor',
)
external bool _native_sensor_manager_start_sensor(int type, int rate);
bool native_sensor_manager_start_sensor(
  native_sensor_type_t type,
  native_sensor_sampling_rate_t rate,
) => _native_sensor_manager_start_sensor(type.value, rate.value);
@Native<Bool Function(UnsignedInt)>(symbol: 'native_sensor_manager_stop_sensor')
external bool _native_sensor_manager_stop_sensor(int type);
bool native_sensor_manager_stop_sensor(native_sensor_type_t type) =>
    _native_sensor_manager_stop_sensor(type.value);
@Native<Void Function()>()
external void native_sensor_manager_stop_all_sensors();
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_sensor_manager_is_sensor_active',
)
external bool _native_sensor_manager_is_sensor_active(int type);
bool native_sensor_manager_is_sensor_active(native_sensor_type_t type) =>
    _native_sensor_manager_is_sensor_active(type.value);
@Native<Bool Function(Bool)>()
external bool native_sensor_manager_set_proximity_screen_off_enabled(
  bool is_enabled,
);
@Native<Bool Function()>()
external bool native_sensor_manager_is_proximity_screen_off_enabled();
@Native<
  native_listener_id_t Function(
    native_sensor_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_sensor_manager_add_listener(
  native_sensor_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_sensor_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_sensor_manager_add_listener_async(
  native_sensor_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_sensor_manager_remove_listener(int listener_id);
@Native<native_launch_at_login_t Function()>()
external int native_launch_at_login_create();
@Native<native_launch_at_login_t Function(Pointer<Char>)>()
external int native_launch_at_login_create_with_id(Pointer<Char> id);
@Native<native_launch_at_login_t Function(Pointer<Char>, Pointer<Char>)>()
external int native_launch_at_login_create_with_id_and_display_name(
  Pointer<Char> id,
  Pointer<Char> display_name,
);
@Native<Bool Function()>()
external bool native_launch_at_login_is_supported();
@Native<Pointer<Char> Function(native_launch_at_login_t)>()
external Pointer<Char> native_launch_at_login_get_id(int launch_at_login);
@Native<Pointer<Char> Function(native_launch_at_login_t)>()
external Pointer<Char> native_launch_at_login_get_display_name(
  int launch_at_login,
);
@Native<Bool Function(native_launch_at_login_t, Pointer<Char>)>()
external bool native_launch_at_login_set_display_name(
  int launch_at_login,
  Pointer<Char> display_name,
);
@Native<
  Bool Function(native_launch_at_login_t, Pointer<Char>, native_string_list_t)
>()
external bool native_launch_at_login_set_program(
  int launch_at_login,
  Pointer<Char> executable_path,
  native_string_list_t arguments,
);
@Native<Pointer<Char> Function(native_launch_at_login_t)>()
external Pointer<Char> native_launch_at_login_get_executable_path(
  int launch_at_login,
);
@Native<native_string_list_t Function(native_launch_at_login_t)>()
external native_string_list_t native_launch_at_login_get_arguments(
  int launch_at_login,
);
@Native<Bool Function(native_launch_at_login_t)>()
external bool native_launch_at_login_enable(int launch_at_login);
@Native<Bool Function(native_launch_at_login_t)>()
external bool native_launch_at_login_disable(int launch_at_login);
@Native<Bool Function(native_launch_at_login_t)>()
external bool native_launch_at_login_is_enabled(int launch_at_login);
@Native<Void Function(native_launch_at_login_t)>()
external void native_launch_at_login_free(int launch_at_login);
@Native<native_message_dialog_t Function(Pointer<Char>, Pointer<Char>)>()
external int native_message_dialog_create(
  Pointer<Char> title,
  Pointer<Char> message,
);
@Native<Bool Function()>()
external bool native_message_dialog_is_extended_supported();
@Native<
  Bool Function(
    native_message_dialog_t,
    Pointer<Char>,
    Pointer<Char>,
    Pointer<Char>,
  )
>()
external bool native_message_dialog_set_buttons(
  int message_dialog,
  Pointer<Char> primary,
  Pointer<Char> secondary,
  Pointer<Char> close,
);
@Native<Bool Function(native_message_dialog_t, UnsignedInt)>(
  symbol: 'native_message_dialog_set_default_button',
)
external bool _native_message_dialog_set_default_button(
  int message_dialog,
  int button,
);
bool native_message_dialog_set_default_button(
  int message_dialog,
  native_message_dialog_result_t button,
) => _native_message_dialog_set_default_button(message_dialog, button.value);
@Native<Bool Function(native_message_dialog_t, native_window_t)>()
external bool native_message_dialog_set_parent_window(
  int message_dialog,
  int window,
);
@Native<UnsignedInt Function(native_message_dialog_t)>(
  symbol: 'native_message_dialog_get_result',
)
external int _native_message_dialog_get_result(int message_dialog);
native_message_dialog_result_t native_message_dialog_get_result(
  int message_dialog,
) => native_message_dialog_result_t.fromValue(
  _native_message_dialog_get_result(message_dialog),
);
@Native<Bool Function(native_message_dialog_t)>()
external bool native_message_dialog_is_open(int message_dialog);
@Native<Bool Function(native_message_dialog_t, Bool)>()
external bool native_message_dialog_set_input_enabled(
  int message_dialog,
  bool enabled,
);
@Native<Bool Function(native_message_dialog_t, Pointer<Char>)>()
external bool native_message_dialog_set_input_text(
  int message_dialog,
  Pointer<Char> text,
);
@Native<Pointer<Char> Function(native_message_dialog_t)>()
external Pointer<Char> native_message_dialog_get_input_text(int message_dialog);
@Native<Bool Function(native_message_dialog_t, Pointer<Char>, Bool)>()
external bool native_message_dialog_set_checkbox(
  int message_dialog,
  Pointer<Char> label,
  bool checked,
);
@Native<Bool Function(native_message_dialog_t)>()
external bool native_message_dialog_is_checkbox_checked(int message_dialog);
@Native<Bool Function(native_message_dialog_t, Double)>()
external bool native_message_dialog_set_progress(
  int message_dialog,
  double value,
);
@Native<Void Function(native_message_dialog_t, Pointer<Char>)>()
external void native_message_dialog_set_title(
  int message_dialog,
  Pointer<Char> title,
);
@Native<Pointer<Char> Function(native_message_dialog_t)>()
external Pointer<Char> native_message_dialog_get_title(int message_dialog);
@Native<Void Function(native_message_dialog_t, Pointer<Char>)>()
external void native_message_dialog_set_message(
  int message_dialog,
  Pointer<Char> message,
);
@Native<Pointer<Char> Function(native_message_dialog_t)>()
external Pointer<Char> native_message_dialog_get_message(int message_dialog);
@Native<UnsignedInt Function(native_message_dialog_t)>(
  symbol: 'native_message_dialog_get_modality',
)
external int _native_message_dialog_get_modality(int message_dialog);
native_dialog_modality_t native_message_dialog_get_modality(
  int message_dialog,
) => native_dialog_modality_t.fromValue(
  _native_message_dialog_get_modality(message_dialog),
);
@Native<Void Function(native_message_dialog_t, UnsignedInt)>(
  symbol: 'native_message_dialog_set_modality',
)
external void _native_message_dialog_set_modality(
  int message_dialog,
  int modality,
);
void native_message_dialog_set_modality(
  int message_dialog,
  native_dialog_modality_t modality,
) => _native_message_dialog_set_modality(message_dialog, modality.value);
@Native<Bool Function(native_message_dialog_t)>()
external bool native_message_dialog_open(int message_dialog);
@Native<
  Void Function(
    native_message_dialog_t,
    native_message_dialog_open_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_message_dialog_open_async(
  int message_dialog,
  native_message_dialog_open_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_message_dialog_t)>()
external bool native_message_dialog_close(int message_dialog);
@Native<Void Function(native_message_dialog_t)>()
external void native_message_dialog_free(int message_dialog);
@Native<native_file_dialog_t Function(UnsignedInt)>(
  symbol: 'native_file_dialog_create',
)
external int _native_file_dialog_create(int mode);
int native_file_dialog_create(native_file_dialog_mode_t mode) =>
    _native_file_dialog_create(mode.value);
@Native<Bool Function()>()
external bool native_file_dialog_is_supported();
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_file_dialog_is_mode_supported',
)
external bool _native_file_dialog_is_mode_supported(int mode);
bool native_file_dialog_is_mode_supported(native_file_dialog_mode_t mode) =>
    _native_file_dialog_is_mode_supported(mode.value);
@Native<Bool Function(native_file_dialog_t, native_window_t)>()
external bool native_file_dialog_set_parent_window(int file_dialog, int window);
@Native<Bool Function(native_file_dialog_t, native_string_list_t)>()
external bool native_file_dialog_set_file_types(
  int file_dialog,
  native_string_list_t extensions,
);
@Native<Bool Function(native_file_dialog_t, Pointer<Char>)>()
external bool native_file_dialog_set_suggested_file_name(
  int file_dialog,
  Pointer<Char> name,
);
@Native<Bool Function(native_file_dialog_t, Pointer<Char>)>()
external bool native_file_dialog_set_prompt(
  int file_dialog,
  Pointer<Char> prompt,
);
@Native<Pointer<Char> Function(native_file_dialog_t)>()
external Pointer<Char> native_file_dialog_get_prompt(int file_dialog);
@Native<Bool Function(native_file_dialog_t, Pointer<Char>)>()
external bool native_file_dialog_set_message(
  int file_dialog,
  Pointer<Char> message,
);
@Native<Pointer<Char> Function(native_file_dialog_t)>()
external Pointer<Char> native_file_dialog_get_message(int file_dialog);
@Native<Bool Function(native_file_dialog_t, Bool)>()
external bool native_file_dialog_set_can_create_directories(
  int file_dialog,
  bool can_create_directories,
);
@Native<Bool Function(native_file_dialog_t)>()
external bool native_file_dialog_get_can_create_directories(int file_dialog);
@Native<UnsignedInt Function(native_file_dialog_t)>(
  symbol: 'native_file_dialog_get_modality',
)
external int _native_file_dialog_get_modality(int file_dialog);
native_dialog_modality_t native_file_dialog_get_modality(int file_dialog) =>
    native_dialog_modality_t.fromValue(
      _native_file_dialog_get_modality(file_dialog),
    );
@Native<Void Function(native_file_dialog_t, UnsignedInt)>(
  symbol: 'native_file_dialog_set_modality',
)
external void _native_file_dialog_set_modality(int file_dialog, int modality);
void native_file_dialog_set_modality(
  int file_dialog,
  native_dialog_modality_t modality,
) => _native_file_dialog_set_modality(file_dialog, modality.value);
@Native<Bool Function(native_file_dialog_t)>()
external bool native_file_dialog_open(int file_dialog);
@Native<
  Void Function(
    native_file_dialog_t,
    native_file_dialog_open_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_file_dialog_open_async(
  int file_dialog,
  native_file_dialog_open_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_file_dialog_t)>()
external bool native_file_dialog_close(int file_dialog);
@Native<UnsignedInt Function(native_file_dialog_t)>(
  symbol: 'native_file_dialog_get_result',
)
external int _native_file_dialog_get_result(int file_dialog);
native_file_dialog_result_t native_file_dialog_get_result(int file_dialog) =>
    native_file_dialog_result_t.fromValue(
      _native_file_dialog_get_result(file_dialog),
    );
@Native<native_string_list_t Function(native_file_dialog_t)>()
external native_string_list_t native_file_dialog_get_paths(int file_dialog);
@Native<UnsignedLong Function(native_file_dialog_t)>()
external int native_file_dialog_get_selected_file_count(int file_dialog);
@Native<Pointer<Char> Function(native_file_dialog_t, UnsignedLong)>()
external Pointer<Char> native_file_dialog_get_selected_file_name(
  int file_dialog,
  int index,
);
@Native<Pointer<Char> Function(native_file_dialog_t, UnsignedLong)>()
external Pointer<Char> native_file_dialog_get_selected_file_mime_type(
  int file_dialog,
  int index,
);
@Native<Pointer<Char> Function(native_file_dialog_t, UnsignedLong)>()
external Pointer<Char> native_file_dialog_get_selected_file_data_base64(
  int file_dialog,
  int index,
);
@Native<LongLong Function(native_file_dialog_t, UnsignedLong)>()
external int native_file_dialog_get_selected_file_size(
  int file_dialog,
  int index,
);
@Native<
  Void Function(
    native_file_dialog_t,
    UnsignedLong,
    Pointer<Char>,
    native_file_dialog_copy_selected_file_to_path_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_file_dialog_copy_selected_file_to_path_async(
  int file_dialog,
  int index,
  Pointer<Char> destination_path,
  native_file_dialog_copy_selected_file_to_path_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_file_dialog_t,
    Pointer<Char>,
    native_file_dialog_write_saved_file_from_path_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_file_dialog_write_saved_file_from_path_async(
  int file_dialog,
  Pointer<Char> source_path,
  native_file_dialog_write_saved_file_from_path_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(native_file_dialog_t)>()
external void native_file_dialog_clear_selected_files(int file_dialog);
@Native<Pointer<Char> Function(native_file_dialog_t)>()
external Pointer<Char> native_file_dialog_get_last_error(int file_dialog);
@Native<Void Function(native_file_dialog_t)>()
external void native_file_dialog_free(int file_dialog);
@Native<Pointer<Char> Function(native_picked_contact_t)>()
external Pointer<Char> native_picked_contact_get_identifier(int picked_contact);
@Native<Pointer<Char> Function(native_picked_contact_t)>()
external Pointer<Char> native_picked_contact_get_display_name(
  int picked_contact,
);
@Native<native_string_list_t Function(native_picked_contact_t)>()
external native_string_list_t native_picked_contact_get_phone_numbers(
  int picked_contact,
);
@Native<native_string_list_t Function(native_picked_contact_t)>()
external native_string_list_t native_picked_contact_get_emails(
  int picked_contact,
);
@Native<Void Function(native_picked_contact_t)>()
external void native_picked_contact_free(int picked_contact);
@Native<Void Function(Pointer<native_picked_contact_list_t>)>()
external void native_picked_contact_list_free(
  Pointer<native_picked_contact_list_t> list,
);
@Native<Void Function(Pointer<native_picked_contact_list_t>)>()
external void native_picked_contact_list_release(
  Pointer<native_picked_contact_list_t> list,
);
@Native<UnsignedInt Function(native_contact_pick_session_t)>(
  symbol: 'native_contact_pick_session_get_status',
)
external int _native_contact_pick_session_get_status(int contact_pick_session);
native_contact_pick_status_t native_contact_pick_session_get_status(
  int contact_pick_session,
) => native_contact_pick_status_t.fromValue(
  _native_contact_pick_session_get_status(contact_pick_session),
);
@Native<Pointer<Char> Function(native_contact_pick_session_t)>()
external Pointer<Char> native_contact_pick_session_get_error_message(
  int contact_pick_session,
);
@Native<native_picked_contact_list_t Function(native_contact_pick_session_t)>()
external native_picked_contact_list_t native_contact_pick_session_get_contacts(
  int contact_pick_session,
);
@Native<Void Function(native_contact_pick_session_t)>()
external void native_contact_pick_session_free(int contact_pick_session);
@Native<Bool Function()>()
external bool native_contact_picker_is_supported();
@Native<
  Void Function(
    Bool,
    native_contact_picker_pick_contacts_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_contact_picker_pick_contacts(
  bool allow_multiple,
  native_contact_picker_pick_contacts_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(Pointer<native_notification_permission_options_t>)>()
external void native_notification_permission_options_free(
  Pointer<native_notification_permission_options_t> value,
);
@Native<Void Function(Pointer<native_notification_permission_result_t>)>()
external void native_notification_permission_result_free(
  Pointer<native_notification_permission_result_t> value,
);
@Native<Void Function(Pointer<native_notification_channel_t>)>()
external void native_notification_channel_free(
  Pointer<native_notification_channel_t> value,
);
@Native<Void Function(Pointer<native_notification_request_t>)>()
external void native_notification_request_free(
  Pointer<native_notification_request_t> value,
);
@Native<Bool Function()>()
external bool native_notification_manager_is_supported();
@Native<Bool Function()>()
external bool native_notification_manager_initialize();
@Native<Bool Function(Pointer<Char>, UnsignedInt)>(
  symbol: 'native_notification_manager_initialize_for_app',
)
external bool _native_notification_manager_initialize_for_app(
  Pointer<Char> app_name,
  int shortcut_policy,
);
bool native_notification_manager_initialize_for_app(
  Pointer<Char> app_name,
  native_notification_shortcut_policy_t shortcut_policy,
) => _native_notification_manager_initialize_for_app(
  app_name,
  shortcut_policy.value,
);
@Native<Void Function()>()
external void native_notification_manager_shutdown();
@Native<
  Void Function(
    native_notification_manager_get_permission_status_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_notification_manager_get_permission_status_async(
  native_notification_manager_get_permission_status_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_notification_permission_options_t,
    native_notification_manager_request_permission_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_notification_manager_request_permission_async(
  native_notification_permission_options_t options,
  native_notification_manager_request_permission_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_notification_channel_t)>()
external bool native_notification_manager_register_channel(
  native_notification_channel_t channel,
);
@Native<
  Void Function(
    native_notification_request_t,
    native_notification_manager_post_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_notification_manager_post_async(
  native_notification_request_t request,
  native_notification_manager_post_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Bool Function(Pointer<Char>, Pointer<Char>, Pointer<Char>, Pointer<Char>)
>()
external bool native_notification_manager_show(
  Pointer<Char> title,
  Pointer<Char> message,
  Pointer<Char> tag,
  Pointer<Char> button_label,
);
@Native<
  Bool Function(
    Pointer<Char>,
    Pointer<Char>,
    Pointer<Char>,
    Pointer<Char>,
    Bool,
    native_string_list_t,
  )
>()
external bool native_notification_manager_show_local(
  Pointer<Char> tag,
  Pointer<Char> title,
  Pointer<Char> subtitle,
  Pointer<Char> message,
  bool is_silent,
  native_string_list_t actions,
);
@Native<Bool Function(Pointer<Char>)>()
external bool native_notification_manager_remove(Pointer<Char> tag);
@Native<Bool Function()>()
external bool native_notification_manager_remove_all();
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_notification_manager_get_last_error();
@Native<
  native_listener_id_t Function(
    native_notification_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_notification_manager_add_listener(
  native_notification_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_notification_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_notification_manager_add_listener_async(
  native_notification_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_notification_manager_remove_listener(int listener_id);
@Native<Void Function(Pointer<native_image_rgba_buffer_t>)>()
external void native_image_rgba_buffer_free(
  Pointer<native_image_rgba_buffer_t> value,
);
@Native<native_image_t Function(Pointer<Char>)>()
external int native_image_from_file(Pointer<Char> file_path);
@Native<native_image_t Function(Pointer<Char>)>()
external int native_image_from_base64(Pointer<Char> base64_data);
@Native<native_image_t Function(native_bytes_view_t)>()
external int native_image_from_bytes(native_bytes_view_t data);
@Native<native_size_t Function(native_image_t)>()
external native_size_t native_image_get_size(int image);
@Native<Pointer<Char> Function(native_image_t)>()
external Pointer<Char> native_image_get_format(int image);
@Native<Pointer<Char> Function(native_image_t)>()
external Pointer<Char> native_image_to_base64(int image);
@Native<native_bytes_t Function(native_image_t)>()
external native_bytes_t native_image_to_png_data(int image);
@Native<native_image_t Function(native_image_t, Int)>()
external int native_image_make_thumbnail(int image, int max_pixel_size);
@Native<native_image_rgba_buffer_t Function(native_image_t, Int)>()
external native_image_rgba_buffer_t native_image_decode_oriented_rgba(
  int image,
  int max_dimension,
);
@Native<Bool Function(native_image_t, Pointer<Char>)>()
external bool native_image_save_to_file(int image, Pointer<Char> file_path);
@Native<Pointer<Void> Function(native_image_t)>()
external Pointer<Void> native_image_get_native_object(int image);
@Native<Void Function(native_image_t)>()
external void native_image_free(int image);
@Native<Void Function(Pointer<native_media_save_result_t>)>()
external void native_media_save_result_free(
  Pointer<native_media_save_result_t> value,
);
@Native<Bool Function()>()
external bool native_media_library_is_supported();
@Native<
  Void Function(
    native_image_t,
    Pointer<Char>,
    native_media_library_save_image_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_media_library_save_image(
  int image,
  Pointer<Char> album_name,
  native_media_library_save_image_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<Char>,
    Pointer<Char>,
    native_media_library_save_image_file_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_media_library_save_image_file(
  Pointer<Char> file_path,
  Pointer<Char> album_name,
  native_media_library_save_image_file_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<Char>,
    Pointer<Char>,
    native_media_library_save_video_file_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_media_library_save_video_file(
  Pointer<Char> file_path,
  Pointer<Char> album_name,
  native_media_library_save_video_file_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(Pointer<native_media_pick_options_t>)>()
external void native_media_pick_options_free(
  Pointer<native_media_pick_options_t> value,
);
@Native<Void Function(Pointer<native_camera_capture_options_t>)>()
external void native_camera_capture_options_free(
  Pointer<native_camera_capture_options_t> value,
);
@Native<Void Function(Pointer<native_camera_capture_result_t>)>()
external void native_camera_capture_result_free(
  Pointer<native_camera_capture_result_t> value,
);
@Native<UnsignedInt Function(native_media_asset_t)>(
  symbol: 'native_media_asset_get_media_type',
)
external int _native_media_asset_get_media_type(int media_asset);
native_media_type_t native_media_asset_get_media_type(int media_asset) =>
    native_media_type_t.fromValue(
      _native_media_asset_get_media_type(media_asset),
    );
@Native<Pointer<Char> Function(native_media_asset_t)>()
external Pointer<Char> native_media_asset_get_source_uri(int media_asset);
@Native<Pointer<Char> Function(native_media_asset_t)>()
external Pointer<Char> native_media_asset_get_local_path(int media_asset);
@Native<Pointer<Char> Function(native_media_asset_t)>()
external Pointer<Char> native_media_asset_get_file_name(int media_asset);
@Native<Pointer<Char> Function(native_media_asset_t)>()
external Pointer<Char> native_media_asset_get_mime_type(int media_asset);
@Native<LongLong Function(native_media_asset_t)>()
external int native_media_asset_get_byte_size(int media_asset);
@Native<native_size_t Function(native_media_asset_t)>()
external native_size_t native_media_asset_get_pixel_size(int media_asset);
@Native<Double Function(native_media_asset_t)>()
external double native_media_asset_get_duration(int media_asset);
@Native<Pointer<Char> Function(native_media_asset_t)>()
external Pointer<Char> native_media_asset_get_paired_video_local_path(
  int media_asset,
);
@Native<
  Void Function(
    native_media_asset_t,
    Int,
    native_media_asset_load_thumbnail_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_media_asset_load_thumbnail(
  int media_asset,
  int max_dimension_px,
  native_media_asset_load_thumbnail_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_media_asset_t)>()
external bool native_media_asset_release_local_copy(int media_asset);
@Native<Void Function(native_media_asset_t)>()
external void native_media_asset_free(int media_asset);
@Native<Void Function(Pointer<native_media_asset_list_t>)>()
external void native_media_asset_list_free(
  Pointer<native_media_asset_list_t> list,
);
@Native<Void Function(Pointer<native_media_asset_list_t>)>()
external void native_media_asset_list_release(
  Pointer<native_media_asset_list_t> list,
);
@Native<UnsignedInt Function(native_media_pick_session_t)>(
  symbol: 'native_media_pick_session_get_status',
)
external int _native_media_pick_session_get_status(int media_pick_session);
native_media_pick_status_t native_media_pick_session_get_status(
  int media_pick_session,
) => native_media_pick_status_t.fromValue(
  _native_media_pick_session_get_status(media_pick_session),
);
@Native<Pointer<Char> Function(native_media_pick_session_t)>()
external Pointer<Char> native_media_pick_session_get_error_message(
  int media_pick_session,
);
@Native<native_media_asset_list_t Function(native_media_pick_session_t)>()
external native_media_asset_list_t native_media_pick_session_get_assets(
  int media_pick_session,
);
@Native<Void Function(native_media_pick_session_t)>()
external void native_media_pick_session_free(int media_pick_session);
@Native<Bool Function()>()
external bool native_media_picker_is_supported();
@Native<Bool Function()>()
external bool native_media_picker_is_camera_supported();
@Native<
  Void Function(
    native_media_pick_options_t,
    native_media_picker_pick_media_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_media_picker_pick_media(
  native_media_pick_options_t options,
  native_media_picker_pick_media_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_camera_capture_options_t,
    native_media_picker_capture_from_camera_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_media_picker_capture_from_camera(
  native_camera_capture_options_t options,
  native_media_picker_capture_from_camera_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(Pointer<native_permission_list_t>)>()
external void native_permission_list_free(
  Pointer<native_permission_list_t> list,
);
@Native<Void Function(Pointer<native_permission_status_list_t>)>()
external void native_permission_status_list_free(
  Pointer<native_permission_status_list_t> list,
);
@Native<Void Function(Pointer<native_permission_request_item_t>)>()
external void native_permission_request_item_free(
  Pointer<native_permission_request_item_t> value,
);
@Native<Void Function(Pointer<native_permission_result_t>)>()
external void native_permission_result_free(
  Pointer<native_permission_result_t> value,
);
@Native<native_permission_list_t Function(native_permission_batch_result_t)>()
external native_permission_list_t
native_permission_batch_result_get_permissions(int permission_batch_result);
@Native<
  native_permission_status_list_t Function(native_permission_batch_result_t)
>()
external native_permission_status_list_t
native_permission_batch_result_get_statuses(int permission_batch_result);
@Native<UnsignedInt Function(native_permission_batch_result_t, UnsignedInt)>(
  symbol: 'native_permission_batch_result_get_status_for',
)
external int _native_permission_batch_result_get_status_for(
  int permission_batch_result,
  int permission,
);
native_permission_status_t native_permission_batch_result_get_status_for(
  int permission_batch_result,
  native_permission_t permission,
) => native_permission_status_t.fromValue(
  _native_permission_batch_result_get_status_for(
    permission_batch_result,
    permission.value,
  ),
);
@Native<Bool Function(native_permission_batch_result_t)>()
external bool native_permission_batch_result_is_all_granted(
  int permission_batch_result,
);
@Native<Pointer<Char> Function(native_permission_batch_result_t)>()
external Pointer<Char> native_permission_batch_result_get_error_message(
  int permission_batch_result,
);
@Native<Void Function(native_permission_batch_result_t)>()
external void native_permission_batch_result_free(int permission_batch_result);
@Native<Bool Function()>()
external bool native_permission_manager_is_supported();
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_permission_manager_is_permission_supported',
)
external bool _native_permission_manager_is_permission_supported(
  int permission,
);
bool native_permission_manager_is_permission_supported(
  native_permission_t permission,
) => _native_permission_manager_is_permission_supported(permission.value);
@Native<UnsignedInt Function(UnsignedInt)>(
  symbol: 'native_permission_manager_get_status',
)
external int _native_permission_manager_get_status(int permission);
native_permission_status_t native_permission_manager_get_status(
  native_permission_t permission,
) => native_permission_status_t.fromValue(
  _native_permission_manager_get_status(permission.value),
);
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_permission_manager_is_rationale_recommended',
)
external bool _native_permission_manager_is_rationale_recommended(
  int permission,
);
bool native_permission_manager_is_rationale_recommended(
  native_permission_t permission,
) => _native_permission_manager_is_rationale_recommended(permission.value);
@Native<
  Void Function(
    UnsignedInt,
    native_permission_manager_request_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>(symbol: 'native_permission_manager_request')
external void _native_permission_manager_request(
  int permission,
  native_permission_manager_request_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
void native_permission_manager_request(
  native_permission_t permission,
  native_permission_manager_request_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
) => _native_permission_manager_request(
  permission.value,
  callback,
  callback_user_data,
  callback_release_user_data,
);
@Native<
  Void Function(
    Pointer<native_permission_request_item_t>,
    Size,
    native_permission_manager_request_multiple_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_permission_manager_request_multiple(
  Pointer<native_permission_request_item_t> items,
  int items_count,
  native_permission_manager_request_multiple_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_permission_manager_open_app_settings_async_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_permission_manager_open_app_settings_async(
  native_permission_manager_open_app_settings_async_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<native_capture_source_t Function(native_display_t)>()
external int native_capture_source_from_display(int display);
@Native<native_capture_source_t Function(native_window_t)>()
external int native_capture_source_from_window(int window);
@Native<UnsignedInt Function(native_capture_source_t)>(
  symbol: 'native_capture_source_get_type',
)
external int _native_capture_source_get_type(int capture_source);
native_capture_source_type_t native_capture_source_get_type(
  int capture_source,
) => native_capture_source_type_t.fromValue(
  _native_capture_source_get_type(capture_source),
);
@Native<Pointer<Char> Function(native_capture_source_t)>()
external Pointer<Char> native_capture_source_get_name(int capture_source);
@Native<Void Function(native_capture_source_t)>()
external void native_capture_source_free(int capture_source);
@Native<Void Function(Pointer<native_view_capture_options_t>)>()
external void native_view_capture_options_free(
  Pointer<native_view_capture_options_t> value,
);
@Native<Void Function(Pointer<native_view_capture_result_t>)>()
external void native_view_capture_result_free(
  Pointer<native_view_capture_result_t> value,
);
@Native<Void Function(Pointer<native_capture_source_selection_options_t>)>()
external void native_capture_source_selection_options_free(
  Pointer<native_capture_source_selection_options_t> value,
);
@Native<Void Function(Pointer<native_screen_capture_options_t>)>()
external void native_screen_capture_options_free(
  Pointer<native_screen_capture_options_t> value,
);
@Native<Bool Function()>()
external bool native_screen_capturer_is_supported();
@Native<Bool Function()>()
external bool native_screen_capturer_has_permission();
@Native<Bool Function()>()
external bool native_screen_capturer_request_permission();
@Native<Bool Function()>()
external bool native_screen_capturer_open_permission_settings();
@Native<Bool Function()>()
external bool native_screen_capturer_is_source_selection_supported();
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_screen_capturer_is_direct_capture_supported',
)
external bool _native_screen_capturer_is_direct_capture_supported(int type);
bool native_screen_capturer_is_direct_capture_supported(
  native_capture_source_type_t type,
) => _native_screen_capturer_is_direct_capture_supported(type.value);
@Native<
  Void Function(
    native_capture_source_selection_options_t,
    native_screen_capturer_select_source_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_screen_capturer_select_source(
  native_capture_source_selection_options_t options,
  native_screen_capturer_select_source_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_capture_source_t,
    native_screen_capture_options_t,
    native_screen_capturer_capture_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_screen_capturer_capture(
  int source,
  native_screen_capture_options_t options,
  native_screen_capturer_capture_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_screen_capturer_is_view_capture_supported',
)
external bool _native_screen_capturer_is_view_capture_supported(int method);
bool native_screen_capturer_is_view_capture_supported(
  native_view_capture_method_t method,
) => _native_screen_capturer_is_view_capture_supported(method.value);
@Native<Bool Function(UnsignedInt, UnsignedInt)>(
  symbol: 'native_screen_capturer_is_view_capture_supported_for_backend',
)
external bool _native_screen_capturer_is_view_capture_supported_for_backend(
  int backend,
  int method,
);
bool native_screen_capturer_is_view_capture_supported_for_backend(
  native_view_backend_t backend,
  native_view_capture_method_t method,
) => _native_screen_capturer_is_view_capture_supported_for_backend(
  backend.value,
  method.value,
);
@Native<
  native_view_capture_request_id_t Function(
    native_view_t,
    native_view_capture_options_t,
    native_screen_capturer_capture_view_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_screen_capturer_capture_view(
  int view,
  native_view_capture_options_t options,
  native_screen_capturer_capture_view_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_view_capture_request_id_t)>()
external bool native_screen_capturer_cancel_view_capture(int request_id);
@Native<Bool Function(native_view_capture_request_id_t)>()
external bool native_screen_capturer_is_view_capture_pending(int request_id);
@Native<Void Function(Pointer<native_screen_recording_options_t>)>()
external void native_screen_recording_options_free(
  Pointer<native_screen_recording_options_t> value,
);
@Native<native_screen_recorder_t Function()>()
external int native_screen_recorder_create();
@Native<Bool Function()>()
external bool native_screen_recorder_is_supported();
@Native<
  Bool Function(
    native_screen_recorder_t,
    native_capture_source_t,
    Pointer<Char>,
    native_screen_recording_options_t,
  )
>()
external bool native_screen_recorder_start(
  int screen_recorder,
  int source,
  Pointer<Char> file_path,
  native_screen_recording_options_t options,
);
@Native<Bool Function(native_screen_recorder_t)>()
external bool native_screen_recorder_stop(int screen_recorder);
@Native<Bool Function(native_screen_recorder_t)>()
external bool native_screen_recorder_cancel(int screen_recorder);
@Native<UnsignedInt Function(native_screen_recorder_t)>(
  symbol: 'native_screen_recorder_get_state',
)
external int _native_screen_recorder_get_state(int screen_recorder);
native_screen_recording_state_t native_screen_recorder_get_state(
  int screen_recorder,
) => native_screen_recording_state_t.fromValue(
  _native_screen_recorder_get_state(screen_recorder),
);
@Native<Bool Function(native_screen_recorder_t)>()
external bool native_screen_recorder_is_active(int screen_recorder);
@Native<Double Function(native_screen_recorder_t)>()
external double native_screen_recorder_get_duration(int screen_recorder);
@Native<Pointer<Char> Function(native_screen_recorder_t)>()
external Pointer<Char> native_screen_recorder_get_file_path(
  int screen_recorder,
);
@Native<Void Function(native_screen_recorder_t)>()
external void native_screen_recorder_free(int screen_recorder);
@Native<
  native_listener_id_t Function(
    native_screen_recorder_t,
    native_screen_recording_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_screen_recorder_add_listener(
  int screen_recorder,
  native_screen_recording_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_screen_recorder_t,
    native_screen_recording_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_screen_recorder_add_listener_async(
  int screen_recorder,
  native_screen_recording_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_screen_recorder_t, native_listener_id_t)>()
external bool native_screen_recorder_remove_listener(
  int screen_recorder,
  int listener_id,
);
@Native<Void Function(Pointer<native_audio_capture_options_t>)>()
external void native_audio_capture_options_free(
  Pointer<native_audio_capture_options_t> value,
);
@Native<native_audio_capturer_t Function()>()
external int native_audio_capturer_create();
@Native<Bool Function()>()
external bool native_audio_capturer_is_supported();
@Native<Bool Function()>()
external bool native_audio_capturer_is_application_capture_supported();
@Native<Bool Function()>()
external bool native_audio_capturer_is_own_audio_exclusion_supported();
@Native<native_running_application_list_t Function()>()
external native_running_application_list_t
native_audio_capturer_get_running_applications();
@Native<
  Bool Function(
    native_audio_capturer_t,
    native_audio_capturer_set_pcm_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external bool native_audio_capturer_set_pcm_callback(
  int audio_capturer,
  native_audio_capturer_set_pcm_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Bool Function(native_audio_capturer_t)>()
external bool native_audio_capturer_clear_pcm_callback(int audio_capturer);
@Native<Bool Function(native_audio_capturer_t, UnsignedLong, Bool)>()
external bool native_audio_capturer_start(
  int audio_capturer,
  int process_id,
  bool exclude_own_audio,
);
@Native<
  Bool Function(native_audio_capturer_t, native_audio_capture_options_t)
>()
external bool native_audio_capturer_start_with_options(
  int audio_capturer,
  native_audio_capture_options_t options,
);
@Native<Bool Function(native_audio_capturer_t)>()
external bool native_audio_capturer_pause(int audio_capturer);
@Native<Bool Function(native_audio_capturer_t)>()
external bool native_audio_capturer_resume(int audio_capturer);
@Native<Bool Function(native_audio_capturer_t)>()
external bool native_audio_capturer_stop(int audio_capturer);
@Native<Bool Function(native_audio_capturer_t)>()
external bool native_audio_capturer_is_active(int audio_capturer);
@Native<Bool Function(native_audio_capturer_t)>()
external bool native_audio_capturer_is_paused(int audio_capturer);
@Native<Int Function(native_audio_capturer_t)>()
external int native_audio_capturer_get_sample_rate(int audio_capturer);
@Native<Int Function(native_audio_capturer_t)>()
external int native_audio_capturer_get_channel_count(int audio_capturer);
@Native<Void Function(native_audio_capturer_t)>()
external void native_audio_capturer_free(int audio_capturer);
@Native<
  native_listener_id_t Function(
    native_audio_capturer_t,
    native_audio_capture_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_capturer_add_listener(
  int audio_capturer,
  native_audio_capture_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_audio_capturer_t,
    native_audio_capture_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_capturer_add_listener_async(
  int audio_capturer,
  native_audio_capture_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_audio_capturer_t, native_listener_id_t)>()
external bool native_audio_capturer_remove_listener(
  int audio_capturer,
  int listener_id,
);
@Native<Bool Function()>()
external bool native_audio_session_is_supported();
@Native<Bool Function(UnsignedInt, Bool)>(
  symbol: 'native_audio_session_configure',
)
external bool _native_audio_session_configure(int category, bool duck_others);
bool native_audio_session_configure(
  native_audio_session_category_t category,
  bool duck_others,
) => _native_audio_session_configure(category.value, duck_others);
@Native<UnsignedInt Function()>(symbol: 'native_audio_session_get_category')
external int _native_audio_session_get_category();
native_audio_session_category_t native_audio_session_get_category() =>
    native_audio_session_category_t.fromValue(
      _native_audio_session_get_category(),
    );
@Native<Bool Function(Bool)>()
external bool native_audio_session_set_active(bool is_active);
@Native<Bool Function()>()
external bool native_audio_session_is_active();
@Native<Bool Function(Bool)>()
external bool native_audio_session_set_speakerphone_on(bool is_speakerphone_on);
@Native<Bool Function()>()
external bool native_audio_session_is_speakerphone_on();
@Native<UnsignedInt Function()>(
  symbol: 'native_audio_session_get_current_route',
)
external int _native_audio_session_get_current_route();
native_audio_route_t native_audio_session_get_current_route() =>
    native_audio_route_t.fromValue(_native_audio_session_get_current_route());
@Native<
  native_listener_id_t Function(
    native_audio_session_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_session_add_listener(
  native_audio_session_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_audio_session_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_session_add_listener_async(
  native_audio_session_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_audio_session_remove_listener(int listener_id);
@Native<native_audio_player_t Function()>()
external int native_audio_player_create();
@Native<Bool Function()>()
external bool native_audio_player_is_supported();
@Native<Bool Function(native_audio_player_t, Pointer<Char>)>()
external bool native_audio_player_set_source_file(
  int audio_player,
  Pointer<Char> file_path,
);
@Native<Bool Function(native_audio_player_t, Pointer<Char>)>()
external bool native_audio_player_set_source_url(
  int audio_player,
  Pointer<Char> url,
);
@Native<Bool Function(native_audio_player_t)>()
external bool native_audio_player_play(int audio_player);
@Native<Bool Function(native_audio_player_t)>()
external bool native_audio_player_pause(int audio_player);
@Native<Bool Function(native_audio_player_t)>()
external bool native_audio_player_stop(int audio_player);
@Native<Bool Function(native_audio_player_t, Double)>()
external bool native_audio_player_seek(
  int audio_player,
  double position_seconds,
);
@Native<Void Function(native_audio_player_t, Double)>()
external void native_audio_player_set_volume(int audio_player, double volume);
@Native<Double Function(native_audio_player_t)>()
external double native_audio_player_get_volume(int audio_player);
@Native<Bool Function(native_audio_player_t, Double)>()
external bool native_audio_player_set_playback_rate(
  int audio_player,
  double rate,
);
@Native<Double Function(native_audio_player_t)>()
external double native_audio_player_get_playback_rate(int audio_player);
@Native<Void Function(native_audio_player_t, Bool)>()
external void native_audio_player_set_looping(
  int audio_player,
  bool is_looping,
);
@Native<Bool Function(native_audio_player_t)>()
external bool native_audio_player_is_looping(int audio_player);
@Native<Double Function(native_audio_player_t)>()
external double native_audio_player_get_duration(int audio_player);
@Native<Double Function(native_audio_player_t)>()
external double native_audio_player_get_position(int audio_player);
@Native<UnsignedInt Function(native_audio_player_t)>(
  symbol: 'native_audio_player_get_state',
)
external int _native_audio_player_get_state(int audio_player);
native_audio_player_state_t native_audio_player_get_state(int audio_player) =>
    native_audio_player_state_t.fromValue(
      _native_audio_player_get_state(audio_player),
    );
@Native<Bool Function(native_audio_player_t)>()
external bool native_audio_player_is_playing(int audio_player);
@Native<Void Function(native_audio_player_t)>()
external void native_audio_player_free(int audio_player);
@Native<
  native_listener_id_t Function(
    native_audio_player_t,
    native_audio_player_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_player_add_listener(
  int audio_player,
  native_audio_player_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_audio_player_t,
    native_audio_player_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_player_add_listener_async(
  int audio_player,
  native_audio_player_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_audio_player_t, native_listener_id_t)>()
external bool native_audio_player_remove_listener(
  int audio_player,
  int listener_id,
);
@Native<Void Function(Pointer<native_audio_file_record_options_t>)>()
external void native_audio_file_record_options_free(
  Pointer<native_audio_file_record_options_t> value,
);
@Native<Void Function(Pointer<native_audio_stream_record_options_t>)>()
external void native_audio_stream_record_options_free(
  Pointer<native_audio_stream_record_options_t> value,
);
@Native<native_audio_recorder_t Function()>()
external int native_audio_recorder_create();
@Native<Bool Function()>()
external bool native_audio_recorder_is_supported();
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_audio_recorder_is_format_supported',
)
external bool _native_audio_recorder_is_format_supported(int format);
bool native_audio_recorder_is_format_supported(
  native_audio_record_format_t format,
) => _native_audio_recorder_is_format_supported(format.value);
@Native<
  Bool Function(native_audio_recorder_t, native_audio_file_record_options_t)
>()
external bool native_audio_recorder_start_to_file(
  int audio_recorder,
  native_audio_file_record_options_t options,
);
@Native<
  Bool Function(native_audio_recorder_t, native_audio_stream_record_options_t)
>()
external bool native_audio_recorder_start_stream(
  int audio_recorder,
  native_audio_stream_record_options_t options,
);
@Native<Bool Function(native_audio_recorder_t)>()
external bool native_audio_recorder_pause(int audio_recorder);
@Native<Bool Function(native_audio_recorder_t)>()
external bool native_audio_recorder_resume(int audio_recorder);
@Native<Bool Function(native_audio_recorder_t)>()
external bool native_audio_recorder_stop(int audio_recorder);
@Native<Bool Function(native_audio_recorder_t)>()
external bool native_audio_recorder_cancel(int audio_recorder);
@Native<UnsignedInt Function(native_audio_recorder_t)>(
  symbol: 'native_audio_recorder_get_state',
)
external int _native_audio_recorder_get_state(int audio_recorder);
native_audio_recorder_state_t native_audio_recorder_get_state(
  int audio_recorder,
) => native_audio_recorder_state_t.fromValue(
  _native_audio_recorder_get_state(audio_recorder),
);
@Native<Bool Function(native_audio_recorder_t)>()
external bool native_audio_recorder_is_active(int audio_recorder);
@Native<Double Function(native_audio_recorder_t)>()
external double native_audio_recorder_get_duration(int audio_recorder);
@Native<Void Function(native_audio_recorder_t)>()
external void native_audio_recorder_free(int audio_recorder);
@Native<
  native_listener_id_t Function(
    native_audio_recorder_t,
    native_audio_recorder_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_recorder_add_listener(
  int audio_recorder,
  native_audio_recorder_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_audio_recorder_t,
    native_audio_recorder_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_audio_recorder_add_listener_async(
  int audio_recorder,
  native_audio_recorder_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_audio_recorder_t, native_listener_id_t)>()
external bool native_audio_recorder_remove_listener(
  int audio_recorder,
  int listener_id,
);
@Native<Void Function(Pointer<native_speech_synthesis_options_t>)>()
external void native_speech_synthesis_options_free(
  Pointer<native_speech_synthesis_options_t> value,
);
@Native<Pointer<Char> Function(native_speech_voice_t)>()
external Pointer<Char> native_speech_voice_get_id(int speech_voice);
@Native<Pointer<Char> Function(native_speech_voice_t)>()
external Pointer<Char> native_speech_voice_get_name(int speech_voice);
@Native<Pointer<Char> Function(native_speech_voice_t)>()
external Pointer<Char> native_speech_voice_get_language(int speech_voice);
@Native<Void Function(native_speech_voice_t)>()
external void native_speech_voice_free(int speech_voice);
@Native<Void Function(Pointer<native_speech_voice_list_t>)>()
external void native_speech_voice_list_free(
  Pointer<native_speech_voice_list_t> list,
);
@Native<Void Function(Pointer<native_speech_voice_list_t>)>()
external void native_speech_voice_list_release(
  Pointer<native_speech_voice_list_t> list,
);
@Native<native_speech_synthesizer_t Function()>()
external int native_speech_synthesizer_create();
@Native<Bool Function()>()
external bool native_speech_synthesizer_is_supported();
@Native<
  Bool Function(
    native_speech_synthesizer_t,
    Pointer<Char>,
    native_speech_synthesis_options_t,
  )
>()
external bool native_speech_synthesizer_speak(
  int speech_synthesizer,
  Pointer<Char> text,
  native_speech_synthesis_options_t options,
);
@Native<Bool Function(native_speech_synthesizer_t)>()
external bool native_speech_synthesizer_stop(int speech_synthesizer);
@Native<Bool Function(native_speech_synthesizer_t)>()
external bool native_speech_synthesizer_pause(int speech_synthesizer);
@Native<Bool Function(native_speech_synthesizer_t)>()
external bool native_speech_synthesizer_resume(int speech_synthesizer);
@Native<Bool Function(native_speech_synthesizer_t)>()
external bool native_speech_synthesizer_is_speaking(int speech_synthesizer);
@Native<Bool Function(native_speech_synthesizer_t)>()
external bool native_speech_synthesizer_is_paused(int speech_synthesizer);
@Native<UnsignedInt Function(native_speech_synthesizer_t)>(
  symbol: 'native_speech_synthesizer_get_state',
)
external int _native_speech_synthesizer_get_state(int speech_synthesizer);
native_speech_synthesizer_state_t native_speech_synthesizer_get_state(
  int speech_synthesizer,
) => native_speech_synthesizer_state_t.fromValue(
  _native_speech_synthesizer_get_state(speech_synthesizer),
);
@Native<native_speech_voice_list_t Function(native_speech_synthesizer_t)>()
external native_speech_voice_list_t
native_speech_synthesizer_get_available_voices(int speech_synthesizer);
@Native<Void Function(native_speech_synthesizer_t)>()
external void native_speech_synthesizer_free(int speech_synthesizer);
@Native<
  native_listener_id_t Function(
    native_speech_synthesizer_t,
    native_speech_synthesizer_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_speech_synthesizer_add_listener(
  int speech_synthesizer,
  native_speech_synthesizer_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_speech_synthesizer_t,
    native_speech_synthesizer_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_speech_synthesizer_add_listener_async(
  int speech_synthesizer,
  native_speech_synthesizer_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_speech_synthesizer_t, native_listener_id_t)>()
external bool native_speech_synthesizer_remove_listener(
  int speech_synthesizer,
  int listener_id,
);
@Native<Void Function(Pointer<native_speech_authorization_result_t>)>()
external void native_speech_authorization_result_free(
  Pointer<native_speech_authorization_result_t> value,
);
@Native<Void Function(Pointer<native_speech_recognition_options_t>)>()
external void native_speech_recognition_options_free(
  Pointer<native_speech_recognition_options_t> value,
);
@Native<native_speech_recognizer_t Function()>()
external int native_speech_recognizer_create();
@Native<Bool Function()>()
external bool native_speech_recognizer_is_supported();
@Native<UnsignedInt Function(native_speech_recognizer_t)>(
  symbol: 'native_speech_recognizer_get_authorization_status',
)
external int _native_speech_recognizer_get_authorization_status(
  int speech_recognizer,
);
native_speech_authorization_status_t
native_speech_recognizer_get_authorization_status(int speech_recognizer) =>
    native_speech_authorization_status_t.fromValue(
      _native_speech_recognizer_get_authorization_status(speech_recognizer),
    );
@Native<
  Void Function(
    native_speech_recognizer_t,
    native_speech_recognizer_request_authorization_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_speech_recognizer_request_authorization(
  int speech_recognizer,
  native_speech_recognizer_request_authorization_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Bool Function(native_speech_recognizer_t, native_speech_recognition_options_t)
>()
external bool native_speech_recognizer_start(
  int speech_recognizer,
  native_speech_recognition_options_t options,
);
@Native<Void Function(native_speech_recognizer_t)>()
external void native_speech_recognizer_stop(int speech_recognizer);
@Native<Void Function(native_speech_recognizer_t)>()
external void native_speech_recognizer_cancel(int speech_recognizer);
@Native<Bool Function(native_speech_recognizer_t)>()
external bool native_speech_recognizer_is_listening(int speech_recognizer);
@Native<Pointer<Char> Function(native_speech_recognizer_t)>()
external Pointer<Char> native_speech_recognizer_get_transcript(
  int speech_recognizer,
);
@Native<Double Function(native_speech_recognizer_t)>()
external double native_speech_recognizer_get_audio_level(int speech_recognizer);
@Native<Void Function(native_speech_recognizer_t)>()
external void native_speech_recognizer_free(int speech_recognizer);
@Native<
  native_listener_id_t Function(
    native_speech_recognizer_t,
    native_speech_recognizer_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_speech_recognizer_add_listener(
  int speech_recognizer,
  native_speech_recognizer_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_speech_recognizer_t,
    native_speech_recognizer_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_speech_recognizer_add_listener_async(
  int speech_recognizer,
  native_speech_recognizer_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_speech_recognizer_t, native_listener_id_t)>()
external bool native_speech_recognizer_remove_listener(
  int speech_recognizer,
  int listener_id,
);
@Native<Bool Function()>()
external bool native_haptics_is_supported();
@Native<Bool Function()>()
external bool native_haptics_is_custom_vibration_supported();
@Native<Void Function()>()
external void native_haptics_prepare();
@Native<Bool Function(UnsignedInt)>(symbol: 'native_haptics_impact')
external bool _native_haptics_impact(int style);
bool native_haptics_impact(native_haptic_impact_style_t style) =>
    _native_haptics_impact(style.value);
@Native<Bool Function(UnsignedInt)>(symbol: 'native_haptics_notify')
external bool _native_haptics_notify(int type);
bool native_haptics_notify(native_haptic_notification_type_t type) =>
    _native_haptics_notify(type.value);
@Native<Bool Function()>()
external bool native_haptics_selection_changed();
@Native<Bool Function(LongLong, Double)>()
external bool native_haptics_vibrate(int duration_ms, double intensity);
@Native<Void Function()>()
external void native_haptics_cancel();
@Native<Void Function(Pointer<native_share_content_t>)>()
external void native_share_content_free(Pointer<native_share_content_t> value);
@Native<Void Function(Pointer<native_share_result_t>)>()
external void native_share_result_free(Pointer<native_share_result_t> value);
@Native<Bool Function()>()
external bool native_share_manager_is_supported();
@Native<
  Void Function(
    native_share_content_t,
    native_share_manager_share_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_share_manager_share(
  native_share_content_t content,
  native_share_manager_share_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_share_content_t,
    native_rectangle_t,
    native_share_manager_share_anchored_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_share_manager_share_anchored(
  native_share_content_t content,
  native_rectangle_t anchor_rect,
  native_share_manager_share_anchored_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(Pointer<native_now_playing_metadata_t>)>()
external void native_now_playing_metadata_free(
  Pointer<native_now_playing_metadata_t> value,
);
@Native<Bool Function()>()
external bool native_media_session_is_supported();
@Native<Void Function(native_now_playing_metadata_t)>()
external void native_media_session_set_metadata(
  native_now_playing_metadata_t metadata,
);
@Native<Void Function(UnsignedInt)>(
  symbol: 'native_media_session_set_playback_state',
)
external void _native_media_session_set_playback_state(int state);
void native_media_session_set_playback_state(
  native_media_playback_state_t state,
) => _native_media_session_set_playback_state(state.value);
@Native<UnsignedInt Function()>(
  symbol: 'native_media_session_get_playback_state',
)
external int _native_media_session_get_playback_state();
native_media_playback_state_t native_media_session_get_playback_state() =>
    native_media_playback_state_t.fromValue(
      _native_media_session_get_playback_state(),
    );
@Native<Void Function(UnsignedInt, Bool)>(
  symbol: 'native_media_session_set_command_enabled',
)
external void _native_media_session_set_command_enabled(
  int command,
  bool is_enabled,
);
void native_media_session_set_command_enabled(
  native_media_remote_command_t command,
  bool is_enabled,
) => _native_media_session_set_command_enabled(command.value, is_enabled);
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_media_session_is_command_enabled',
)
external bool _native_media_session_is_command_enabled(int command);
bool native_media_session_is_command_enabled(
  native_media_remote_command_t command,
) => _native_media_session_is_command_enabled(command.value);
@Native<Bool Function(Bool)>()
external bool native_media_session_set_active(bool is_active);
@Native<Bool Function()>()
external bool native_media_session_is_active();
@Native<Void Function()>()
external void native_media_session_clear();
@Native<
  native_listener_id_t Function(
    native_media_session_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_media_session_add_listener(
  native_media_session_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_media_session_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_media_session_add_listener_async(
  native_media_session_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_media_session_remove_listener(int listener_id);
@Native<Pointer<Char> Function(native_ble_peripheral_t)>()
external Pointer<Char> native_ble_peripheral_get_identifier(int ble_peripheral);
@Native<Pointer<Char> Function(native_ble_peripheral_t)>()
external Pointer<Char> native_ble_peripheral_get_name(int ble_peripheral);
@Native<Int Function(native_ble_peripheral_t)>()
external int native_ble_peripheral_get_rssi(int ble_peripheral);
@Native<UnsignedInt Function(native_ble_peripheral_t)>(
  symbol: 'native_ble_peripheral_get_connection_state',
)
external int _native_ble_peripheral_get_connection_state(int ble_peripheral);
native_ble_connection_state_t native_ble_peripheral_get_connection_state(
  int ble_peripheral,
) => native_ble_connection_state_t.fromValue(
  _native_ble_peripheral_get_connection_state(ble_peripheral),
);
@Native<Int Function(native_ble_peripheral_t)>()
external int native_ble_peripheral_get_mtu(int ble_peripheral);
@Native<
  Void Function(
    native_ble_peripheral_t,
    native_ble_peripheral_connect_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_ble_peripheral_connect(
  int ble_peripheral,
  native_ble_peripheral_connect_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(native_ble_peripheral_t)>()
external void native_ble_peripheral_disconnect(int ble_peripheral);
@Native<
  Void Function(
    native_ble_peripheral_t,
    native_ble_peripheral_discover_services_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_ble_peripheral_discover_services(
  int ble_peripheral,
  native_ble_peripheral_discover_services_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_ble_peripheral_t,
    Pointer<Char>,
    native_ble_peripheral_discover_characteristics_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_ble_peripheral_discover_characteristics(
  int ble_peripheral,
  Pointer<Char> service_uuid,
  native_ble_peripheral_discover_characteristics_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_ble_peripheral_t,
    Pointer<Char>,
    Pointer<Char>,
    native_ble_peripheral_read_characteristic_base64_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_ble_peripheral_read_characteristic_base64(
  int ble_peripheral,
  Pointer<Char> service_uuid,
  Pointer<Char> characteristic_uuid,
  native_ble_peripheral_read_characteristic_base64_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_ble_peripheral_t,
    Pointer<Char>,
    Pointer<Char>,
    Pointer<Char>,
    Bool,
    native_ble_peripheral_write_characteristic_base64_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_ble_peripheral_write_characteristic_base64(
  int ble_peripheral,
  Pointer<Char> service_uuid,
  Pointer<Char> characteristic_uuid,
  Pointer<Char> value_base64,
  bool with_response,
  native_ble_peripheral_write_characteristic_base64_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<
  Void Function(
    native_ble_peripheral_t,
    Pointer<Char>,
    Pointer<Char>,
    Bool,
    native_ble_peripheral_set_characteristic_notification_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_ble_peripheral_set_characteristic_notification(
  int ble_peripheral,
  Pointer<Char> service_uuid,
  Pointer<Char> characteristic_uuid,
  bool enabled,
  native_ble_peripheral_set_characteristic_notification_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(native_ble_peripheral_t)>()
external void native_ble_peripheral_free(int ble_peripheral);
@Native<Void Function(Pointer<native_ble_peripheral_list_t>)>()
external void native_ble_peripheral_list_free(
  Pointer<native_ble_peripheral_list_t> list,
);
@Native<Void Function(Pointer<native_ble_peripheral_list_t>)>()
external void native_ble_peripheral_list_release(
  Pointer<native_ble_peripheral_list_t> list,
);
@Native<
  native_listener_id_t Function(
    native_ble_peripheral_t,
    native_ble_peripheral_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_ble_peripheral_add_listener(
  int ble_peripheral,
  native_ble_peripheral_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_ble_peripheral_t,
    native_ble_peripheral_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_ble_peripheral_add_listener_async(
  int ble_peripheral,
  native_ble_peripheral_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_ble_peripheral_t, native_listener_id_t)>()
external bool native_ble_peripheral_remove_listener(
  int ble_peripheral,
  int listener_id,
);
@Native<Bool Function()>()
external bool native_ble_central_manager_is_supported();
@Native<UnsignedInt Function()>(symbol: 'native_ble_central_manager_get_state')
external int _native_ble_central_manager_get_state();
native_ble_adapter_state_t native_ble_central_manager_get_state() =>
    native_ble_adapter_state_t.fromValue(
      _native_ble_central_manager_get_state(),
    );
@Native<Bool Function(native_string_list_t)>()
external bool native_ble_central_manager_start_scan(
  native_string_list_t service_uuids,
);
@Native<Void Function()>()
external void native_ble_central_manager_stop_scan();
@Native<Bool Function()>()
external bool native_ble_central_manager_is_scanning();
@Native<native_ble_peripheral_t Function(Pointer<Char>)>()
external int native_ble_central_manager_get_peripheral(
  Pointer<Char> identifier,
);
@Native<native_ble_peripheral_list_t Function()>()
external native_ble_peripheral_list_t
native_ble_central_manager_get_connected_peripherals();
@Native<
  native_listener_id_t Function(
    native_ble_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_ble_central_manager_add_listener(
  native_ble_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_ble_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_ble_central_manager_add_listener_async(
  native_ble_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_ble_central_manager_remove_listener(int listener_id);
@Native<Void Function(Pointer<native_nfc_ndef_record_t>)>()
external void native_nfc_ndef_record_free(
  Pointer<native_nfc_ndef_record_t> value,
);
@Native<Pointer<Char> Function(native_nfc_tag_t)>()
external Pointer<Char> native_nfc_tag_get_identifier_hex(int nfc_tag);
@Native<Bool Function(native_nfc_tag_t)>()
external bool native_nfc_tag_is_writable(int nfc_tag);
@Native<Int Function(native_nfc_tag_t)>()
external int native_nfc_tag_get_max_capacity_bytes(int nfc_tag);
@Native<UnsignedLong Function(native_nfc_tag_t)>()
external int native_nfc_tag_get_record_count(int nfc_tag);
@Native<native_nfc_ndef_record_t Function(native_nfc_tag_t, UnsignedLong)>()
external native_nfc_ndef_record_t native_nfc_tag_get_record_at(
  int nfc_tag,
  int index,
);
@Native<
  Void Function(
    native_nfc_tag_t,
    Pointer<native_nfc_ndef_record_t>,
    Size,
    native_nfc_tag_write_ndef_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_nfc_tag_write_ndef(
  int nfc_tag,
  Pointer<native_nfc_ndef_record_t> records,
  int records_count,
  native_nfc_tag_write_ndef_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(native_nfc_tag_t)>()
external void native_nfc_tag_free(int nfc_tag);
@Native<Bool Function()>()
external bool native_nfc_manager_is_supported();
@Native<Bool Function()>()
external bool native_nfc_manager_is_ndef_write_supported();
@Native<Bool Function()>()
external bool native_nfc_manager_is_enabled();
@Native<Bool Function(Pointer<Char>, Bool)>()
external bool native_nfc_manager_start_tag_session(
  Pointer<Char> alert_message,
  bool invalidate_after_first_read,
);
@Native<Void Function(Pointer<Char>)>()
external void native_nfc_manager_set_session_alert_message(
  Pointer<Char> alert_message,
);
@Native<Void Function()>()
external void native_nfc_manager_stop_tag_session();
@Native<Bool Function()>()
external bool native_nfc_manager_is_session_active();
@Native<
  native_listener_id_t Function(
    native_nfc_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_nfc_manager_add_listener(
  native_nfc_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_nfc_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_nfc_manager_add_listener_async(
  native_nfc_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_nfc_manager_remove_listener(int listener_id);
@Native<Bool Function()>()
external bool native_background_task_manager_is_supported();
@Native<
  native_background_task_id_t Function(
    Pointer<Char>,
    native_background_task_manager_begin_task_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_background_task_manager_begin_task(
  Pointer<Char> reason,
  native_background_task_manager_begin_task_callback_t on_expiration,
  Pointer<Void> on_expiration_user_data,
  native_release_user_data_t on_expiration_release_user_data,
);
@Native<Bool Function(native_background_task_id_t)>()
external bool native_background_task_manager_end_task(int task_id);
@Native<LongLong Function(native_background_task_id_t)>()
external int native_background_task_manager_get_remaining_time_ms(int task_id);
@Native<native_window_shape_t Function()>()
external int native_window_shape_create();
@Native<Bool Function(native_window_shape_t, native_point_t)>()
external bool native_window_shape_add_point(
  int window_shape,
  native_point_t point,
);
@Native<Void Function(native_window_shape_t)>()
external void native_window_shape_clear(int window_shape);
@Native<UnsignedLong Function(native_window_shape_t)>()
external int native_window_shape_get_point_count(int window_shape);
@Native<native_point_t Function(native_window_shape_t, UnsignedLong)>()
external native_point_t native_window_shape_get_point_at(
  int window_shape,
  int index,
);
@Native<Void Function(native_window_shape_t)>()
external void native_window_shape_free(int window_shape);
@Native<native_window_shadow_t Function()>()
external int native_window_shadow_create();
@Native<Void Function(native_window_shadow_t, native_color_t)>()
external void native_window_shadow_set_color(
  int window_shadow,
  native_color_t color,
);
@Native<native_color_t Function(native_window_shadow_t)>()
external native_color_t native_window_shadow_get_color(int window_shadow);
@Native<Bool Function(native_window_shadow_t, Double)>()
external bool native_window_shadow_set_blur_radius(
  int window_shadow,
  double radius,
);
@Native<Double Function(native_window_shadow_t)>()
external double native_window_shadow_get_blur_radius(int window_shadow);
@Native<Bool Function(native_window_shadow_t, native_point_t)>()
external bool native_window_shadow_set_offset(
  int window_shadow,
  native_point_t offset,
);
@Native<native_point_t Function(native_window_shadow_t)>()
external native_point_t native_window_shadow_get_offset(int window_shadow);
@Native<Void Function(native_window_shadow_t)>()
external void native_window_shadow_free(int window_shadow);
@Native<Void Function(Pointer<native_text_range_t>)>()
external void native_text_range_free(Pointer<native_text_range_t> value);
@Native<Void Function(Pointer<native_text_measure_options_t>)>()
external void native_text_measure_options_free(
  Pointer<native_text_measure_options_t> value,
);
@Native<Void Function(Pointer<native_font_metrics_options_t>)>()
external void native_font_metrics_options_free(
  Pointer<native_font_metrics_options_t> value,
);
@Native<Void Function(Pointer<native_font_metrics_t>)>()
external void native_font_metrics_free(Pointer<native_font_metrics_t> value);
@Native<Void Function(Pointer<native_view_frame_update_t>)>()
external void native_view_frame_update_free(
  Pointer<native_view_frame_update_t> value,
);
@Native<Void Function(Pointer<native_text_run_t>)>()
external void native_text_run_free(Pointer<native_text_run_t> value);
@Native<Void Function(Pointer<native_text_layout_options_t>)>()
external void native_text_layout_options_free(
  Pointer<native_text_layout_options_t> value,
);
@Native<Void Function(Pointer<native_text_layout_metrics_t>)>()
external void native_text_layout_metrics_free(
  Pointer<native_text_layout_metrics_t> value,
);
@Native<Void Function(Pointer<native_text_metrics_t>)>()
external void native_text_metrics_free(Pointer<native_text_metrics_t> value);
@Native<Void Function(Pointer<native_view_text_diagnostics_t>)>()
external void native_view_text_diagnostics_free(
  Pointer<native_view_text_diagnostics_t> value,
);
@Native<Void Function(Pointer<native_view_diagnostics_t>)>()
external void native_view_diagnostics_free(
  Pointer<native_view_diagnostics_t> value,
);
@Native<Void Function(Pointer<native_control_measure_options_t>)>()
external void native_control_measure_options_free(
  Pointer<native_control_measure_options_t> value,
);
@Native<Void Function(Pointer<native_control_measure_result_t>)>()
external void native_control_measure_result_free(
  Pointer<native_control_measure_result_t> value,
);
@Native<Void Function(Pointer<native_view_interaction_state_t>)>()
external void native_view_interaction_state_free(
  Pointer<native_view_interaction_state_t> value,
);
@Native<native_view_t Function()>()
external int native_view_create();
@Native<native_view_t Function(Pointer<Void>)>()
external int native_view_create_with_native_view(Pointer<Void> native_view);
@Native<Bool Function()>()
external bool native_view_is_supported();
@Native<Bool Function(UnsignedInt)>(symbol: 'native_view_is_backend_supported')
external bool _native_view_is_backend_supported(int backend);
bool native_view_is_backend_supported(native_view_backend_t backend) =>
    _native_view_is_backend_supported(backend.value);
@Native<Bool Function(UnsignedInt)>(symbol: 'native_view_set_default_backend')
external bool _native_view_set_default_backend(int backend);
bool native_view_set_default_backend(native_view_backend_t backend) =>
    _native_view_set_default_backend(backend.value);
@Native<UnsignedInt Function()>(symbol: 'native_view_get_default_backend')
external int _native_view_get_default_backend();
native_view_backend_t native_view_get_default_backend() =>
    native_view_backend_t.fromValue(_native_view_get_default_backend());
@Native<UnsignedInt Function(UnsignedInt, UnsignedInt)>(
  symbol: 'native_view_get_backend_feature_support',
)
external int _native_view_get_backend_feature_support(int backend, int feature);
native_view_feature_support_t native_view_get_backend_feature_support(
  native_view_backend_t backend,
  native_view_feature_t feature,
) => native_view_feature_support_t.fromValue(
  _native_view_get_backend_feature_support(backend.value, feature.value),
);
@Native<Void Function()>()
external void native_view_begin_updates();
@Native<Void Function(Bool)>()
external void native_view_end_updates(bool redraw);
@Native<Bool Function()>()
external bool native_view_is_updating();
@Native<Void Function(Pointer<native_view_frame_update_t>, Size)>()
external void native_view_set_frames(
  Pointer<native_view_frame_update_t> updates,
  int updates_count,
);
@Native<native_size_t Function(Pointer<Char>, native_text_measure_options_t)>()
external native_size_t native_view_measure_text(
  Pointer<Char> text,
  native_text_measure_options_t options,
);
@Native<
  native_text_metrics_t Function(Pointer<Char>, native_text_measure_options_t)
>()
external native_text_metrics_t native_view_measure_text_metrics(
  Pointer<Char> text,
  native_text_measure_options_t options,
);
@Native<native_font_metrics_t Function(native_font_metrics_options_t)>()
external native_font_metrics_t native_view_measure_font_metrics(
  native_font_metrics_options_t options,
);
@Native<
  native_text_layout_metrics_t Function(
    Pointer<Char>,
    native_text_layout_options_t,
  )
>()
external native_text_layout_metrics_t native_view_measure_text_layout(
  Pointer<Char> text,
  native_text_layout_options_t options,
);
@Native<
  native_text_layout_metrics_t Function(
    Pointer<native_text_run_t>,
    Size,
    native_text_layout_options_t,
  )
>()
external native_text_layout_metrics_t native_view_measure_text_runs_layout(
  Pointer<native_text_run_t> runs,
  int runs_count,
  native_text_layout_options_t options,
);
@Native<
  native_control_measure_result_t Function(
    native_control_measure_options_t,
    native_string_list_t,
    native_window_t,
  )
>()
external native_control_measure_result_t native_view_measure_control(
  native_control_measure_options_t options,
  native_string_list_t items,
  int window,
);
@Native<Void Function()>()
external void native_view_release_control_measure_resources();
@Native<Bool Function(native_view_t)>()
external bool native_view_request_update(int view);
@Native<Void Function(native_view_t)>()
external void native_view_cancel_update(int view);
@Native<Bool Function(native_view_t)>()
external bool native_view_is_update_pending(int view);
@Native<UnsignedInt Function(native_view_t)>(
  symbol: 'native_view_get_guaranteed_frame_stage',
)
external int _native_view_get_guaranteed_frame_stage(int view);
native_view_frame_stage_t native_view_get_guaranteed_frame_stage(int view) =>
    native_view_frame_stage_t.fromValue(
      _native_view_get_guaranteed_frame_stage(view),
    );
@Native<UnsignedLongLong Function(native_view_t, UnsignedInt)>(
  symbol: 'native_view_request_frame_notification',
)
external int _native_view_request_frame_notification(
  int view,
  int required_stage,
);
int native_view_request_frame_notification(
  int view,
  native_view_frame_stage_t required_stage,
) => _native_view_request_frame_notification(view, required_stage.value);
@Native<Bool Function(native_view_t, UnsignedLongLong)>()
external bool native_view_cancel_frame_notification(int view, int update_id);
@Native<Void Function(native_view_t)>()
external void native_view_cancel_all_frame_notifications(int view);
@Native<Bool Function(native_view_t)>()
external bool native_view_has_pending_frame_notifications(int view);
@Native<native_view_id_t Function(native_view_t)>()
external int native_view_get_id(int view);
@Native<UnsignedInt Function(native_view_t)>(symbol: 'native_view_get_backend')
external int _native_view_get_backend(int view);
native_view_backend_t native_view_get_backend(int view) =>
    native_view_backend_t.fromValue(_native_view_get_backend(view));
@Native<UnsignedInt Function(native_view_t, UnsignedInt)>(
  symbol: 'native_view_get_feature_support',
)
external int _native_view_get_feature_support(int view, int feature);
native_view_feature_support_t native_view_get_feature_support(
  int view,
  native_view_feature_t feature,
) => native_view_feature_support_t.fromValue(
  _native_view_get_feature_support(view, feature.value),
);
@Native<Void Function(native_view_t, native_view_t)>()
external void native_view_add_subview(int view, int subview);
@Native<Void Function(native_view_t, UnsignedLong, native_view_t)>()
external void native_view_insert_subview(int view, int index, int subview);
@Native<Bool Function(native_view_t, native_view_t)>()
external bool native_view_remove_subview(int view, int subview);
@Native<Bool Function(native_view_t, UnsignedLong)>()
external bool native_view_remove_subview_at(int view, int index);
@Native<Void Function(native_view_t)>()
external void native_view_clear_subviews(int view);
@Native<UnsignedLong Function(native_view_t)>()
external int native_view_get_subview_count(int view);
@Native<native_view_t Function(native_view_t, UnsignedLong)>()
external int native_view_get_subview_at(int view, int index);
@Native<native_view_list_t Function(native_view_t)>()
external native_view_list_t native_view_get_subviews(int view);
@Native<native_view_t Function(native_view_t)>()
external int native_view_get_parent(int view);
@Native<native_window_t Function(native_view_t)>()
external int native_view_get_window(int view);
@Native<Void Function(native_view_t, native_rectangle_t)>()
external void native_view_set_frame(int view, native_rectangle_t frame);
@Native<native_rectangle_t Function(native_view_t)>()
external native_rectangle_t native_view_get_frame(int view);
@Native<native_rectangle_t Function(native_view_t)>()
external native_rectangle_t native_view_get_bounds_in_root(int view);
@Native<native_view_diagnostics_t Function(native_view_t)>()
external native_view_diagnostics_t native_view_get_diagnostics(int view);
@Native<Void Function(native_view_t, native_size_t)>()
external void native_view_set_preferred_size(int view, native_size_t size);
@Native<native_size_t Function(native_view_t)>()
external native_size_t native_view_get_preferred_size(int view);
@Native<native_size_t Function(native_view_t)>()
external native_size_t native_view_get_intrinsic_size(int view);
@Native<Void Function(native_view_t, Double)>()
external void native_view_set_flex(int view, double flex);
@Native<Double Function(native_view_t)>()
external double native_view_get_flex(int view);
@Native<Void Function(native_view_t, UnsignedInt)>(
  symbol: 'native_view_set_alignment',
)
external void _native_view_set_alignment(int view, int alignment);
void native_view_set_alignment(int view, native_view_alignment_t alignment) =>
    _native_view_set_alignment(view, alignment.value);
@Native<UnsignedInt Function(native_view_t)>(
  symbol: 'native_view_get_alignment',
)
external int _native_view_get_alignment(int view);
native_view_alignment_t native_view_get_alignment(int view) =>
    native_view_alignment_t.fromValue(_native_view_get_alignment(view));
@Native<Void Function(native_view_t, UnsignedInt)>(
  symbol: 'native_view_set_layout',
)
external void _native_view_set_layout(int view, int layout);
void native_view_set_layout(int view, native_view_layout_t layout) =>
    _native_view_set_layout(view, layout.value);
@Native<UnsignedInt Function(native_view_t)>(symbol: 'native_view_get_layout')
external int _native_view_get_layout(int view);
native_view_layout_t native_view_get_layout(int view) =>
    native_view_layout_t.fromValue(_native_view_get_layout(view));
@Native<Void Function(native_view_t, Double)>()
external void native_view_set_spacing(int view, double spacing);
@Native<Double Function(native_view_t)>()
external double native_view_get_spacing(int view);
@Native<Void Function(native_view_t, native_edge_insets_t)>()
external void native_view_set_padding(int view, native_edge_insets_t padding);
@Native<native_edge_insets_t Function(native_view_t)>()
external native_edge_insets_t native_view_get_padding(int view);
@Native<Void Function(native_view_t, Bool)>()
external void native_view_set_visible(int view, bool is_visible);
@Native<Bool Function(native_view_t)>()
external bool native_view_is_visible(int view);
@Native<Void Function(native_view_t, Bool)>()
external void native_view_set_enabled(int view, bool is_enabled);
@Native<Bool Function(native_view_t)>()
external bool native_view_is_enabled(int view);
@Native<Void Function(native_view_t, native_color_t)>()
external void native_view_set_background_color(int view, native_color_t color);
@Native<native_color_t Function(native_view_t)>()
external native_color_t native_view_get_background_color(int view);
@Native<Void Function(native_view_t, native_color_t, Double)>()
external void native_view_set_border(
  int view,
  native_color_t color,
  double width,
);
@Native<native_color_t Function(native_view_t)>()
external native_color_t native_view_get_border_color(int view);
@Native<Double Function(native_view_t)>()
external double native_view_get_border_width(int view);
@Native<Void Function(native_view_t, Double)>()
external void native_view_set_corner_radius(int view, double radius);
@Native<Double Function(native_view_t)>()
external double native_view_get_corner_radius(int view);
@Native<Void Function(native_view_t, Double)>()
external void native_view_set_opacity(int view, double opacity);
@Native<Double Function(native_view_t)>()
external double native_view_get_opacity(int view);
@Native<Void Function(native_view_t, Bool)>()
external void native_view_set_clip_to_bounds(int view, bool is_clip_to_bounds);
@Native<Bool Function(native_view_t)>()
external bool native_view_is_clip_to_bounds(int view);
@Native<Void Function(native_view_t, Bool)>()
external void native_view_set_hit_test_visible(
  int view,
  bool is_hit_test_visible,
);
@Native<Bool Function(native_view_t)>()
external bool native_view_is_hit_test_visible(int view);
@Native<Void Function(native_view_t, Bool)>()
external void native_view_set_inactive_hover_enabled(
  int view,
  bool is_inactive_hover_enabled,
);
@Native<Bool Function(native_view_t)>()
external bool native_view_is_inactive_hover_enabled(int view);
@Native<Void Function(native_view_t, native_color_t, Double, Double, Double)>()
external void native_view_set_shadow(
  int view,
  native_color_t color,
  double radius,
  double offset_x,
  double offset_y,
);
@Native<Void Function(native_view_t)>()
external void native_view_clear_shadow(int view);
@Native<Bool Function(native_view_t)>()
external bool native_view_has_shadow(int view);
@Native<Void Function(native_view_t, Double, Double, Double)>()
external void native_view_set_transform(
  int view,
  double scale_x,
  double scale_y,
  double rotation_degrees,
);
@Native<Void Function(native_view_t)>()
external void native_view_reset_transform(int view);
@Native<Void Function(native_view_t, Pointer<Char>)>()
external void native_view_set_tooltip(int view, Pointer<Char> tooltip);
@Native<Pointer<Char> Function(native_view_t)>()
external Pointer<Char> native_view_get_tooltip(int view);
@Native<Void Function(native_view_t, UnsignedInt)>(
  symbol: 'native_view_set_cursor',
)
external void _native_view_set_cursor(int view, int cursor);
void native_view_set_cursor(int view, native_view_cursor_t cursor) =>
    _native_view_set_cursor(view, cursor.value);
@Native<UnsignedInt Function(native_view_t)>(symbol: 'native_view_get_cursor')
external int _native_view_get_cursor(int view);
native_view_cursor_t native_view_get_cursor(int view) =>
    native_view_cursor_t.fromValue(_native_view_get_cursor(view));
@Native<Void Function(native_view_t, Pointer<Char>)>()
external void native_view_set_accessibility_label(
  int view,
  Pointer<Char> label,
);
@Native<Pointer<Char> Function(native_view_t)>()
external Pointer<Char> native_view_get_accessibility_label(int view);
@Native<Void Function(native_view_t)>()
external void native_view_focus(int view);
@Native<Void Function(native_view_t)>()
external void native_view_blur(int view);
@Native<Bool Function(native_view_t)>()
external bool native_view_is_focused(int view);
@Native<native_view_interaction_state_t Function(native_view_t)>()
external native_view_interaction_state_t native_view_get_interaction_state(
  int view,
);
@Native<Pointer<Void> Function(native_view_t)>()
external Pointer<Void> native_view_get_native_object(int view);
@Native<Void Function(native_view_t)>()
external void native_view_free(int view);
@Native<Void Function(Pointer<native_view_list_t>)>()
external void native_view_list_free(Pointer<native_view_list_t> list);
@Native<Void Function(Pointer<native_view_list_t>)>()
external void native_view_list_release(Pointer<native_view_list_t> list);
@Native<
  native_listener_id_t Function(
    native_view_t,
    native_view_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_view_add_listener(
  int view,
  native_view_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_view_t,
    native_view_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_view_add_listener_async(
  int view,
  native_view_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_view_t, native_listener_id_t)>()
external bool native_view_remove_listener(int view, int listener_id);
@Native<native_label_t Function(Pointer<Char>)>()
external int native_label_create(Pointer<Char> text);
@Native<Void Function(native_label_t, Pointer<Char>)>()
external void native_label_set_text(int label, Pointer<Char> text);
@Native<Pointer<Char> Function(native_label_t)>()
external Pointer<Char> native_label_get_text(int label);
@Native<Void Function(native_label_t, native_color_t)>()
external void native_label_set_text_color(int label, native_color_t color);
@Native<native_color_t Function(native_label_t)>()
external native_color_t native_label_get_text_color(int label);
@Native<Void Function(native_label_t, Double)>()
external void native_label_set_font_size(int label, double size);
@Native<Double Function(native_label_t)>()
external double native_label_get_font_size(int label);
@Native<Void Function(native_label_t, Pointer<Char>)>()
external void native_label_set_font_family(int label, Pointer<Char> family);
@Native<Pointer<Char> Function(native_label_t)>()
external Pointer<Char> native_label_get_font_family(int label);
@Native<Void Function(native_label_t, Int)>()
external void native_label_set_font_weight(int label, int weight);
@Native<Int Function(native_label_t)>()
external int native_label_get_font_weight(int label);
@Native<Void Function(native_label_t, UnsignedInt)>(
  symbol: 'native_label_set_text_alignment',
)
external void _native_label_set_text_alignment(int label, int alignment);
void native_label_set_text_alignment(
  int label,
  native_text_alignment_t alignment,
) => _native_label_set_text_alignment(label, alignment.value);
@Native<UnsignedInt Function(native_label_t)>(
  symbol: 'native_label_get_text_alignment',
)
external int _native_label_get_text_alignment(int label);
native_text_alignment_t native_label_get_text_alignment(int label) =>
    native_text_alignment_t.fromValue(_native_label_get_text_alignment(label));
@Native<Void Function(native_label_t, UnsignedInt)>(
  symbol: 'native_label_set_text_vertical_alignment',
)
external void _native_label_set_text_vertical_alignment(
  int label,
  int alignment,
);
void native_label_set_text_vertical_alignment(
  int label,
  native_text_vertical_alignment_t alignment,
) => _native_label_set_text_vertical_alignment(label, alignment.value);
@Native<UnsignedInt Function(native_label_t)>(
  symbol: 'native_label_get_text_vertical_alignment',
)
external int _native_label_get_text_vertical_alignment(int label);
native_text_vertical_alignment_t native_label_get_text_vertical_alignment(
  int label,
) => native_text_vertical_alignment_t.fromValue(
  _native_label_get_text_vertical_alignment(label),
);
@Native<native_text_layout_metrics_t Function(native_label_t)>()
external native_text_layout_metrics_t native_label_get_text_layout_metrics(
  int label,
);
@Native<Void Function(native_label_t, Int)>()
external void native_label_set_line_limit(int label, int limit);
@Native<Int Function(native_label_t)>()
external int native_label_get_line_limit(int label);
@Native<Void Function(native_label_t, UnsignedInt)>(
  symbol: 'native_label_set_truncation_mode',
)
external void _native_label_set_truncation_mode(int label, int mode);
void native_label_set_truncation_mode(
  int label,
  native_text_truncation_mode_t mode,
) => _native_label_set_truncation_mode(label, mode.value);
@Native<UnsignedInt Function(native_label_t)>(
  symbol: 'native_label_get_truncation_mode',
)
external int _native_label_get_truncation_mode(int label);
native_text_truncation_mode_t native_label_get_truncation_mode(int label) =>
    native_text_truncation_mode_t.fromValue(
      _native_label_get_truncation_mode(label),
    );
@Native<Void Function(native_label_t, Double)>()
external void native_label_set_line_height(int label, double height);
@Native<Double Function(native_label_t)>()
external double native_label_get_line_height(int label);
@Native<Void Function(native_label_t, Double)>()
external void native_label_set_line_spacing(int label, double spacing);
@Native<Double Function(native_label_t)>()
external double native_label_get_line_spacing(int label);
@Native<Void Function(native_label_t, Double)>()
external void native_label_set_tracking(int label, double tracking);
@Native<Double Function(native_label_t)>()
external double native_label_get_tracking(int label);
@Native<Void Function(native_label_t, Pointer<native_text_run_t>, Size)>()
external void native_label_set_text_runs(
  int label,
  Pointer<native_text_run_t> runs,
  int runs_count,
);
@Native<Void Function(native_label_t)>()
external void native_label_clear_text_runs(int label);
@Native<Void Function(native_label_t)>()
external void native_label_free(int label);
@Native<native_button_t Function(Pointer<Char>)>()
external int native_button_create(Pointer<Char> text);
@Native<Void Function(native_button_t, Pointer<Char>)>()
external void native_button_set_text(int button, Pointer<Char> text);
@Native<Pointer<Char> Function(native_button_t)>()
external Pointer<Char> native_button_get_text(int button);
@Native<Void Function(native_button_t, Double)>()
external void native_button_set_font_size(int button, double size);
@Native<Double Function(native_button_t)>()
external double native_button_get_font_size(int button);
@Native<Void Function(native_button_t, Pointer<Char>)>()
external void native_button_set_font_family(int button, Pointer<Char> family);
@Native<Pointer<Char> Function(native_button_t)>()
external Pointer<Char> native_button_get_font_family(int button);
@Native<Void Function(native_button_t, Int)>()
external void native_button_set_font_weight(int button, int weight);
@Native<Int Function(native_button_t)>()
external int native_button_get_font_weight(int button);
@Native<Void Function(native_button_t)>()
external void native_button_free(int button);
@Native<native_text_field_t Function(Pointer<Char>)>()
external int native_text_field_create(Pointer<Char> text);
@Native<Void Function(native_text_field_t, Pointer<Char>)>()
external void native_text_field_set_text(int text_field, Pointer<Char> text);
@Native<Pointer<Char> Function(native_text_field_t)>()
external Pointer<Char> native_text_field_get_text(int text_field);
@Native<Void Function(native_text_field_t, native_color_t)>()
external void native_text_field_set_text_color(
  int text_field,
  native_color_t color,
);
@Native<native_color_t Function(native_text_field_t)>()
external native_color_t native_text_field_get_text_color(int text_field);
@Native<Void Function(native_text_field_t, Double)>()
external void native_text_field_set_font_size(int text_field, double size);
@Native<Double Function(native_text_field_t)>()
external double native_text_field_get_font_size(int text_field);
@Native<Void Function(native_text_field_t, Pointer<Char>)>()
external void native_text_field_set_font_family(
  int text_field,
  Pointer<Char> family,
);
@Native<Pointer<Char> Function(native_text_field_t)>()
external Pointer<Char> native_text_field_get_font_family(int text_field);
@Native<Void Function(native_text_field_t, Int)>()
external void native_text_field_set_font_weight(int text_field, int weight);
@Native<Int Function(native_text_field_t)>()
external int native_text_field_get_font_weight(int text_field);
@Native<Void Function(native_text_field_t, UnsignedInt)>(
  symbol: 'native_text_field_set_text_alignment',
)
external void _native_text_field_set_text_alignment(
  int text_field,
  int alignment,
);
void native_text_field_set_text_alignment(
  int text_field,
  native_text_alignment_t alignment,
) => _native_text_field_set_text_alignment(text_field, alignment.value);
@Native<UnsignedInt Function(native_text_field_t)>(
  symbol: 'native_text_field_get_text_alignment',
)
external int _native_text_field_get_text_alignment(int text_field);
native_text_alignment_t native_text_field_get_text_alignment(int text_field) =>
    native_text_alignment_t.fromValue(
      _native_text_field_get_text_alignment(text_field),
    );
@Native<Void Function(native_text_field_t, Pointer<Char>)>()
external void native_text_field_set_placeholder(
  int text_field,
  Pointer<Char> placeholder,
);
@Native<Pointer<Char> Function(native_text_field_t)>()
external Pointer<Char> native_text_field_get_placeholder(int text_field);
@Native<Void Function(native_text_field_t, Bool)>()
external void native_text_field_set_editable(int text_field, bool is_editable);
@Native<Bool Function(native_text_field_t)>()
external bool native_text_field_is_editable(int text_field);
@Native<Void Function(native_text_field_t, Bool)>()
external void native_text_field_set_secure(int text_field, bool is_secure);
@Native<Bool Function(native_text_field_t)>()
external bool native_text_field_is_secure(int text_field);
@Native<Void Function(native_text_field_t, Bool)>()
external void native_text_field_set_multiline(
  int text_field,
  bool is_multiline,
);
@Native<Bool Function(native_text_field_t)>()
external bool native_text_field_is_multiline(int text_field);
@Native<Void Function(native_text_field_t, Bool)>()
external void native_text_field_set_bordered(int text_field, bool is_bordered);
@Native<Bool Function(native_text_field_t)>()
external bool native_text_field_is_bordered(int text_field);
@Native<Void Function(native_text_field_t, native_text_range_t)>()
external void native_text_field_set_selection(
  int text_field,
  native_text_range_t range,
);
@Native<native_text_range_t Function(native_text_field_t)>()
external native_text_range_t native_text_field_get_selection(int text_field);
@Native<Bool Function(native_text_field_t)>()
external bool native_text_field_is_composing(int text_field);
@Native<Void Function(native_text_field_t)>()
external void native_text_field_free(int text_field);
@Native<native_text_view_t Function(Pointer<Char>)>()
external int native_text_view_create(Pointer<Char> text);
@Native<Void Function(native_text_view_t, Pointer<Char>)>()
external void native_text_view_set_text(int text_view, Pointer<Char> text);
@Native<Pointer<Char> Function(native_text_view_t)>()
external Pointer<Char> native_text_view_get_text(int text_view);
@Native<Void Function(native_text_view_t, Bool)>()
external void native_text_view_set_editable(int text_view, bool is_editable);
@Native<Bool Function(native_text_view_t)>()
external bool native_text_view_is_editable(int text_view);
@Native<Void Function(native_text_view_t, Bool)>()
external void native_text_view_set_selectable(
  int text_view,
  bool is_selectable,
);
@Native<Bool Function(native_text_view_t)>()
external bool native_text_view_is_selectable(int text_view);
@Native<Void Function(native_text_view_t, Double)>()
external void native_text_view_set_font_size(int text_view, double font_size);
@Native<Double Function(native_text_view_t)>()
external double native_text_view_get_font_size(int text_view);
@Native<Void Function(native_text_view_t, Double)>()
external void native_text_view_set_line_height(
  int text_view,
  double line_height,
);
@Native<Double Function(native_text_view_t)>()
external double native_text_view_get_line_height(int text_view);
@Native<Void Function(native_text_view_t, native_color_t)>()
external void native_text_view_set_selection_color(
  int text_view,
  native_color_t selection_color,
);
@Native<native_color_t Function(native_text_view_t)>()
external native_color_t native_text_view_get_selection_color(int text_view);
@Native<Void Function(native_text_view_t, Pointer<Char>)>()
external void native_text_view_set_placeholder(
  int text_view,
  Pointer<Char> placeholder,
);
@Native<Pointer<Char> Function(native_text_view_t)>()
external Pointer<Char> native_text_view_get_placeholder(int text_view);
@Native<Void Function(native_text_view_t, native_color_t)>()
external void native_text_view_set_placeholder_color(
  int text_view,
  native_color_t placeholder_color,
);
@Native<native_color_t Function(native_text_view_t)>()
external native_color_t native_text_view_get_placeholder_color(int text_view);
@Native<Void Function(native_text_view_t, Bool)>()
external void native_text_view_set_placeholder_wrapped(
  int text_view,
  bool is_placeholder_wrapped,
);
@Native<Bool Function(native_text_view_t)>()
external bool native_text_view_is_placeholder_wrapped(int text_view);
@Native<Void Function(native_text_view_t, UnsignedInt)>(
  symbol: 'native_text_view_set_submit_mode',
)
external void _native_text_view_set_submit_mode(int text_view, int submit_mode);
void native_text_view_set_submit_mode(
  int text_view,
  native_text_view_submit_mode_t submit_mode,
) => _native_text_view_set_submit_mode(text_view, submit_mode.value);
@Native<UnsignedInt Function(native_text_view_t)>(
  symbol: 'native_text_view_get_submit_mode',
)
external int _native_text_view_get_submit_mode(int text_view);
native_text_view_submit_mode_t native_text_view_get_submit_mode(
  int text_view,
) => native_text_view_submit_mode_t.fromValue(
  _native_text_view_get_submit_mode(text_view),
);
@Native<Void Function(native_text_view_t, Pointer<Char>)>()
external void native_text_view_set_accessibility_identifier(
  int text_view,
  Pointer<Char> accessibility_identifier,
);
@Native<Pointer<Char> Function(native_text_view_t)>()
external Pointer<Char> native_text_view_get_accessibility_identifier(
  int text_view,
);
@Native<Bool Function(native_text_view_t)>()
external bool native_text_view_is_composing(int text_view);
@Native<Void Function(native_text_view_t)>()
external void native_text_view_select_all(int text_view);
@Native<Double Function(native_text_view_t)>()
external double native_text_view_get_content_height(int text_view);
@Native<Void Function(native_text_view_t)>()
external void native_text_view_free(int text_view);
@Native<native_image_view_t Function()>()
external int native_image_view_create();
@Native<Void Function(native_image_view_t, native_image_t)>()
external void native_image_view_set_image(int image_view, int image);
@Native<native_image_t Function(native_image_view_t)>()
external int native_image_view_get_image(int image_view);
@Native<Void Function(native_image_view_t)>()
external void native_image_view_free(int image_view);
@Native<native_toggle_t Function(Bool)>()
external int native_toggle_create(bool is_checked);
@Native<Void Function(native_toggle_t, Bool)>()
external void native_toggle_set_checked(int toggle, bool is_checked);
@Native<Bool Function(native_toggle_t)>()
external bool native_toggle_is_checked(int toggle);
@Native<
  Void Function(
    native_toggle_t,
    native_toggle_set_changed_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_toggle_set_changed_handler(
  int toggle,
  native_toggle_set_changed_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<Void Function(native_toggle_t)>()
external void native_toggle_free(int toggle);
@Native<native_checkbox_t Function(Pointer<Char>, Bool)>()
external int native_checkbox_create(Pointer<Char> text, bool is_checked);
@Native<Void Function(native_checkbox_t, Pointer<Char>)>()
external void native_checkbox_set_text(int checkbox, Pointer<Char> text);
@Native<Pointer<Char> Function(native_checkbox_t)>()
external Pointer<Char> native_checkbox_get_text(int checkbox);
@Native<Void Function(native_checkbox_t, Bool)>()
external void native_checkbox_set_checked(int checkbox, bool is_checked);
@Native<Bool Function(native_checkbox_t)>()
external bool native_checkbox_is_checked(int checkbox);
@Native<
  Void Function(
    native_checkbox_t,
    native_checkbox_set_changed_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_checkbox_set_changed_handler(
  int checkbox,
  native_checkbox_set_changed_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<Void Function(native_checkbox_t)>()
external void native_checkbox_free(int checkbox);
@Native<native_slider_t Function(Double, Double, Double)>()
external int native_slider_create(
  double min_value,
  double max_value,
  double value,
);
@Native<Void Function(native_slider_t, Double)>()
external void native_slider_set_value(int slider, double value);
@Native<Double Function(native_slider_t)>()
external double native_slider_get_value(int slider);
@Native<Void Function(native_slider_t, Double, Double)>()
external void native_slider_set_range(
  int slider,
  double min_value,
  double max_value,
);
@Native<Double Function(native_slider_t)>()
external double native_slider_get_minimum_value(int slider);
@Native<Double Function(native_slider_t)>()
external double native_slider_get_maximum_value(int slider);
@Native<Void Function(native_slider_t, Double)>()
external void native_slider_set_step(int slider, double step);
@Native<Double Function(native_slider_t)>()
external double native_slider_get_step(int slider);
@Native<
  Void Function(
    native_slider_t,
    native_slider_set_value_changed_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_slider_set_value_changed_handler(
  int slider,
  native_slider_set_value_changed_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<Void Function(native_slider_t)>()
external void native_slider_free(int slider);
@Native<native_picker_t Function()>()
external int native_picker_create();
@Native<Void Function(native_picker_t, native_string_list_t)>()
external void native_picker_set_items(int picker, native_string_list_t items);
@Native<native_string_list_t Function(native_picker_t)>()
external native_string_list_t native_picker_get_items(int picker);
@Native<Void Function(native_picker_t, Int)>()
external void native_picker_set_selected_index(int picker, int index);
@Native<Int Function(native_picker_t)>()
external int native_picker_get_selected_index(int picker);
@Native<
  Void Function(
    native_picker_t,
    native_picker_set_selection_changed_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_picker_set_selection_changed_handler(
  int picker,
  native_picker_set_selection_changed_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<Void Function(native_picker_t)>()
external void native_picker_free(int picker);
@Native<native_progress_bar_t Function(Double)>()
external int native_progress_bar_create(double value);
@Native<Void Function(native_progress_bar_t, Double)>()
external void native_progress_bar_set_value(int progress_bar, double value);
@Native<Double Function(native_progress_bar_t)>()
external double native_progress_bar_get_value(int progress_bar);
@Native<Void Function(native_progress_bar_t, Bool)>()
external void native_progress_bar_set_indeterminate(
  int progress_bar,
  bool is_indeterminate,
);
@Native<Bool Function(native_progress_bar_t)>()
external bool native_progress_bar_is_indeterminate(int progress_bar);
@Native<Void Function(native_progress_bar_t)>()
external void native_progress_bar_free(int progress_bar);
@Native<native_separator_t Function(UnsignedInt)>(
  symbol: 'native_separator_create',
)
external int _native_separator_create(int orientation);
int native_separator_create(native_separator_orientation_t orientation) =>
    _native_separator_create(orientation.value);
@Native<Void Function(native_separator_t, UnsignedInt)>(
  symbol: 'native_separator_set_orientation',
)
external void _native_separator_set_orientation(int separator, int orientation);
void native_separator_set_orientation(
  int separator,
  native_separator_orientation_t orientation,
) => _native_separator_set_orientation(separator, orientation.value);
@Native<UnsignedInt Function(native_separator_t)>(
  symbol: 'native_separator_get_orientation',
)
external int _native_separator_get_orientation(int separator);
native_separator_orientation_t native_separator_get_orientation(
  int separator,
) => native_separator_orientation_t.fromValue(
  _native_separator_get_orientation(separator),
);
@Native<Void Function(native_separator_t)>()
external void native_separator_free(int separator);
@Native<native_scroll_view_t Function()>()
external int native_scroll_view_create();
@Native<native_view_t Function(native_scroll_view_t)>()
external int native_scroll_view_get_content_view(int scroll_view);
@Native<Void Function(native_scroll_view_t, native_size_t)>()
external void native_scroll_view_set_content_size(
  int scroll_view,
  native_size_t size,
);
@Native<native_size_t Function(native_scroll_view_t)>()
external native_size_t native_scroll_view_get_content_size(int scroll_view);
@Native<Void Function(native_scroll_view_t, Bool, Bool)>()
external void native_scroll_view_set_scroll_axes(
  int scroll_view,
  bool horizontal,
  bool vertical,
);
@Native<Bool Function(native_scroll_view_t)>()
external bool native_scroll_view_is_horizontal_scroll_enabled(int scroll_view);
@Native<Bool Function(native_scroll_view_t)>()
external bool native_scroll_view_is_vertical_scroll_enabled(int scroll_view);
@Native<Void Function(native_scroll_view_t, Bool)>()
external void native_scroll_view_set_shows_scroll_indicators(
  int scroll_view,
  bool show,
);
@Native<Bool Function(native_scroll_view_t)>()
external bool native_scroll_view_get_shows_scroll_indicators(int scroll_view);
@Native<Void Function(native_scroll_view_t, native_point_t, Bool)>()
external void native_scroll_view_set_scroll_offset(
  int scroll_view,
  native_point_t offset,
  bool animated,
);
@Native<native_point_t Function(native_scroll_view_t)>()
external native_point_t native_scroll_view_get_scroll_offset(int scroll_view);
@Native<
  Void Function(
    native_scroll_view_t,
    native_scroll_view_set_scrolled_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_scroll_view_set_scrolled_handler(
  int scroll_view,
  native_scroll_view_set_scrolled_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<Void Function(native_scroll_view_t)>()
external void native_scroll_view_free(int scroll_view);
@Native<native_virtual_list_t Function()>()
external int native_virtual_list_create();
@Native<Void Function(native_virtual_list_t, Int)>()
external void native_virtual_list_set_item_count(int virtual_list, int count);
@Native<Int Function(native_virtual_list_t)>()
external int native_virtual_list_get_item_count(int virtual_list);
@Native<Void Function(native_virtual_list_t, Bool)>()
external void native_virtual_list_set_vertical(
  int virtual_list,
  bool is_vertical,
);
@Native<Bool Function(native_virtual_list_t)>()
external bool native_virtual_list_is_vertical(int virtual_list);
@Native<Void Function(native_virtual_list_t, Double)>()
external void native_virtual_list_set_spacing(int virtual_list, double spacing);
@Native<Double Function(native_virtual_list_t)>()
external double native_virtual_list_get_spacing(int virtual_list);
@Native<Void Function(native_virtual_list_t, Double)>()
external void native_virtual_list_set_estimated_item_extent(
  int virtual_list,
  double extent,
);
@Native<Double Function(native_virtual_list_t)>()
external double native_virtual_list_get_estimated_item_extent(int virtual_list);
@Native<Void Function(native_virtual_list_t, LongLong, native_view_t)>()
external void native_virtual_list_set_slot_content_view(
  int virtual_list,
  int slot_id,
  int content_view,
);
@Native<Void Function(native_virtual_list_t, LongLong, Double)>()
external void native_virtual_list_set_slot_extent(
  int virtual_list,
  int slot_id,
  double extent,
);
@Native<native_rectangle_t Function(native_virtual_list_t, LongLong)>()
external native_rectangle_t native_virtual_list_get_slot_frame(
  int virtual_list,
  int slot_id,
);
@Native<native_point_t Function(native_virtual_list_t)>()
external native_point_t native_virtual_list_get_scroll_offset(int virtual_list);
@Native<Void Function(native_virtual_list_t, Int, Bool)>()
external void native_virtual_list_scroll_to_index(
  int virtual_list,
  int index,
  bool animated,
);
@Native<Void Function(native_virtual_list_t)>()
external void native_virtual_list_reload_data(int virtual_list);
@Native<
  Void Function(
    native_virtual_list_t,
    native_virtual_list_set_bind_slot_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_virtual_list_set_bind_slot_handler(
  int virtual_list,
  native_virtual_list_set_bind_slot_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<
  Void Function(
    native_virtual_list_t,
    native_virtual_list_set_recycle_slot_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_virtual_list_set_recycle_slot_handler(
  int virtual_list,
  native_virtual_list_set_recycle_slot_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<
  Void Function(
    native_virtual_list_t,
    native_virtual_list_set_teardown_slot_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_virtual_list_set_teardown_slot_handler(
  int virtual_list,
  native_virtual_list_set_teardown_slot_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<
  Void Function(
    native_virtual_list_t,
    native_virtual_list_set_scrolled_handler_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_virtual_list_set_scrolled_handler(
  int virtual_list,
  native_virtual_list_set_scrolled_handler_callback_t handler,
  Pointer<Void> handler_user_data,
  native_release_user_data_t handler_release_user_data,
);
@Native<Void Function(native_virtual_list_t)>()
external void native_virtual_list_free(int virtual_list);
@Native<Void Function(Pointer<native_path_command_t>)>()
external void native_path_command_free(Pointer<native_path_command_t> value);
@Native<Void Function(Pointer<native_gradient_stop_t>)>()
external void native_gradient_stop_free(Pointer<native_gradient_stop_t> value);
@Native<Void Function(Pointer<native_stroke_dash_t>)>()
external void native_stroke_dash_free(Pointer<native_stroke_dash_t> value);
@Native<Void Function(Pointer<native_canvas_stroke_style_t>)>()
external void native_canvas_stroke_style_free(
  Pointer<native_canvas_stroke_style_t> value,
);
@Native<native_canvas_view_t Function()>()
external int native_canvas_view_create();
@Native<Bool Function()>()
external bool native_canvas_view_is_antialiasing_control_supported();
@Native<
  Void Function(
    native_canvas_view_t,
    Pointer<native_path_command_t>,
    Size,
    Bool,
  )
>()
external void native_canvas_view_set_path(
  int canvas_view,
  Pointer<native_path_command_t> commands,
  int commands_count,
  bool even_odd,
);
@Native<Void Function(native_canvas_view_t, native_color_t)>()
external void native_canvas_view_set_fill_color(
  int canvas_view,
  native_color_t color,
);
@Native<Void Function(native_canvas_view_t)>()
external void native_canvas_view_clear_fill(int canvas_view);
@Native<Void Function(native_canvas_view_t, native_color_t, Double)>()
external void native_canvas_view_set_stroke(
  int canvas_view,
  native_color_t color,
  double width,
);
@Native<
  Void Function(
    native_canvas_view_t,
    native_color_t,
    native_canvas_stroke_style_t,
    Pointer<native_stroke_dash_t>,
    Size,
  )
>()
external void native_canvas_view_set_stroke_style(
  int canvas_view,
  native_color_t color,
  native_canvas_stroke_style_t style,
  Pointer<native_stroke_dash_t> dashes,
  int dashes_count,
);
@Native<native_canvas_stroke_style_t Function(native_canvas_view_t)>()
external native_canvas_stroke_style_t native_canvas_view_get_stroke_style(
  int canvas_view,
);
@Native<native_color_t Function(native_canvas_view_t)>()
external native_color_t native_canvas_view_get_stroke_color(int canvas_view);
@Native<Bool Function(native_canvas_view_t)>()
external bool native_canvas_view_has_stroke(int canvas_view);
@Native<UnsignedLong Function(native_canvas_view_t)>()
external int native_canvas_view_get_stroke_dash_count(int canvas_view);
@Native<Double Function(native_canvas_view_t, UnsignedLong)>()
external double native_canvas_view_get_stroke_dash_at(
  int canvas_view,
  int index,
);
@Native<Void Function(native_canvas_view_t)>()
external void native_canvas_view_clear_stroke(int canvas_view);
@Native<
  Void Function(
    native_canvas_view_t,
    native_point_t,
    native_point_t,
    Pointer<native_gradient_stop_t>,
    Size,
  )
>()
external void native_canvas_view_set_linear_gradient(
  int canvas_view,
  native_point_t start,
  native_point_t end,
  Pointer<native_gradient_stop_t> stops,
  int stops_count,
);
@Native<
  Void Function(
    native_canvas_view_t,
    native_point_t,
    Double,
    Double,
    Pointer<native_gradient_stop_t>,
    Size,
  )
>()
external void native_canvas_view_set_radial_gradient(
  int canvas_view,
  native_point_t center,
  double start_radius,
  double end_radius,
  Pointer<native_gradient_stop_t> stops,
  int stops_count,
);
@Native<
  Void Function(
    native_canvas_view_t,
    native_point_t,
    Double,
    Double,
    Pointer<native_gradient_stop_t>,
    Size,
  )
>()
external void native_canvas_view_set_angular_gradient(
  int canvas_view,
  native_point_t center,
  double start_angle_degrees,
  double end_angle_degrees,
  Pointer<native_gradient_stop_t> stops,
  int stops_count,
);
@Native<Bool Function(native_canvas_view_t, Bool)>()
external bool native_canvas_view_set_antialiased(
  int canvas_view,
  bool is_antialiased,
);
@Native<Bool Function(native_canvas_view_t)>()
external bool native_canvas_view_is_antialiased(int canvas_view);
@Native<Void Function(native_canvas_view_t)>()
external void native_canvas_view_clear_drawing(int canvas_view);
@Native<Void Function(native_canvas_view_t)>()
external void native_canvas_view_free(int canvas_view);
@Native<Void Function(Pointer<native_taskbar_flash_options_t>)>()
external void native_taskbar_flash_options_free(
  Pointer<native_taskbar_flash_options_t> value,
);
@Native<
  native_taskbar_thumbnail_button_t Function(native_image_t, Pointer<Char>)
>()
external int native_taskbar_thumbnail_button_create(
  int icon,
  Pointer<Char> tooltip,
);
@Native<
  native_taskbar_thumbnail_button_id_t Function(
    native_taskbar_thumbnail_button_t,
  )
>()
external int native_taskbar_thumbnail_button_get_id(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t, native_image_t)>()
external void native_taskbar_thumbnail_button_set_icon(
  int taskbar_thumbnail_button,
  int icon,
);
@Native<native_image_t Function(native_taskbar_thumbnail_button_t)>()
external int native_taskbar_thumbnail_button_get_icon(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t, Pointer<Char>)>()
external void native_taskbar_thumbnail_button_set_tooltip(
  int taskbar_thumbnail_button,
  Pointer<Char> tooltip,
);
@Native<Pointer<Char> Function(native_taskbar_thumbnail_button_t)>()
external Pointer<Char> native_taskbar_thumbnail_button_get_tooltip(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t, Bool)>()
external void native_taskbar_thumbnail_button_set_enabled(
  int taskbar_thumbnail_button,
  bool is_enabled,
);
@Native<Bool Function(native_taskbar_thumbnail_button_t)>()
external bool native_taskbar_thumbnail_button_is_enabled(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t, Bool)>()
external void native_taskbar_thumbnail_button_set_visible(
  int taskbar_thumbnail_button,
  bool is_visible,
);
@Native<Bool Function(native_taskbar_thumbnail_button_t)>()
external bool native_taskbar_thumbnail_button_is_visible(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t, Bool)>()
external void native_taskbar_thumbnail_button_set_interactive(
  int taskbar_thumbnail_button,
  bool is_interactive,
);
@Native<Bool Function(native_taskbar_thumbnail_button_t)>()
external bool native_taskbar_thumbnail_button_is_interactive(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t, Bool)>()
external void native_taskbar_thumbnail_button_set_has_background(
  int taskbar_thumbnail_button,
  bool has_background,
);
@Native<Bool Function(native_taskbar_thumbnail_button_t)>()
external bool native_taskbar_thumbnail_button_has_background(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t, Bool)>()
external void native_taskbar_thumbnail_button_set_dismiss_on_click(
  int taskbar_thumbnail_button,
  bool is_dismiss_on_click,
);
@Native<Bool Function(native_taskbar_thumbnail_button_t)>()
external bool native_taskbar_thumbnail_button_is_dismiss_on_click(
  int taskbar_thumbnail_button,
);
@Native<Void Function(native_taskbar_thumbnail_button_t)>()
external void native_taskbar_thumbnail_button_free(
  int taskbar_thumbnail_button,
);
@Native<Void Function(Pointer<native_taskbar_thumbnail_button_list_t>)>()
external void native_taskbar_thumbnail_button_list_free(
  Pointer<native_taskbar_thumbnail_button_list_t> list,
);
@Native<Void Function(Pointer<native_taskbar_thumbnail_button_list_t>)>()
external void native_taskbar_thumbnail_button_list_release(
  Pointer<native_taskbar_thumbnail_button_list_t> list,
);
@Native<
  native_listener_id_t Function(
    native_taskbar_thumbnail_button_t,
    native_taskbar_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_taskbar_thumbnail_button_add_listener(
  int taskbar_thumbnail_button,
  native_taskbar_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_taskbar_thumbnail_button_t,
    native_taskbar_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_taskbar_thumbnail_button_add_listener_async(
  int taskbar_thumbnail_button,
  native_taskbar_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  Bool Function(native_taskbar_thumbnail_button_t, native_listener_id_t)
>()
external bool native_taskbar_thumbnail_button_remove_listener(
  int taskbar_thumbnail_button,
  int listener_id,
);
@Native<Bool Function()>()
external bool native_window_taskbar_is_supported();
@Native<UnsignedLong Function()>()
external int native_window_taskbar_get_max_thumbnail_button_count();
@Native<Bool Function(native_window_taskbar_t, UnsignedInt)>(
  symbol: 'native_window_taskbar_set_progress_state',
)
external bool _native_window_taskbar_set_progress_state(
  int window_taskbar,
  int state,
);
bool native_window_taskbar_set_progress_state(
  int window_taskbar,
  native_taskbar_progress_state_t state,
) => _native_window_taskbar_set_progress_state(window_taskbar, state.value);
@Native<UnsignedInt Function(native_window_taskbar_t)>(
  symbol: 'native_window_taskbar_get_progress_state',
)
external int _native_window_taskbar_get_progress_state(int window_taskbar);
native_taskbar_progress_state_t native_window_taskbar_get_progress_state(
  int window_taskbar,
) => native_taskbar_progress_state_t.fromValue(
  _native_window_taskbar_get_progress_state(window_taskbar),
);
@Native<Bool Function(native_window_taskbar_t, Double)>()
external bool native_window_taskbar_set_progress_value(
  int window_taskbar,
  double progress,
);
@Native<Double Function(native_window_taskbar_t)>()
external double native_window_taskbar_get_progress_value(int window_taskbar);
@Native<Bool Function(native_window_taskbar_t, native_image_t, Pointer<Char>)>()
external bool native_window_taskbar_set_overlay_icon(
  int window_taskbar,
  int icon,
  Pointer<Char> description,
);
@Native<native_image_t Function(native_window_taskbar_t)>()
external int native_window_taskbar_get_overlay_icon(int window_taskbar);
@Native<Pointer<Char> Function(native_window_taskbar_t)>()
external Pointer<Char> native_window_taskbar_get_overlay_icon_description(
  int window_taskbar,
);
@Native<Bool Function(native_window_taskbar_t, native_image_t)>()
external bool native_window_taskbar_set_thumbnail(
  int window_taskbar,
  int thumbnail,
);
@Native<native_image_t Function(native_window_taskbar_t)>()
external int native_window_taskbar_get_thumbnail(int window_taskbar);
@Native<Bool Function(native_window_taskbar_t)>()
external bool native_window_taskbar_reset_thumbnail(int window_taskbar);
@Native<
  Bool Function(native_window_taskbar_t, native_taskbar_thumbnail_button_t)
>()
external bool native_window_taskbar_add_thumbnail_button(
  int window_taskbar,
  int button,
);
@Native<
  Bool Function(
    native_window_taskbar_t,
    UnsignedLong,
    native_taskbar_thumbnail_button_t,
  )
>()
external bool native_window_taskbar_insert_thumbnail_button(
  int window_taskbar,
  int index,
  int button,
);
@Native<
  Bool Function(native_window_taskbar_t, native_taskbar_thumbnail_button_t)
>()
external bool native_window_taskbar_remove_thumbnail_button(
  int window_taskbar,
  int button,
);
@Native<
  Bool Function(native_window_taskbar_t, native_taskbar_thumbnail_button_id_t)
>()
external bool native_window_taskbar_remove_thumbnail_button_by_id(
  int window_taskbar,
  int button_id,
);
@Native<Bool Function(native_window_taskbar_t, UnsignedLong)>()
external bool native_window_taskbar_remove_thumbnail_button_at(
  int window_taskbar,
  int index,
);
@Native<Void Function(native_window_taskbar_t)>()
external void native_window_taskbar_clear_thumbnail_buttons(int window_taskbar);
@Native<UnsignedLong Function(native_window_taskbar_t)>()
external int native_window_taskbar_get_thumbnail_button_count(
  int window_taskbar,
);
@Native<
  native_taskbar_thumbnail_button_t Function(
    native_window_taskbar_t,
    UnsignedLong,
  )
>()
external int native_window_taskbar_get_thumbnail_button_at(
  int window_taskbar,
  int index,
);
@Native<
  native_taskbar_thumbnail_button_t Function(
    native_window_taskbar_t,
    native_taskbar_thumbnail_button_id_t,
  )
>()
external int native_window_taskbar_get_thumbnail_button_by_id(
  int window_taskbar,
  int button_id,
);
@Native<
  native_taskbar_thumbnail_button_list_t Function(native_window_taskbar_t)
>()
external native_taskbar_thumbnail_button_list_t
native_window_taskbar_get_all_thumbnail_buttons(int window_taskbar);
@Native<
  Bool Function(native_window_taskbar_t, native_taskbar_flash_options_t)
>()
external bool native_window_taskbar_start_flashing(
  int window_taskbar,
  native_taskbar_flash_options_t options,
);
@Native<Bool Function(native_window_taskbar_t)>()
external bool native_window_taskbar_stop_flashing(int window_taskbar);
@Native<Void Function(native_window_taskbar_t)>()
external void native_window_taskbar_free(int window_taskbar);
@Native<
  native_listener_id_t Function(
    native_window_taskbar_t,
    native_taskbar_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_taskbar_add_listener(
  int window_taskbar,
  native_taskbar_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_window_taskbar_t,
    native_taskbar_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_taskbar_add_listener_async(
  int window_taskbar,
  native_taskbar_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_window_taskbar_t, native_listener_id_t)>()
external bool native_window_taskbar_remove_listener(
  int window_taskbar,
  int listener_id,
);
@Native<Void Function(Pointer<native_popup_window_options_t>)>()
external void native_popup_window_options_free(
  Pointer<native_popup_window_options_t> value,
);
@Native<native_window_t Function()>()
external int native_window_create();
@Native<native_window_t Function(Pointer<Void>)>()
external int native_window_create_with_native_window(
  Pointer<Void> native_window,
);
@Native<Bool Function()>()
external bool native_window_is_close_supported();
@Native<Bool Function(native_window_t)>()
external bool native_window_close(int window);
@Native<native_window_id_t Function(native_window_t)>()
external int native_window_get_id(int window);
@Native<native_window_number_t Function(native_window_t)>()
external int native_window_get_native_number(int window);
@Native<native_view_t Function(native_window_t)>()
external int native_window_get_content_view(int window);
@Native<native_image_t Function(native_window_t)>()
external int native_window_capture_content_image(int window);
@Native<Void Function(native_window_t)>()
external void native_window_focus(int window);
@Native<Void Function(native_window_t)>()
external void native_window_blur(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_focused(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_key_window(int window);
@Native<Bool Function()>()
external bool native_window_is_key_window_supported();
@Native<Bool Function(native_window_t)>()
external bool native_window_is_main_window(int window);
@Native<Bool Function()>()
external bool native_window_is_main_window_supported();
@Native<UnsignedInt Function(native_window_t)>()
external int native_window_get_current_modifiers(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_caps_lock_on(int window);
@Native<native_window_focus_id_t Function(native_window_t)>()
external int native_window_save_focus(int window);
@Native<Void Function(native_window_t)>()
external void native_window_clear_focus(int window);
@Native<Bool Function(native_window_t, native_window_focus_id_t)>()
external bool native_window_restore_focus(int window, int focus_id);
@Native<Bool Function(native_window_t, native_window_focus_id_t)>()
external bool native_window_discard_saved_focus(int window, int focus_id);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_text_composing(int window);
@Native<Void Function(native_window_t)>()
external void native_window_show(int window);
@Native<Void Function(native_window_t)>()
external void native_window_show_inactive(int window);
@Native<Void Function(native_window_t)>()
external void native_window_hide(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_visible(int window);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_occlusion_state',
)
external int _native_window_get_occlusion_state(int window);
native_window_occlusion_state_t native_window_get_occlusion_state(int window) =>
    native_window_occlusion_state_t.fromValue(
      _native_window_get_occlusion_state(window),
    );
@Native<Bool Function()>()
external bool native_window_is_occlusion_state_supported();
@Native<Void Function(native_window_t)>()
external void native_window_maximize(int window);
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_maximized_vertically(
  int window,
  bool is_maximized_vertically,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_maximized_vertically(int window);
@Native<Bool Function()>()
external bool native_window_is_vertical_maximize_supported();
@Native<Bool Function(native_window_t, UnsignedInt, Double)>(
  symbol: 'native_window_dock',
)
external bool _native_window_dock(int window, int side, double width);
bool native_window_dock(
  int window,
  native_window_dock_side_t side,
  double width,
) => _native_window_dock(window, side.value, width);
@Native<Bool Function(native_window_t)>()
external bool native_window_undock(int window);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_dock_side',
)
external int _native_window_get_dock_side(int window);
native_window_dock_side_t native_window_get_dock_side(int window) =>
    native_window_dock_side_t.fromValue(_native_window_get_dock_side(window));
@Native<Bool Function()>()
external bool native_window_is_docking_supported();
@Native<Void Function(native_window_t)>()
external void native_window_unmaximize(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_maximized(int window);
@Native<Void Function(native_window_t)>()
external void native_window_minimize(int window);
@Native<Void Function(native_window_t)>()
external void native_window_restore(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_minimized(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_full_screen(int window, bool is_full_screen);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_full_screen(int window);
@Native<Void Function(native_window_t, native_rectangle_t)>()
external void native_window_set_bounds(int window, native_rectangle_t bounds);
@Native<Bool Function(native_window_t, native_rectangle_t)>()
external bool native_window_animate_bounds(
  int window,
  native_rectangle_t bounds,
);
@Native<Bool Function()>()
external bool native_window_is_bounds_animation_supported();
@Native<native_rectangle_t Function(native_window_t)>()
external native_rectangle_t native_window_get_bounds(int window);
@Native<Void Function(native_window_t, native_rectangle_t)>()
external void native_window_set_content_bounds(
  int window,
  native_rectangle_t bounds,
);
@Native<native_rectangle_t Function(native_window_t)>()
external native_rectangle_t native_window_get_content_bounds(int window);
@Native<native_point_t Function(native_window_t, native_point_t)>()
external native_point_t native_window_client_to_screen(
  int window,
  native_point_t client_point,
);
@Native<native_point_t Function(native_window_t, native_point_t)>()
external native_point_t native_window_screen_to_client(
  int window,
  native_point_t screen_point,
);
@Native<native_rectangle_t Function(native_window_t, native_rectangle_t)>()
external native_rectangle_t native_window_client_rect_to_screen(
  int window,
  native_rectangle_t client_rect,
);
@Native<native_rectangle_t Function(native_window_t, native_rectangle_t)>()
external native_rectangle_t native_window_screen_rect_to_client(
  int window,
  native_rectangle_t screen_rect,
);
@Native<native_edge_insets_t Function(native_window_t)>()
external native_edge_insets_t native_window_get_frame_insets(int window);
@Native<Double Function(native_window_t)>()
external double native_window_get_scale_factor(int window);
@Native<Void Function(native_window_t, native_size_t, Bool)>()
external void native_window_set_size(
  int window,
  native_size_t size,
  bool animate,
);
@Native<native_size_t Function(native_window_t)>()
external native_size_t native_window_get_size(int window);
@Native<Void Function(native_window_t, native_size_t)>()
external void native_window_set_content_size(int window, native_size_t size);
@Native<native_size_t Function(native_window_t)>()
external native_size_t native_window_get_content_size(int window);
@Native<Void Function(native_window_t, native_size_t)>()
external void native_window_set_minimum_size(int window, native_size_t size);
@Native<native_size_t Function(native_window_t)>()
external native_size_t native_window_get_minimum_size(int window);
@Native<Void Function(native_window_t, native_size_t)>()
external void native_window_set_maximum_size(int window, native_size_t size);
@Native<native_size_t Function(native_window_t)>()
external native_size_t native_window_get_maximum_size(int window);
@Native<Void Function(native_window_t, Double)>()
external void native_window_set_aspect_ratio(int window, double aspect_ratio);
@Native<Double Function(native_window_t)>()
external double native_window_get_aspect_ratio(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_resizable(int window, bool is_resizable);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_resizable(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_movable(int window, bool is_movable);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_movable(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_minimizable(int window, bool is_minimizable);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_minimizable(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_maximizable(int window, bool is_maximizable);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_maximizable(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_full_screenable(
  int window,
  bool is_full_screenable,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_full_screenable(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_closable(int window, bool is_closable);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_closable(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_window_control_buttons_visible(
  int window,
  bool is_visible,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_window_control_buttons_visible(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_always_on_top(
  int window,
  bool is_always_on_top,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_always_on_top(int window);
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_set_level',
)
external bool _native_window_set_level(int window, int level);
bool native_window_set_level(int window, native_window_level_t level) =>
    _native_window_set_level(window, level.value);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_level',
)
external int _native_window_get_level(int window);
native_window_level_t native_window_get_level(int window) =>
    native_window_level_t.fromValue(_native_window_get_level(window));
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_always_on_bottom(
  int window,
  bool is_always_on_bottom,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_always_on_bottom(int window);
@Native<Bool Function(native_window_t, native_window_t)>()
external bool native_window_set_parent_window(int window, int parent);
@Native<native_window_t Function(native_window_t)>()
external int native_window_get_parent_window(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_non_activating(
  int window,
  bool is_non_activating,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_non_activating(int window);
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_light_dismiss(
  int window,
  bool is_light_dismiss,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_light_dismiss(int window);
@Native<
  Bool Function(native_window_t, native_window_t, native_popup_window_options_t)
>()
external bool native_window_set_popup_window(
  int window,
  int parent,
  native_popup_window_options_t options,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_popup_window(int window);
@Native<native_popup_window_options_t Function(native_window_t)>()
external native_popup_window_options_t native_window_get_popup_window_options(
  int window,
);
@Native<Void Function(native_window_t, native_point_t)>()
external void native_window_set_position(int window, native_point_t point);
@Native<native_point_t Function(native_window_t)>()
external native_point_t native_window_get_position(int window);
@Native<Bool Function()>()
external bool native_window_is_positioning_supported();
@Native<Void Function(native_window_t)>()
external void native_window_center(int window);
@Native<Void Function(native_window_t)>()
external void native_window_center_on_active_display(int window);
@Native<Void Function(native_window_t, Pointer<Char>)>()
external void native_window_set_title(int window, Pointer<Char> title);
@Native<Pointer<Char> Function(native_window_t)>()
external Pointer<Char> native_window_get_title(int window);
@Native<Bool Function(native_window_t, native_color_t, native_color_t)>()
external bool native_window_set_title_bar_colors(
  int window,
  native_color_t background,
  native_color_t foreground,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_reset_title_bar_colors(int window);
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_frameless(int window, bool is_frameless);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_frameless(int window);
@Native<Void Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_set_title_bar_style',
)
external void _native_window_set_title_bar_style(int window, int style);
void native_window_set_title_bar_style(
  int window,
  native_title_bar_style_t style,
) => _native_window_set_title_bar_style(window, style.value);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_title_bar_style',
)
external int _native_window_get_title_bar_style(int window);
native_title_bar_style_t native_window_get_title_bar_style(int window) =>
    native_title_bar_style_t.fromValue(
      _native_window_get_title_bar_style(window),
    );
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_set_corner_preference',
)
external bool _native_window_set_corner_preference(int window, int preference);
bool native_window_set_corner_preference(
  int window,
  native_window_corner_preference_t preference,
) => _native_window_set_corner_preference(window, preference.value);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_corner_preference',
)
external int _native_window_get_corner_preference(int window);
native_window_corner_preference_t native_window_get_corner_preference(
  int window,
) => native_window_corner_preference_t.fromValue(
  _native_window_get_corner_preference(window),
);
@Native<Bool Function()>()
external bool native_window_is_corner_preference_supported();
@Native<Bool Function(native_window_t, Double)>()
external bool native_window_set_corner_radius(int window, double radius);
@Native<Double Function(native_window_t)>()
external double native_window_get_corner_radius(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_has_attached_sheet(int window);
@Native<Void Function(native_window_t, Pointer<Char>)>()
external void native_window_set_accessibility_title(
  int window,
  Pointer<Char> title,
);
@Native<Pointer<Char> Function(native_window_t)>()
external Pointer<Char> native_window_get_accessibility_title(int window);
@Native<Void Function(native_window_t, Pointer<Char>)>()
external void native_window_set_close_button_accessibility_identifier(
  int window,
  Pointer<Char> identifier,
);
@Native<Pointer<Char> Function(native_window_t)>()
external Pointer<Char> native_window_get_close_button_accessibility_identifier(
  int window,
);
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_content_under_title_bar(
  int window,
  bool is_content_under_title_bar,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_content_under_title_bar(int window);
@Native<Bool Function()>()
external bool native_window_is_content_under_title_bar_supported();
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_content_protection(
  int window,
  bool is_content_protected,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_content_protected(int window);
@Native<Bool Function()>()
external bool native_window_is_content_protection_supported();
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_has_shadow(int window, bool has_shadow);
@Native<Bool Function(native_window_t)>()
external bool native_window_has_shadow(int window);
@Native<Bool Function(native_window_t, native_window_shadow_t)>()
external bool native_window_set_custom_shadow(int window, int shadow);
@Native<native_window_shadow_t Function(native_window_t)>()
external int native_window_get_custom_shadow(int window);
@Native<Void Function(native_window_t, Float)>()
external void native_window_set_opacity(int window, double opacity);
@Native<Float Function(native_window_t)>()
external double native_window_get_opacity(int window);
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_set_visual_effect',
)
external bool _native_window_set_visual_effect(int window, int effect);
bool native_window_set_visual_effect(
  int window,
  native_visual_effect_t effect,
) => _native_window_set_visual_effect(window, effect.value);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_visual_effect',
)
external int _native_window_get_visual_effect(int window);
native_visual_effect_t native_window_get_visual_effect(int window) =>
    native_visual_effect_t.fromValue(_native_window_get_visual_effect(window));
@Native<Bool Function(UnsignedInt)>(
  symbol: 'native_window_is_visual_effect_supported',
)
external bool _native_window_is_visual_effect_supported(int effect);
bool native_window_is_visual_effect_supported(native_visual_effect_t effect) =>
    _native_window_is_visual_effect_supported(effect.value);
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_set_brightness',
)
external bool _native_window_set_brightness(int window, int brightness);
bool native_window_set_brightness(int window, native_brightness_t brightness) =>
    _native_window_set_brightness(window, brightness.value);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_brightness',
)
external int _native_window_get_brightness(int window);
native_brightness_t native_window_get_brightness(int window) =>
    native_brightness_t.fromValue(_native_window_get_brightness(window));
@Native<Bool Function()>()
external bool native_window_is_brightness_supported();
@Native<Bool Function(native_window_t)>()
external bool native_window_is_status_bar_window(int window);
@Native<Bool Function(native_window_t, native_window_shape_t)>()
external bool native_window_set_shape(int window, int shape);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_shaped(int window);
@Native<Bool Function()>()
external bool native_window_is_shape_supported();
@Native<Bool Function(native_window_t, native_window_shape_t)>()
external bool native_window_set_input_shape(int window, int shape);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_input_shaped(int window);
@Native<Bool Function()>()
external bool native_window_is_input_shape_supported();
@Native<Void Function(native_window_t, native_color_t)>()
external void native_window_set_background_color(
  int window,
  native_color_t color,
);
@Native<native_color_t Function(native_window_t)>()
external native_color_t native_window_get_background_color(int window);
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_visible_on_all_workspaces(
  int window,
  bool is_visible_on_all_workspaces,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_visible_on_all_workspaces(int window);
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_visible_on_full_screen(
  int window,
  bool is_visible_on_full_screen,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_visible_on_full_screen(int window);
@Native<Bool Function()>()
external bool native_window_is_visible_on_full_screen_supported();
@Native<Bool Function(native_window_t)>()
external bool native_window_grab_keyboard(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_ungrab_keyboard(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_keyboard_grabbed(int window);
@Native<Bool Function()>()
external bool native_window_is_keyboard_grab_supported();
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_visible_in_taskbar(
  int window,
  bool is_visible_in_taskbar,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_visible_in_taskbar(int window);
@Native<native_window_taskbar_t Function(native_window_t)>()
external int native_window_get_taskbar(int window);
@Native<Bool Function(native_window_t, Bool, Bool)>()
external bool native_window_set_ignore_mouse_events(
  int window,
  bool is_ignore_mouse_events,
  bool forward,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_ignore_mouse_events(int window);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_mouse_move_forwarding_enabled(int window);
@Native<Bool Function()>()
external bool native_window_is_mouse_move_forwarding_supported();
@Native<Void Function(native_window_t, Bool)>()
external void native_window_set_focusable(int window, bool is_focusable);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_focusable(int window);
@Native<Bool Function(native_window_t, native_point_t)>()
external bool native_window_show_system_menu(
  int window,
  native_point_t position,
);
@Native<Bool Function()>()
external bool native_window_is_system_menu_supported();
@Native<Bool Function(native_window_t, native_rectangle_t)>()
external bool native_window_set_maximize_button_bounds(
  int window,
  native_rectangle_t bounds,
);
@Native<native_rectangle_t Function(native_window_t)>()
external native_rectangle_t native_window_get_maximize_button_bounds(
  int window,
);
@Native<Bool Function()>()
external bool native_window_is_maximize_button_bounds_supported();
@Native<Bool Function(native_window_t)>()
external bool native_window_perform_title_bar_double_click(int window);
@Native<Void Function(native_window_t)>()
external void native_window_start_dragging(int window);
@Native<Void Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_start_resizing',
)
external void _native_window_start_resizing(int window, int edge);
void native_window_start_resizing(int window, native_resize_edge_t edge) =>
    _native_window_start_resizing(window, edge.value);
@Native<native_edge_insets_t Function(native_window_t)>()
external native_edge_insets_t native_window_get_safe_area_insets(int window);
@Native<native_edge_insets_t Function(native_window_t)>()
external native_edge_insets_t native_window_get_keyboard_insets(int window);
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_edge_to_edge(int window, bool is_edge_to_edge);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_edge_to_edge(int window);
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_set_system_bar_content_brightness',
)
external bool _native_window_set_system_bar_content_brightness(
  int window,
  int brightness,
);
bool native_window_set_system_bar_content_brightness(
  int window,
  native_brightness_t brightness,
) => _native_window_set_system_bar_content_brightness(window, brightness.value);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_system_bar_content_brightness',
)
external int _native_window_get_system_bar_content_brightness(int window);
native_brightness_t native_window_get_system_bar_content_brightness(
  int window,
) => native_brightness_t.fromValue(
  _native_window_get_system_bar_content_brightness(window),
);
@Native<Bool Function(native_window_t, Bool)>()
external bool native_window_set_keep_screen_on(
  int window,
  bool is_keep_screen_on,
);
@Native<Bool Function(native_window_t)>()
external bool native_window_is_keep_screen_on(int window);
@Native<Bool Function(native_window_t, UnsignedInt)>(
  symbol: 'native_window_set_preferred_orientation',
)
external bool _native_window_set_preferred_orientation(
  int window,
  int orientation,
);
bool native_window_set_preferred_orientation(
  int window,
  native_window_orientation_t orientation,
) => _native_window_set_preferred_orientation(window, orientation.value);
@Native<UnsignedInt Function(native_window_t)>(
  symbol: 'native_window_get_preferred_orientation',
)
external int _native_window_get_preferred_orientation(int window);
native_window_orientation_t native_window_get_preferred_orientation(
  int window,
) => native_window_orientation_t.fromValue(
  _native_window_get_preferred_orientation(window),
);
@Native<Bool Function(native_window_t, Double)>()
external bool native_window_set_screen_luminance(int window, double luminance);
@Native<Double Function(native_window_t)>()
external double native_window_get_screen_luminance(int window);
@Native<Pointer<Void> Function(native_window_t)>()
external Pointer<Void> native_window_get_native_object(int window);
@Native<Void Function(native_window_t)>()
external void native_window_free(int window);
@Native<Void Function(Pointer<native_window_list_t>)>()
external void native_window_list_free(Pointer<native_window_list_t> list);
@Native<Void Function(Pointer<native_window_list_t>)>()
external void native_window_list_release(Pointer<native_window_list_t> list);
@Native<
  native_listener_id_t Function(
    native_window_t,
    native_window_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_add_listener(
  int window,
  native_window_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_window_t,
    native_window_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_add_listener_async(
  int window,
  native_window_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_window_t, native_listener_id_t)>()
external bool native_window_remove_listener(int window, int listener_id);
@Native<Void Function(Pointer<native_web_auth_result_t>)>()
external void native_web_auth_result_free(
  Pointer<native_web_auth_result_t> value,
);
@Native<native_web_auth_session_t Function(Pointer<Char>, Pointer<Char>)>()
external int native_web_auth_session_create(
  Pointer<Char> auth_url,
  Pointer<Char> callback_scheme,
);
@Native<Bool Function()>()
external bool native_web_auth_session_is_supported();
@Native<Bool Function()>()
external bool native_web_auth_session_is_ephemeral_supported();
@Native<Pointer<Char> Function(native_web_auth_session_t)>()
external Pointer<Char> native_web_auth_session_get_auth_url(
  int web_auth_session,
);
@Native<Pointer<Char> Function(native_web_auth_session_t)>()
external Pointer<Char> native_web_auth_session_get_callback_scheme(
  int web_auth_session,
);
@Native<
  Void Function(native_web_auth_session_t, Pointer<Char>, Pointer<Char>)
>()
external void native_web_auth_session_set_callback_https_target(
  int web_auth_session,
  Pointer<Char> host,
  Pointer<Char> path,
);
@Native<Pointer<Char> Function(native_web_auth_session_t)>()
external Pointer<Char> native_web_auth_session_get_callback_https_host(
  int web_auth_session,
);
@Native<Pointer<Char> Function(native_web_auth_session_t)>()
external Pointer<Char> native_web_auth_session_get_callback_https_path(
  int web_auth_session,
);
@Native<Void Function(native_web_auth_session_t, Bool)>()
external void native_web_auth_session_set_prefers_ephemeral(
  int web_auth_session,
  bool is_ephemeral,
);
@Native<Bool Function(native_web_auth_session_t)>()
external bool native_web_auth_session_prefers_ephemeral(int web_auth_session);
@Native<Void Function(native_web_auth_session_t, native_window_t)>()
external void native_web_auth_session_set_parent_window(
  int web_auth_session,
  int window,
);
@Native<native_window_t Function(native_web_auth_session_t)>()
external int native_web_auth_session_get_parent_window(int web_auth_session);
@Native<Bool Function(native_web_auth_session_t)>()
external bool native_web_auth_session_is_active(int web_auth_session);
@Native<
  Bool Function(
    native_web_auth_session_t,
    native_web_auth_session_start_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external bool native_web_auth_session_start(
  int web_auth_session,
  native_web_auth_session_start_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(native_web_auth_session_t)>()
external void native_web_auth_session_cancel(int web_auth_session);
@Native<Void Function(native_web_auth_session_t)>()
external void native_web_auth_session_free(int web_auth_session);
@Native<native_window_t Function(native_window_id_t)>()
external int native_window_manager_get(int id);
@Native<native_window_list_t Function()>()
external native_window_list_t native_window_manager_get_all();
@Native<native_window_t Function()>()
external int native_window_manager_get_current();
@Native<native_window_t Function()>()
external int native_window_manager_get_focused();
@Native<native_window_t Function()>()
external int native_window_manager_get_key_window();
@Native<native_window_t Function()>()
external int native_window_manager_get_main_window();
@Native<native_window_t Function(native_point_t, native_window_id_t)>()
external int native_window_manager_get_window_at_point(
  native_point_t point,
  int excluded_window_id,
);
@Native<
  Void Function(
    native_window_manager_set_will_show_hook_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_window_manager_set_will_show_hook(
  native_window_manager_set_will_show_hook_callback_t hook,
  Pointer<Void> hook_user_data,
  native_release_user_data_t hook_release_user_data,
);
@Native<
  Void Function(
    native_window_manager_set_will_hide_hook_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_window_manager_set_will_hide_hook(
  native_window_manager_set_will_hide_hook_callback_t hook,
  Pointer<Void> hook_user_data,
  native_release_user_data_t hook_release_user_data,
);
@Native<Bool Function()>()
external bool native_window_manager_has_will_show_hook();
@Native<Bool Function()>()
external bool native_window_manager_has_will_hide_hook();
@Native<Void Function(native_window_id_t)>()
external void native_window_manager_handle_will_show(int id);
@Native<Void Function(native_window_id_t)>()
external void native_window_manager_handle_will_hide(int id);
@Native<Bool Function(native_window_id_t)>()
external bool native_window_manager_call_original_show(int id);
@Native<Bool Function(native_window_id_t)>()
external bool native_window_manager_call_original_hide(int id);
@Native<
  native_listener_id_t Function(
    native_window_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_manager_add_listener(
  native_window_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_window_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_manager_add_listener_async(
  native_window_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_window_manager_remove_listener(int listener_id);
@Native<native_window_drag_session_t Function()>()
external int native_window_drag_session_create();
@Native<Bool Function()>()
external bool native_window_drag_session_is_recommended_for_captured_gesture();
@Native<native_rectangle_t Function(native_size_t, Double, UnsignedInt)>(
  symbol: 'native_window_drag_session_get_resize_handle_bounds',
)
external native_rectangle_t
_native_window_drag_session_get_resize_handle_bounds(
  native_size_t size,
  double thickness,
  int edge,
);
native_rectangle_t native_window_drag_session_get_resize_handle_bounds(
  native_size_t size,
  double thickness,
  native_resize_edge_t edge,
) => _native_window_drag_session_get_resize_handle_bounds(
  size,
  thickness,
  edge.value,
);
@Native<Bool Function(native_point_t)>()
external bool native_window_drag_session_has_reached_drag_threshold(
  native_point_t displacement,
);
@Native<
  Bool Function(native_window_drag_session_t, native_window_t, native_point_t)
>()
external bool native_window_drag_session_start(
  int window_drag_session,
  int window,
  native_point_t anchor,
);
@Native<Void Function(native_window_drag_session_t)>()
external void native_window_drag_session_cancel(int window_drag_session);
@Native<Bool Function(native_window_drag_session_t)>()
external bool native_window_drag_session_is_active(int window_drag_session);
@Native<native_window_id_t Function(native_window_drag_session_t)>()
external int native_window_drag_session_get_window_id(int window_drag_session);
@Native<native_point_t Function(native_window_drag_session_t)>()
external native_point_t native_window_drag_session_get_anchor(
  int window_drag_session,
);
@Native<Void Function(native_window_drag_session_t)>()
external void native_window_drag_session_free(int window_drag_session);
@Native<
  native_listener_id_t Function(
    native_window_drag_session_t,
    native_window_drag_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_drag_session_add_listener(
  int window_drag_session,
  native_window_drag_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_window_drag_session_t,
    native_window_drag_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_window_drag_session_add_listener_async(
  int window_drag_session,
  native_window_drag_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_window_drag_session_t, native_listener_id_t)>()
external bool native_window_drag_session_remove_listener(
  int window_drag_session,
  int listener_id,
);
@Native<native_drag_source_t Function()>()
external int native_drag_source_create();
@Native<Bool Function()>()
external bool native_drag_source_is_supported();
@Native<Bool Function()>()
external bool native_drag_source_is_position_supported();
@Native<Bool Function()>()
external bool native_drag_source_is_operation_selection_supported();
@Native<Void Function(native_drag_source_t, native_string_list_t)>()
external void native_drag_source_set_file_paths(
  int drag_source,
  native_string_list_t file_paths,
);
@Native<native_string_list_t Function(native_drag_source_t)>()
external native_string_list_t native_drag_source_get_file_paths(
  int drag_source,
);
@Native<Void Function(native_drag_source_t, Pointer<Char>)>()
external void native_drag_source_set_text(int drag_source, Pointer<Char> text);
@Native<Pointer<Char> Function(native_drag_source_t)>()
external Pointer<Char> native_drag_source_get_text(int drag_source);
@Native<Void Function(native_drag_source_t, native_image_t)>()
external void native_drag_source_set_image(int drag_source, int image);
@Native<native_image_t Function(native_drag_source_t)>()
external int native_drag_source_get_image(int drag_source);
@Native<Void Function(native_drag_source_t, UnsignedInt)>(
  symbol: 'native_drag_source_set_drag_operation',
)
external void _native_drag_source_set_drag_operation(
  int drag_source,
  int operation,
);
void native_drag_source_set_drag_operation(
  int drag_source,
  native_drag_operation_t operation,
) => _native_drag_source_set_drag_operation(drag_source, operation.value);
@Native<UnsignedInt Function(native_drag_source_t)>(
  symbol: 'native_drag_source_get_drag_operation',
)
external int _native_drag_source_get_drag_operation(int drag_source);
native_drag_operation_t native_drag_source_get_drag_operation(
  int drag_source,
) => native_drag_operation_t.fromValue(
  _native_drag_source_get_drag_operation(drag_source),
);
@Native<Bool Function(native_drag_source_t, native_window_t)>()
external bool native_drag_source_start_dragging(int drag_source, int window);
@Native<Bool Function(native_drag_source_t)>()
external bool native_drag_source_is_dragging(int drag_source);
@Native<Void Function(native_drag_source_t)>()
external void native_drag_source_free(int drag_source);
@Native<
  native_listener_id_t Function(
    native_drag_source_t,
    native_drag_source_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_drag_source_add_listener(
  int drag_source,
  native_drag_source_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_drag_source_t,
    native_drag_source_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_drag_source_add_listener_async(
  int drag_source,
  native_drag_source_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_drag_source_t, native_listener_id_t)>()
external bool native_drag_source_remove_listener(
  int drag_source,
  int listener_id,
);
@Native<native_drop_target_t Function(native_window_t)>()
external int native_drop_target_create(int window);
@Native<Bool Function()>()
external bool native_drop_target_is_supported();
@Native<native_window_id_t Function(native_drop_target_t)>()
external int native_drop_target_get_window_id(int drop_target);
@Native<Void Function(native_drop_target_t, UnsignedInt)>(
  symbol: 'native_drop_target_set_drop_operation',
)
external void _native_drop_target_set_drop_operation(
  int drop_target,
  int operation,
);
void native_drop_target_set_drop_operation(
  int drop_target,
  native_drag_operation_t operation,
) => _native_drop_target_set_drop_operation(drop_target, operation.value);
@Native<UnsignedInt Function(native_drop_target_t)>(
  symbol: 'native_drop_target_get_drop_operation',
)
external int _native_drop_target_get_drop_operation(int drop_target);
native_drag_operation_t native_drop_target_get_drop_operation(
  int drop_target,
) => native_drag_operation_t.fromValue(
  _native_drop_target_get_drop_operation(drop_target),
);
@Native<Void Function(native_drop_target_t, Bool)>()
external void native_drop_target_set_enabled(int drop_target, bool is_enabled);
@Native<Bool Function(native_drop_target_t)>()
external bool native_drop_target_is_enabled(int drop_target);
@Native<Bool Function(native_drop_target_t)>()
external bool native_drop_target_is_active(int drop_target);
@Native<Void Function(native_drop_target_t)>()
external void native_drop_target_release_temporary_files(int drop_target);
@Native<Void Function(native_drop_target_t)>()
external void native_drop_target_free(int drop_target);
@Native<
  native_listener_id_t Function(
    native_drop_target_t,
    native_drop_target_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_drop_target_add_listener(
  int drop_target,
  native_drop_target_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_drop_target_t,
    native_drop_target_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_drop_target_add_listener_async(
  int drop_target,
  native_drop_target_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_drop_target_t, native_listener_id_t)>()
external bool native_drop_target_remove_listener(
  int drop_target,
  int listener_id,
);
@Native<Void Function(Pointer<native_popup_layout_result_t>)>()
external void native_popup_layout_result_free(
  Pointer<native_popup_layout_result_t> value,
);
@Native<native_positioning_strategy_t Function(native_point_t)>()
external int native_positioning_strategy_absolute(native_point_t point);
@Native<native_positioning_strategy_t Function()>()
external int native_positioning_strategy_cursor_position();
@Native<
  native_positioning_strategy_t Function(native_rectangle_t, native_point_t)
>()
external int native_positioning_strategy_relative_with_rect_and_offset(
  native_rectangle_t rect,
  native_point_t offset,
);
@Native<
  native_positioning_strategy_t Function(native_window_t, native_point_t)
>()
external int native_positioning_strategy_relative_with_window_and_offset(
  int window,
  native_point_t offset,
);
@Native<
  native_popup_layout_result_t Function(
    native_rectangle_t,
    native_size_t,
    UnsignedInt,
    native_rectangle_t,
    Double,
    Double,
  )
>(symbol: 'native_positioning_strategy_compute_anchored_popup_layout')
external native_popup_layout_result_t
_native_positioning_strategy_compute_anchored_popup_layout(
  native_rectangle_t anchor_screen_rect,
  native_size_t popup_size,
  int preferred_placement,
  native_rectangle_t work_area,
  double margin,
  double gap,
);
native_popup_layout_result_t
native_positioning_strategy_compute_anchored_popup_layout(
  native_rectangle_t anchor_screen_rect,
  native_size_t popup_size,
  native_placement_t preferred_placement,
  native_rectangle_t work_area,
  double margin,
  double gap,
) => _native_positioning_strategy_compute_anchored_popup_layout(
  anchor_screen_rect,
  popup_size,
  preferred_placement.value,
  work_area,
  margin,
  gap,
);
@Native<UnsignedInt Function(native_positioning_strategy_t)>(
  symbol: 'native_positioning_strategy_get_type',
)
external int _native_positioning_strategy_get_type(int positioning_strategy);
native_positioning_strategy_type_t native_positioning_strategy_get_type(
  int positioning_strategy,
) => native_positioning_strategy_type_t.fromValue(
  _native_positioning_strategy_get_type(positioning_strategy),
);
@Native<native_point_t Function(native_positioning_strategy_t)>()
external native_point_t native_positioning_strategy_get_absolute_position(
  int positioning_strategy,
);
@Native<native_rectangle_t Function(native_positioning_strategy_t)>()
external native_rectangle_t native_positioning_strategy_get_relative_rectangle(
  int positioning_strategy,
);
@Native<native_point_t Function(native_positioning_strategy_t)>()
external native_point_t native_positioning_strategy_get_relative_offset(
  int positioning_strategy,
);
@Native<native_window_t Function(native_positioning_strategy_t)>()
external int native_positioning_strategy_get_relative_window(
  int positioning_strategy,
);
@Native<Void Function(native_positioning_strategy_t)>()
external void native_positioning_strategy_free(int positioning_strategy);
@Native<native_menu_item_t Function(Pointer<Char>, UnsignedInt)>(
  symbol: 'native_menu_item_create_with_label_and_type',
)
external int _native_menu_item_create_with_label_and_type(
  Pointer<Char> label,
  int type,
);
int native_menu_item_create_with_label_and_type(
  Pointer<Char> label,
  native_menu_item_type_t type,
) => _native_menu_item_create_with_label_and_type(label, type.value);
@Native<native_menu_item_t Function(Pointer<Void>)>()
external int native_menu_item_create_with_native_item(
  Pointer<Void> native_item,
);
@Native<native_menu_item_id_t Function(native_menu_item_t)>()
external int native_menu_item_get_id(int menu_item);
@Native<UnsignedInt Function(native_menu_item_t)>(
  symbol: 'native_menu_item_get_type',
)
external int _native_menu_item_get_type(int menu_item);
native_menu_item_type_t native_menu_item_get_type(int menu_item) =>
    native_menu_item_type_t.fromValue(_native_menu_item_get_type(menu_item));
@Native<Void Function(native_menu_item_t, Pointer<Char>)>()
external void native_menu_item_set_label(int menu_item, Pointer<Char> label);
@Native<Pointer<Char> Function(native_menu_item_t)>()
external Pointer<Char> native_menu_item_get_label(int menu_item);
@Native<Void Function(native_menu_item_t, native_image_t)>()
external void native_menu_item_set_icon(int menu_item, int image);
@Native<native_image_t Function(native_menu_item_t)>()
external int native_menu_item_get_icon(int menu_item);
@Native<Void Function(native_menu_item_t, Pointer<Char>)>()
external void native_menu_item_set_tooltip(
  int menu_item,
  Pointer<Char> tooltip,
);
@Native<Pointer<Char> Function(native_menu_item_t)>()
external Pointer<Char> native_menu_item_get_tooltip(int menu_item);
@Native<
  Void Function(native_menu_item_t, Pointer<native_keyboard_accelerator_t>)
>()
external void native_menu_item_set_accelerator(
  int menu_item,
  Pointer<native_keyboard_accelerator_t> accelerator,
);
@Native<native_keyboard_accelerator_t Function(native_menu_item_t)>()
external native_keyboard_accelerator_t native_menu_item_get_accelerator(
  int menu_item,
);
@Native<Void Function(native_menu_item_t, Bool)>()
external void native_menu_item_set_enabled(int menu_item, bool enabled);
@Native<Bool Function(native_menu_item_t)>()
external bool native_menu_item_is_enabled(int menu_item);
@Native<Bool Function(native_menu_item_t, UnsignedInt)>(
  symbol: 'native_menu_item_set_role',
)
external bool _native_menu_item_set_role(int menu_item, int role);
bool native_menu_item_set_role(int menu_item, native_menu_item_role_t role) =>
    _native_menu_item_set_role(menu_item, role.value);
@Native<UnsignedInt Function(native_menu_item_t)>(
  symbol: 'native_menu_item_get_role',
)
external int _native_menu_item_get_role(int menu_item);
native_menu_item_role_t native_menu_item_get_role(int menu_item) =>
    native_menu_item_role_t.fromValue(_native_menu_item_get_role(menu_item));
@Native<Void Function(native_menu_item_t, UnsignedInt)>(
  symbol: 'native_menu_item_set_state',
)
external void _native_menu_item_set_state(int menu_item, int state);
void native_menu_item_set_state(
  int menu_item,
  native_menu_item_state_t state,
) => _native_menu_item_set_state(menu_item, state.value);
@Native<UnsignedInt Function(native_menu_item_t)>(
  symbol: 'native_menu_item_get_state',
)
external int _native_menu_item_get_state(int menu_item);
native_menu_item_state_t native_menu_item_get_state(int menu_item) =>
    native_menu_item_state_t.fromValue(_native_menu_item_get_state(menu_item));
@Native<Void Function(native_menu_item_t, Int)>()
external void native_menu_item_set_radio_group(int menu_item, int group_id);
@Native<Int Function(native_menu_item_t)>()
external int native_menu_item_get_radio_group(int menu_item);
@Native<Void Function(native_menu_item_t, native_menu_t)>()
external void native_menu_item_set_submenu(int menu_item, int submenu);
@Native<native_menu_t Function(native_menu_item_t)>()
external int native_menu_item_get_submenu(int menu_item);
@Native<Pointer<Void> Function(native_menu_item_t)>()
external Pointer<Void> native_menu_item_get_native_object(int menu_item);
@Native<Void Function(native_menu_item_t)>()
external void native_menu_item_free(int menu_item);
@Native<Void Function(Pointer<native_menu_item_list_t>)>()
external void native_menu_item_list_free(Pointer<native_menu_item_list_t> list);
@Native<Void Function(Pointer<native_menu_item_list_t>)>()
external void native_menu_item_list_release(
  Pointer<native_menu_item_list_t> list,
);
@Native<
  native_listener_id_t Function(
    native_menu_item_t,
    native_menu_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_menu_item_add_listener(
  int menu_item,
  native_menu_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_menu_item_t,
    native_menu_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_menu_item_add_listener_async(
  int menu_item,
  native_menu_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_menu_item_t, native_listener_id_t)>()
external bool native_menu_item_remove_listener(int menu_item, int listener_id);
@Native<native_menu_t Function()>()
external int native_menu_create();
@Native<native_menu_t Function(Pointer<Void>)>()
external int native_menu_create_with_native_menu(Pointer<Void> native_menu);
@Native<native_menu_id_t Function(native_menu_t)>()
external int native_menu_get_id(int menu);
@Native<Bool Function(native_menu_t, UnsignedInt)>(
  symbol: 'native_menu_set_backend',
)
external bool _native_menu_set_backend(int menu, int backend);
bool native_menu_set_backend(int menu, native_menu_backend_t backend) =>
    _native_menu_set_backend(menu, backend.value);
@Native<UnsignedInt Function(native_menu_t)>(symbol: 'native_menu_get_backend')
external int _native_menu_get_backend(int menu);
native_menu_backend_t native_menu_get_backend(int menu) =>
    native_menu_backend_t.fromValue(_native_menu_get_backend(menu));
@Native<Bool Function(UnsignedInt)>(symbol: 'native_menu_is_backend_supported')
external bool _native_menu_is_backend_supported(int backend);
bool native_menu_is_backend_supported(native_menu_backend_t backend) =>
    _native_menu_is_backend_supported(backend.value);
@Native<Void Function(native_menu_t, native_menu_item_t)>()
external void native_menu_add_item(int menu, int item);
@Native<Void Function(native_menu_t, UnsignedLong, native_menu_item_t)>()
external void native_menu_insert_item(int menu, int index, int item);
@Native<Bool Function(native_menu_t, native_menu_item_t)>()
external bool native_menu_remove_item(int menu, int item);
@Native<Bool Function(native_menu_t, native_menu_item_id_t)>()
external bool native_menu_remove_item_by_id(int menu, int item_id);
@Native<Bool Function(native_menu_t, UnsignedLong)>()
external bool native_menu_remove_item_at(int menu, int index);
@Native<Void Function(native_menu_t)>()
external void native_menu_clear(int menu);
@Native<Void Function(native_menu_t)>()
external void native_menu_add_separator(int menu);
@Native<Void Function(native_menu_t, UnsignedLong)>()
external void native_menu_insert_separator(int menu, int index);
@Native<UnsignedLong Function(native_menu_t)>()
external int native_menu_get_item_count(int menu);
@Native<native_menu_item_t Function(native_menu_t, UnsignedLong)>()
external int native_menu_get_item_at(int menu, int index);
@Native<native_menu_item_t Function(native_menu_t, native_menu_item_id_t)>()
external int native_menu_get_item_by_id(int menu, int item_id);
@Native<native_menu_item_list_t Function(native_menu_t)>()
external native_menu_item_list_t native_menu_get_all_items(int menu);
@Native<
  Bool Function(native_menu_t, native_positioning_strategy_t, UnsignedInt)
>(symbol: 'native_menu_open')
external bool _native_menu_open(int menu, int strategy, int placement);
bool native_menu_open(int menu, int strategy, native_placement_t placement) =>
    _native_menu_open(menu, strategy, placement.value);
@Native<Bool Function(native_menu_t)>()
external bool native_menu_close(int menu);
@Native<Pointer<Void> Function(native_menu_t)>()
external Pointer<Void> native_menu_get_native_object(int menu);
@Native<Void Function(native_menu_t)>()
external void native_menu_free(int menu);
@Native<
  native_listener_id_t Function(
    native_menu_t,
    native_menu_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_menu_add_listener(
  int menu,
  native_menu_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_menu_t,
    native_menu_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_menu_add_listener_async(
  int menu,
  native_menu_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_menu_t, native_listener_id_t)>()
external bool native_menu_remove_listener(int menu, int listener_id);
@Native<native_tray_icon_t Function()>()
external int native_tray_icon_create();
@Native<native_tray_icon_t Function(Pointer<Char>)>()
external int native_tray_icon_create_with_identifier(Pointer<Char> identifier);
@Native<native_tray_icon_t Function(Pointer<Void>)>()
external int native_tray_icon_create_with_tray(Pointer<Void> tray);
@Native<native_tray_icon_id_t Function(native_tray_icon_t)>()
external int native_tray_icon_get_id(int tray_icon);
@Native<Pointer<Char> Function(native_tray_icon_t)>()
external Pointer<Char> native_tray_icon_get_identifier(int tray_icon);
@Native<Void Function(native_tray_icon_t, native_image_t)>()
external void native_tray_icon_set_icon(int tray_icon, int image);
@Native<native_image_t Function(native_tray_icon_t)>()
external int native_tray_icon_get_icon(int tray_icon);
@Native<Void Function(native_tray_icon_t, Bool)>()
external void native_tray_icon_set_icon_template(
  int tray_icon,
  bool is_icon_template,
);
@Native<Bool Function(native_tray_icon_t)>()
external bool native_tray_icon_is_icon_template(int tray_icon);
@Native<Void Function(native_tray_icon_t, native_size_t)>()
external void native_tray_icon_set_icon_size(int tray_icon, native_size_t size);
@Native<native_size_t Function(native_tray_icon_t)>()
external native_size_t native_tray_icon_get_icon_size(int tray_icon);
@Native<Void Function(native_tray_icon_t, UnsignedInt)>(
  symbol: 'native_tray_icon_set_icon_position',
)
external void _native_tray_icon_set_icon_position(int tray_icon, int position);
void native_tray_icon_set_icon_position(
  int tray_icon,
  native_tray_icon_position_t position,
) => _native_tray_icon_set_icon_position(tray_icon, position.value);
@Native<UnsignedInt Function(native_tray_icon_t)>(
  symbol: 'native_tray_icon_get_icon_position',
)
external int _native_tray_icon_get_icon_position(int tray_icon);
native_tray_icon_position_t native_tray_icon_get_icon_position(int tray_icon) =>
    native_tray_icon_position_t.fromValue(
      _native_tray_icon_get_icon_position(tray_icon),
    );
@Native<Void Function(native_tray_icon_t, Pointer<Char>)>()
external void native_tray_icon_set_title(int tray_icon, Pointer<Char> title);
@Native<Pointer<Char> Function(native_tray_icon_t)>()
external Pointer<Char> native_tray_icon_get_title(int tray_icon);
@Native<Void Function(native_tray_icon_t, Pointer<Char>)>()
external void native_tray_icon_set_tooltip(
  int tray_icon,
  Pointer<Char> tooltip,
);
@Native<Pointer<Char> Function(native_tray_icon_t)>()
external Pointer<Char> native_tray_icon_get_tooltip(int tray_icon);
@Native<Void Function(native_tray_icon_t, native_view_t)>()
external void native_tray_icon_set_content_view(int tray_icon, int view);
@Native<native_view_t Function(native_tray_icon_t)>()
external int native_tray_icon_get_content_view(int tray_icon);
@Native<Void Function(native_tray_icon_t, native_menu_t)>()
external void native_tray_icon_set_context_menu(int tray_icon, int menu);
@Native<native_menu_t Function(native_tray_icon_t)>()
external int native_tray_icon_get_context_menu(int tray_icon);
@Native<Void Function(native_tray_icon_t, UnsignedInt)>(
  symbol: 'native_tray_icon_set_context_menu_trigger',
)
external void _native_tray_icon_set_context_menu_trigger(
  int tray_icon,
  int trigger,
);
void native_tray_icon_set_context_menu_trigger(
  int tray_icon,
  native_context_menu_trigger_t trigger,
) => _native_tray_icon_set_context_menu_trigger(tray_icon, trigger.value);
@Native<UnsignedInt Function(native_tray_icon_t)>(
  symbol: 'native_tray_icon_get_context_menu_trigger',
)
external int _native_tray_icon_get_context_menu_trigger(int tray_icon);
native_context_menu_trigger_t native_tray_icon_get_context_menu_trigger(
  int tray_icon,
) => native_context_menu_trigger_t.fromValue(
  _native_tray_icon_get_context_menu_trigger(tray_icon),
);
@Native<Void Function(native_tray_icon_t)>()
external void native_tray_icon_configure_platform_defaults(int tray_icon);
@Native<native_rectangle_t Function(native_tray_icon_t)>()
external native_rectangle_t native_tray_icon_get_bounds(int tray_icon);
@Native<Bool Function(native_tray_icon_t, Bool)>()
external bool native_tray_icon_set_visible(int tray_icon, bool visible);
@Native<Bool Function(native_tray_icon_t)>()
external bool native_tray_icon_is_visible(int tray_icon);
@Native<Bool Function(native_tray_icon_t)>()
external bool native_tray_icon_open_context_menu(int tray_icon);
@Native<Bool Function(native_tray_icon_t)>()
external bool native_tray_icon_close_context_menu(int tray_icon);
@Native<Pointer<Void> Function(native_tray_icon_t)>()
external Pointer<Void> native_tray_icon_get_native_object(int tray_icon);
@Native<Void Function(native_tray_icon_t)>()
external void native_tray_icon_free(int tray_icon);
@Native<Void Function(Pointer<native_tray_icon_list_t>)>()
external void native_tray_icon_list_free(Pointer<native_tray_icon_list_t> list);
@Native<Void Function(Pointer<native_tray_icon_list_t>)>()
external void native_tray_icon_list_release(
  Pointer<native_tray_icon_list_t> list,
);
@Native<
  native_listener_id_t Function(
    native_tray_icon_t,
    native_tray_icon_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_tray_icon_add_listener(
  int tray_icon,
  native_tray_icon_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_tray_icon_t,
    native_tray_icon_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_tray_icon_add_listener_async(
  int tray_icon,
  native_tray_icon_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_tray_icon_t, native_listener_id_t)>()
external bool native_tray_icon_remove_listener(int tray_icon, int listener_id);
@Native<Bool Function()>()
external bool native_tray_manager_is_supported();
@Native<native_tray_icon_t Function(native_tray_icon_id_t)>()
external int native_tray_manager_get(int id);
@Native<native_tray_icon_list_t Function()>()
external native_tray_icon_list_t native_tray_manager_get_all();
@Native<Void Function(Pointer<native_shortcut_options_t>)>()
external void native_shortcut_options_free(
  Pointer<native_shortcut_options_t> value,
);
@Native<
  native_shortcut_t Function(native_shortcut_id_t, native_shortcut_options_t)
>()
external int native_shortcut_create_with_id_and_options(
  int id,
  native_shortcut_options_t options,
);
@Native<
  native_shortcut_t Function(
    native_shortcut_id_t,
    Pointer<Char>,
    native_shortcut_create_with_id_and_accelerator_and_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_shortcut_create_with_id_and_accelerator_and_callback(
  int id,
  Pointer<Char> accelerator,
  native_shortcut_create_with_id_and_accelerator_and_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<native_shortcut_id_t Function(native_shortcut_t)>()
external int native_shortcut_get_id(int shortcut);
@Native<Pointer<Char> Function(native_shortcut_t)>()
external Pointer<Char> native_shortcut_get_accelerator(int shortcut);
@Native<Pointer<Char> Function(native_shortcut_t)>()
external Pointer<Char> native_shortcut_get_registration_key(int shortcut);
@Native<Pointer<Char> Function(native_shortcut_t)>()
external Pointer<Char> native_shortcut_get_trigger_description(int shortcut);
@Native<Pointer<Char> Function(native_shortcut_t)>()
external Pointer<Char> native_shortcut_get_description(int shortcut);
@Native<Void Function(native_shortcut_t, Pointer<Char>)>()
external void native_shortcut_set_description(
  int shortcut,
  Pointer<Char> description,
);
@Native<UnsignedInt Function(native_shortcut_t)>(
  symbol: 'native_shortcut_get_scope',
)
external int _native_shortcut_get_scope(int shortcut);
native_shortcut_scope_t native_shortcut_get_scope(int shortcut) =>
    native_shortcut_scope_t.fromValue(_native_shortcut_get_scope(shortcut));
@Native<Void Function(native_shortcut_t, Bool)>()
external void native_shortcut_set_enabled(int shortcut, bool enabled);
@Native<Bool Function(native_shortcut_t)>()
external bool native_shortcut_is_enabled(int shortcut);
@Native<Void Function(native_shortcut_t)>()
external void native_shortcut_invoke(int shortcut);
@Native<
  Void Function(
    native_shortcut_t,
    native_shortcut_set_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external void native_shortcut_set_callback(
  int shortcut,
  native_shortcut_set_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<Void Function(native_shortcut_t)>()
external void native_shortcut_free(int shortcut);
@Native<Void Function(Pointer<native_shortcut_list_t>)>()
external void native_shortcut_list_free(Pointer<native_shortcut_list_t> list);
@Native<Void Function(Pointer<native_shortcut_list_t>)>()
external void native_shortcut_list_release(
  Pointer<native_shortcut_list_t> list,
);
@Native<Bool Function()>()
external bool native_shortcut_manager_is_supported();
@Native<
  native_shortcut_t Function(
    Pointer<Char>,
    native_shortcut_manager_register_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_shortcut_manager_register_with_accelerator_and_callback(
  Pointer<Char> accelerator,
  native_shortcut_manager_register_callback_t callback,
  Pointer<Void> callback_user_data,
  native_release_user_data_t callback_release_user_data,
);
@Native<native_shortcut_t Function(native_shortcut_options_t)>()
external int native_shortcut_manager_register_with_options(
  native_shortcut_options_t options,
);
@Native<
  native_shortcut_id_t Function(native_shortcut_options_t, Pointer<Char>)
>()
external int native_shortcut_manager_request_registration(
  native_shortcut_options_t options,
  Pointer<Char> registration_key,
);
@Native<Bool Function(native_shortcut_id_t)>()
external bool native_shortcut_manager_cancel_registration(int request_id);
@Native<UnsignedLong Function(Pointer<Char>)>()
external int native_shortcut_manager_cancel_pending_registrations(
  Pointer<Char> registration_key_prefix,
);
@Native<Bool Function(native_shortcut_id_t)>()
external bool native_shortcut_manager_is_registration_pending(int request_id);
@Native<Bool Function(native_shortcut_id_t)>()
external bool native_shortcut_manager_unregister_with_id(int id);
@Native<Bool Function(Pointer<Char>)>()
external bool native_shortcut_manager_unregister_with_accelerator(
  Pointer<Char> accelerator,
);
@Native<Int Function()>()
external int native_shortcut_manager_unregister_all();
@Native<native_shortcut_t Function(native_shortcut_id_t)>()
external int native_shortcut_manager_get_with_id(int id);
@Native<native_shortcut_t Function(Pointer<Char>)>()
external int native_shortcut_manager_get_with_accelerator(
  Pointer<Char> accelerator,
);
@Native<native_shortcut_list_t Function()>()
external native_shortcut_list_t native_shortcut_manager_get_all();
@Native<native_shortcut_list_t Function(UnsignedInt)>(
  symbol: 'native_shortcut_manager_get_by_scope',
)
external native_shortcut_list_t _native_shortcut_manager_get_by_scope(
  int scope,
);
native_shortcut_list_t native_shortcut_manager_get_by_scope(
  native_shortcut_scope_t scope,
) => _native_shortcut_manager_get_by_scope(scope.value);
@Native<Bool Function(Pointer<Char>)>()
external bool native_shortcut_manager_is_available(Pointer<Char> accelerator);
@Native<Bool Function(Pointer<Char>)>()
external bool native_shortcut_manager_is_valid_accelerator(
  Pointer<Char> accelerator,
);
@Native<Void Function(Bool)>()
external void native_shortcut_manager_set_enabled(bool enabled);
@Native<Bool Function()>()
external bool native_shortcut_manager_is_enabled();
@Native<Void Function(native_shortcut_id_t, Pointer<Char>)>()
external void native_shortcut_manager_emit_shortcut_activated(
  int id,
  Pointer<Char> accelerator,
);
@Native<
  native_listener_id_t Function(
    native_shortcut_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_shortcut_manager_add_listener(
  native_shortcut_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_shortcut_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_shortcut_manager_add_listener_async(
  native_shortcut_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_shortcut_manager_remove_listener(int listener_id);
@Native<native_keyboard_monitor_t Function()>()
external int native_keyboard_monitor_create();
@Native<Void Function(native_keyboard_monitor_t)>()
external void native_keyboard_monitor_start(int keyboard_monitor);
@Native<Void Function(native_keyboard_monitor_t)>()
external void native_keyboard_monitor_stop(int keyboard_monitor);
@Native<Bool Function(native_keyboard_monitor_t)>()
external bool native_keyboard_monitor_is_monitoring(int keyboard_monitor);
@Native<Void Function(native_keyboard_monitor_t)>()
external void native_keyboard_monitor_free(int keyboard_monitor);
@Native<
  native_listener_id_t Function(
    native_keyboard_monitor_t,
    native_keyboard_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_keyboard_monitor_add_listener(
  int keyboard_monitor,
  native_keyboard_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_keyboard_monitor_t,
    native_keyboard_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_keyboard_monitor_add_listener_async(
  int keyboard_monitor,
  native_keyboard_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_keyboard_monitor_t, native_listener_id_t)>()
external bool native_keyboard_monitor_remove_listener(
  int keyboard_monitor,
  int listener_id,
);
@Native<Void Function(Pointer<native_application_metadata_t>)>()
external void native_application_metadata_free(
  Pointer<native_application_metadata_t> value,
);
@Native<Void Function(Pointer<native_frontmost_application_t>)>()
external void native_frontmost_application_free(
  Pointer<native_frontmost_application_t> value,
);
@Native<UnsignedLong Function(native_running_application_t)>()
external int native_running_application_get_process_id(int running_application);
@Native<Pointer<Char> Function(native_running_application_t)>()
external Pointer<Char> native_running_application_get_identifier(
  int running_application,
);
@Native<Pointer<Char> Function(native_running_application_t)>()
external Pointer<Char> native_running_application_get_name(
  int running_application,
);
@Native<native_image_t Function(native_running_application_t)>()
external int native_running_application_get_icon(int running_application);
@Native<Bool Function(native_running_application_t)>()
external bool native_running_application_is_frontmost(int running_application);
@Native<Void Function(native_running_application_t)>()
external void native_running_application_free(int running_application);
@Native<Void Function(Pointer<native_running_application_list_t>)>()
external void native_running_application_list_free(
  Pointer<native_running_application_list_t> list,
);
@Native<Void Function(Pointer<native_running_application_list_t>)>()
external void native_running_application_list_release(
  Pointer<native_running_application_list_t> list,
);
@Native<Pointer<Char> Function(Pointer<Char>)>()
external Pointer<Char> native_application_get_environment_value(
  Pointer<Char> name,
);
@Native<Bool Function(Pointer<Char>)>()
external bool native_application_set_identifier(Pointer<Char> identifier);
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_application_get_identifier();
@Native<Int Function()>()
external int native_application_run();
@Native<Int Function(native_window_t)>()
external int native_application_run_with_window(int window);
@Native<Void Function(Int)>()
external void native_application_quit(int exit_code);
@Native<Bool Function()>()
external bool native_application_is_running();
@Native<Bool Function()>()
external bool native_application_is_single_instance();
@Native<Bool Function(Pointer<Char>, native_string_list_t)>()
external bool native_application_request_single_instance_lock(
  Pointer<Char> identifier,
  native_string_list_t arguments,
);
@Native<Bool Function()>()
external bool native_application_has_single_instance_lock();
@Native<Void Function()>()
external void native_application_release_single_instance_lock();
@Native<Bool Function()>()
external bool native_application_show();
@Native<Bool Function()>()
external bool native_application_hide();
@Native<Bool Function()>()
external bool native_application_is_visible();
@Native<Bool Function(Pointer<Char>)>()
external bool native_application_set_icon(Pointer<Char> icon_path);
@Native<Bool Function(native_image_t)>()
external bool native_application_set_icon_image(int image);
@Native<Bool Function()>()
external bool native_application_reset_icon();
@Native<Bool Function(Bool)>()
external bool native_application_set_terminate_after_last_window_closed(
  bool is_enabled,
);
@Native<Bool Function()>()
external bool native_application_should_terminate_after_last_window_closed();
@Native<Bool Function()>()
external bool native_application_is_active();
@Native<UnsignedInt Function()>(
  symbol: 'native_application_get_lifecycle_phase',
)
external int _native_application_get_lifecycle_phase();
native_application_lifecycle_phase_t native_application_get_lifecycle_phase() =>
    native_application_lifecycle_phase_t.fromValue(
      _native_application_get_lifecycle_phase(),
    );
@Native<Bool Function()>()
external bool native_application_deactivate();
@Native<Bool Function(Bool)>()
external bool native_application_set_dock_icon_visible(bool visible);
@Native<Bool Function(Double)>()
external bool native_application_set_progress_bar(double progress);
@Native<Bool Function(Pointer<Char>)>()
external bool native_application_set_badge_label(Pointer<Char> label);
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_application_get_badge_label();
@Native<Bool Function(UnsignedInt)>(symbol: 'native_application_set_brightness')
external bool _native_application_set_brightness(int brightness);
bool native_application_set_brightness(native_brightness_t brightness) =>
    _native_application_set_brightness(brightness.value);
@Native<UnsignedInt Function()>(
  symbol: 'native_application_get_system_brightness',
)
external int _native_application_get_system_brightness();
native_brightness_t native_application_get_system_brightness() =>
    native_brightness_t.fromValue(_native_application_get_system_brightness());
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_application_get_system_locale();
@Native<native_string_list_t Function()>()
external native_string_list_t native_application_get_preferred_languages();
@Native<Bool Function(native_menu_t)>()
external bool native_application_set_menu_bar(int menu);
@Native<native_window_t Function()>()
external int native_application_get_primary_window();
@Native<Void Function(native_window_t)>()
external void native_application_set_primary_window(int window);
@Native<native_window_list_t Function()>()
external native_window_list_t native_application_get_all_windows();
@Native<native_frontmost_application_t Function()>()
external native_frontmost_application_t
native_application_get_frontmost_application();
@Native<native_running_application_list_t Function()>()
external native_running_application_list_t
native_application_get_running_applications();
@Native<native_application_metadata_t Function(Pointer<Char>)>()
external native_application_metadata_t native_application_resolve_app_metadata(
  Pointer<Char> identifier_or_path,
);
@Native<Void Function(UnsignedInt)>(symbol: 'native_application_set_log_level')
external void _native_application_set_log_level(int level);
void native_application_set_log_level(native_log_level_t level) =>
    _native_application_set_log_level(level.value);
@Native<UnsignedInt Function()>(symbol: 'native_application_get_log_level')
external int _native_application_get_log_level();
native_log_level_t native_application_get_log_level() =>
    native_log_level_t.fromValue(_native_application_get_log_level());
@Native<Bool Function(Pointer<Char>)>()
external bool native_application_set_log_file(Pointer<Char> path);
@Native<Pointer<Char> Function()>()
external Pointer<Char> native_application_get_log_file();
@Native<
  native_listener_id_t Function(
    native_application_event_callback_t,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_application_add_listener(
  native_application_event_callback_t callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<
  native_listener_id_t Function(
    native_application_event_callback_t_async,
    Pointer<Void>,
    native_release_user_data_t,
  )
>()
external int native_application_add_listener_async(
  native_application_event_callback_t_async callback,
  Pointer<Void> user_data,
  native_release_user_data_t release_user_data,
);
@Native<Bool Function(native_listener_id_t)>()
external bool native_application_remove_listener(int listener_id);
