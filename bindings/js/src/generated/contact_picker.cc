// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_picked_contact_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_picked_contact_free(self); });
  return Undefined(env);
}

napi_value Js_native_picked_contact_get_identifier(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_picked_contact_get_identifier(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_picked_contact_get_display_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_picked_contact_get_display_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_picked_contact_get_phone_numbers(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_picked_contact_get_phone_numbers(self); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_picked_contact_get_emails(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_picked_contact_get_emails(self); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_contact_pick_session_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_contact_pick_session_free(self); });
  return Undefined(env);
}

napi_value Js_native_contact_pick_session_get_status(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_contact_pick_session_get_status(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_contact_pick_session_get_error_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_contact_pick_session_get_error_message(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_contact_pick_session_get_contacts(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_contact_pick_session_get_contacts(self); });
  Value value = Value::Array();
  if (result.picked_contacts) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.picked_contacts[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_picked_contact_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_contact_picker_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_contact_picker_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_contact_picker_pick_contacts(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[0], &p0));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  OnMainThread([&] { return native_contact_picker_pick_contacts(p0, +[](native_contact_pick_session_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::BigInt(arg0)}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

}  // namespace

void RegisterContactPicker(napi_env env, napi_value exports) {
  Export(env, exports, "native_picked_contact_free", Js_native_picked_contact_free);
  Export(env, exports, "native_picked_contact_get_identifier", Js_native_picked_contact_get_identifier);
  Export(env, exports, "native_picked_contact_get_display_name", Js_native_picked_contact_get_display_name);
  Export(env, exports, "native_picked_contact_get_phone_numbers", Js_native_picked_contact_get_phone_numbers);
  Export(env, exports, "native_picked_contact_get_emails", Js_native_picked_contact_get_emails);
  Export(env, exports, "native_contact_pick_session_free", Js_native_contact_pick_session_free);
  Export(env, exports, "native_contact_pick_session_get_status", Js_native_contact_pick_session_get_status);
  Export(env, exports, "native_contact_pick_session_get_error_message", Js_native_contact_pick_session_get_error_message);
  Export(env, exports, "native_contact_pick_session_get_contacts", Js_native_contact_pick_session_get_contacts);
  Export(env, exports, "native_contact_picker_is_supported", Js_native_contact_picker_is_supported);
  Export(env, exports, "native_contact_picker_pick_contacts", Js_native_contact_picker_pick_contacts);
}

}  // namespace nativeapi_js
