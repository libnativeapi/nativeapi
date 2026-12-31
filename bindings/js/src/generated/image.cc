// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_image_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_image_free(self); });
  return Undefined(env);
}

napi_value Js_native_image_get_native_object(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_image_get_native_object(self); });
  return Value::BigInt(reinterpret_cast<uintptr_t>(result)).ToJs(env);
}

napi_value Js_native_image_from_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_image_from_file(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_image_from_base64(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_image_from_base64(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_image_from_bytes(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_bytes_view_t p0 = {}; NATIVEAPI_CHECK(GetBytes(env, args[0], arena, &p0));
  auto result = OnMainThread([&] { return native_image_from_bytes(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_image_get_size(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_image_get_size(self); });
  Value value = ToValue(result);
  return value.ToJs(env);
}

napi_value Js_native_image_get_format(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_image_get_format(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_image_to_base64(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_image_to_base64(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_image_to_png_data(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_image_to_png_data(self); });
  Value value = CopyBytes(result);
  free_native_bytes(result);
  return value.ToJs(env);
}

napi_value Js_native_image_make_thumbnail(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  int p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_image_make_thumbnail(self, p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_image_decode_oriented_rgba(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  int p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_image_decode_oriented_rgba(self, p0); });
  Value value = ToValue(result);
  native_image_rgba_buffer_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_image_save_to_file(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  auto result = OnMainThread([&] { return native_image_save_to_file(self, p0); });
  return Value::Bool(result).ToJs(env);
}

}  // namespace

void RegisterImage(napi_env env, napi_value exports) {
  Export(env, exports, "native_image_free", Js_native_image_free);
  Export(env, exports, "native_image_get_native_object", Js_native_image_get_native_object);
  Export(env, exports, "native_image_from_file", Js_native_image_from_file);
  Export(env, exports, "native_image_from_base64", Js_native_image_from_base64);
  Export(env, exports, "native_image_from_bytes", Js_native_image_from_bytes);
  Export(env, exports, "native_image_get_size", Js_native_image_get_size);
  Export(env, exports, "native_image_get_format", Js_native_image_get_format);
  Export(env, exports, "native_image_to_base64", Js_native_image_to_base64);
  Export(env, exports, "native_image_to_png_data", Js_native_image_to_png_data);
  Export(env, exports, "native_image_make_thumbnail", Js_native_image_make_thumbnail);
  Export(env, exports, "native_image_decode_oriented_rgba", Js_native_image_decode_oriented_rgba);
  Export(env, exports, "native_image_save_to_file", Js_native_image_save_to_file);
}

}  // namespace nativeapi_js
