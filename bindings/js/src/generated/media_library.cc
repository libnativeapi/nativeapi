// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_media_library_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_media_library_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_media_library_save_image(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_image_t p0 = {}; NATIVEAPI_CHECK(GetHandle(env, args[0], &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_media_library_save_image(p0, p1, +[](const native_media_save_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_media_library_save_image_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_media_library_save_image_file(p0, p1, +[](const native_media_save_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_media_library_save_video_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_media_library_save_video_file(p0, p1, +[](const native_media_save_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterMediaLibrary(napi_env env, napi_value exports) {
  Export(env, exports, "native_media_library_is_supported", Js_native_media_library_is_supported);
  Export(env, exports, "native_media_library_save_image", Js_native_media_library_save_image);
  Export(env, exports, "native_media_library_save_image_file", Js_native_media_library_save_image_file);
  Export(env, exports, "native_media_library_save_video_file", Js_native_media_library_save_video_file);
}

}  // namespace nativeapi_js
