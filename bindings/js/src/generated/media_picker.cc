// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_media_asset_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_media_asset_free(self); });
  return Undefined(env);
}

napi_value Js_native_media_asset_get_media_type(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_media_type(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_media_asset_get_source_uri(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_source_uri(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_media_asset_get_local_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_local_path(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_media_asset_get_file_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_file_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_media_asset_get_mime_type(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_mime_type(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_media_asset_get_byte_size(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_byte_size(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_media_asset_get_pixel_size(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_pixel_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_media_asset_get_duration(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_duration(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_media_asset_get_paired_video_local_path(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_get_paired_video_local_path(self); });
  Value value = Value::String(result);
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_media_asset_load_thumbnail(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  int p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p1));
  OnMainThread([&] { return native_media_asset_load_thumbnail(self, p0, +[](bool arg0, native_image_t arg1, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::Bool(arg0), Value::BigInt(arg1)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_media_asset_release_local_copy(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_asset_release_local_copy(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_pick_session_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_media_pick_session_free(self); });
  return Undefined(env);
}

napi_value Js_native_media_pick_session_get_status(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_pick_session_get_status(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_media_pick_session_get_error_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_pick_session_get_error_message(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_media_pick_session_get_assets(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_media_pick_session_get_assets(self); });
  Value value = Value::Array();
  if (result.media_assets) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.media_assets[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_media_asset_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_media_picker_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_media_picker_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_picker_is_camera_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_media_picker_is_camera_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_picker_pick_media(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_media_pick_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_media_picker_pick_media(p0, +[](native_media_pick_session_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::BigInt(arg0)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_media_picker_capture_from_camera(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_camera_capture_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_media_picker_capture_from_camera(p0, +[](const native_camera_capture_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterMediaPicker(napi_env env, napi_value exports) {
  Export(env, exports, "native_media_asset_free", Js_native_media_asset_free);
  Export(env, exports, "native_media_asset_get_media_type", Js_native_media_asset_get_media_type);
  Export(env, exports, "native_media_asset_get_source_uri", Js_native_media_asset_get_source_uri);
  Export(env, exports, "native_media_asset_get_local_path", Js_native_media_asset_get_local_path);
  Export(env, exports, "native_media_asset_get_file_name", Js_native_media_asset_get_file_name);
  Export(env, exports, "native_media_asset_get_mime_type", Js_native_media_asset_get_mime_type);
  Export(env, exports, "native_media_asset_get_byte_size", Js_native_media_asset_get_byte_size);
  Export(env, exports, "native_media_asset_get_pixel_size", Js_native_media_asset_get_pixel_size);
  Export(env, exports, "native_media_asset_get_duration", Js_native_media_asset_get_duration);
  Export(env, exports, "native_media_asset_get_paired_video_local_path", Js_native_media_asset_get_paired_video_local_path);
  Export(env, exports, "native_media_asset_load_thumbnail", Js_native_media_asset_load_thumbnail);
  Export(env, exports, "native_media_asset_release_local_copy", Js_native_media_asset_release_local_copy);
  Export(env, exports, "native_media_pick_session_free", Js_native_media_pick_session_free);
  Export(env, exports, "native_media_pick_session_get_status", Js_native_media_pick_session_get_status);
  Export(env, exports, "native_media_pick_session_get_error_message", Js_native_media_pick_session_get_error_message);
  Export(env, exports, "native_media_pick_session_get_assets", Js_native_media_pick_session_get_assets);
  Export(env, exports, "native_media_picker_is_supported", Js_native_media_picker_is_supported);
  Export(env, exports, "native_media_picker_is_camera_supported", Js_native_media_picker_is_camera_supported);
  Export(env, exports, "native_media_picker_pick_media", Js_native_media_picker_pick_media);
  Export(env, exports, "native_media_picker_capture_from_camera", Js_native_media_picker_capture_from_camera);
}

}  // namespace nativeapi_js
