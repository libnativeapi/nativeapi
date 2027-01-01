// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_nfc_tag_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_nfc_tag_free(self); });
  return Undefined(env);
}

napi_value Js_native_nfc_tag_get_identifier_hex(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_nfc_tag_get_identifier_hex(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_nfc_tag_is_writable(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_nfc_tag_is_writable(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_nfc_tag_get_max_capacity_bytes(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_nfc_tag_get_max_capacity_bytes(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_nfc_tag_get_record_count(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_nfc_tag_get_record_count(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_nfc_tag_get_record_at(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  unsigned long p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  auto result = OnMainThread([&] { return native_nfc_tag_get_record_at(self, p0); });
  Value value = ToValue(result);
  native_nfc_ndef_record_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_nfc_tag_write_ndef(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  bool p0_is_array = false; if (napi_is_array(env, args[1], &p0_is_array) != napi_ok || !p0_is_array) { napi_throw_type_error(env, nullptr, "Expected array of NfcNdefRecord"); return nullptr; }
  uint32_t p0_len = 0; NATIVEAPI_CHECK(napi_get_array_length(env, args[1], &p0_len) == napi_ok);
  std::vector<native_nfc_ndef_record_t> p0(p0_len);
  for (uint32_t i = 0; i < p0_len; ++i) { napi_value elem = nullptr; NATIVEAPI_CHECK(napi_get_element(env, args[1], i, &elem) == napi_ok && FromJs(env, elem, &p0[i], arena)); }
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p1));
  OnMainThread([&] { return native_nfc_tag_write_ndef(self, p0.empty() ? nullptr : p0.data(), p0.size(), +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); }, p1, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_nfc_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_nfc_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_nfc_manager_is_ndef_write_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_nfc_manager_is_ndef_write_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_nfc_manager_is_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_nfc_manager_is_enabled(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_nfc_manager_start_tag_session(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  bool p1 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_nfc_manager_start_tag_session(p0, p1); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_nfc_manager_set_session_alert_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  OnMainThread([&] { return native_nfc_manager_set_session_alert_message(p0); });
  return Undefined(env);
}

napi_value Js_native_nfc_manager_stop_tag_session(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_nfc_manager_stop_tag_session(); });
  return Undefined(env);
}

napi_value Js_native_nfc_manager_is_session_active(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_nfc_manager_is_session_active(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_nfc_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_nfc_manager_add_listener_async(+[](const native_nfc_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_nfc_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_nfc_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_nfc_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterNfc(napi_env env, napi_value exports) {
  Export(env, exports, "native_nfc_tag_free", Js_native_nfc_tag_free);
  Export(env, exports, "native_nfc_tag_get_identifier_hex", Js_native_nfc_tag_get_identifier_hex);
  Export(env, exports, "native_nfc_tag_is_writable", Js_native_nfc_tag_is_writable);
  Export(env, exports, "native_nfc_tag_get_max_capacity_bytes", Js_native_nfc_tag_get_max_capacity_bytes);
  Export(env, exports, "native_nfc_tag_get_record_count", Js_native_nfc_tag_get_record_count);
  Export(env, exports, "native_nfc_tag_get_record_at", Js_native_nfc_tag_get_record_at);
  Export(env, exports, "native_nfc_tag_write_ndef", Js_native_nfc_tag_write_ndef);
  Export(env, exports, "native_nfc_manager_is_supported", Js_native_nfc_manager_is_supported);
  Export(env, exports, "native_nfc_manager_is_ndef_write_supported", Js_native_nfc_manager_is_ndef_write_supported);
  Export(env, exports, "native_nfc_manager_is_enabled", Js_native_nfc_manager_is_enabled);
  Export(env, exports, "native_nfc_manager_start_tag_session", Js_native_nfc_manager_start_tag_session);
  Export(env, exports, "native_nfc_manager_set_session_alert_message", Js_native_nfc_manager_set_session_alert_message);
  Export(env, exports, "native_nfc_manager_stop_tag_session", Js_native_nfc_manager_stop_tag_session);
  Export(env, exports, "native_nfc_manager_is_session_active", Js_native_nfc_manager_is_session_active);
  Export(env, exports, "native_nfc_manager_add_listener", Js_native_nfc_manager_add_listener);
  Export(env, exports, "native_nfc_manager_remove_listener", Js_native_nfc_manager_remove_listener);
}

}  // namespace nativeapi_js
