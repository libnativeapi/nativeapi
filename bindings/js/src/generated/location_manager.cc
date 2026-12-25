// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_geo_place_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_geo_place_free(self); });
  return Undefined(env);
}

napi_value Js_native_geo_place_get_name(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_name(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_formatted_address(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_formatted_address(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_country(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_country(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_country_code(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_country_code(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_administrative_area(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_administrative_area(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_locality(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_locality(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_sub_locality(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_sub_locality(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_thoroughfare(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_thoroughfare(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_postal_code(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_postal_code(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geo_place_get_latitude(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_latitude(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_geo_place_get_longitude(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geo_place_get_longitude(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_geocode_session_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_geocode_session_free(self); });
  return Undefined(env);
}

napi_value Js_native_geocode_session_get_status(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geocode_session_get_status(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_geocode_session_get_error_message(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geocode_session_get_error_message(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_geocode_session_get_places(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_geocode_session_get_places(self); });
  Value value = Value::Array();
  if (result.geo_places) {
    for (long i = 0; i < result.count; ++i) {
      value.Push(Value::BigInt(result.geo_places[i]));
    }
  }
  // The handles now belong to JS; free just the array.
  native_geo_place_list_release(&result);
  return value.ToJs(env);
}

napi_value Js_native_location_manager_is_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_location_manager_is_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_location_manager_is_geocoding_supported(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_location_manager_is_geocoding_supported(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_location_manager_is_location_service_enabled(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_location_manager_is_location_service_enabled(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_location_manager_request_single_location(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_location_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  Callback* p1 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], false, &p1));
  auto result = OnMainThread([&] { return native_location_manager_request_single_location(p0, +[](const native_location_query_result_t* arg0, native_event_delivery_t delivery, void* user_data) { if (arg0 == nullptr) { native_event_delivery_complete(delivery, false); return; } Callback::DispatchEvent(user_data, {ToValue((*arg0))}, delivery); }, p1, &Callback::ReleaseUserData); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_location_manager_cancel_single_location(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_location_request_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_location_manager_cancel_single_location(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_location_manager_is_single_location_pending(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_location_request_id_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_location_manager_is_single_location_pending(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_location_manager_start_updating(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  native_location_options_t p0 = {}; NATIVEAPI_CHECK(FromJs(env, args[0], &p0, arena));
  auto result = OnMainThread([&] { return native_location_manager_start_updating(p0); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_location_manager_stop_updating(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  OnMainThread([&] { return native_location_manager_stop_updating(); });
  return Undefined(env);
}

napi_value Js_native_location_manager_is_updating(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_location_manager_is_updating(); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_location_manager_reverse_geocode(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  const char* p2 = {}; NATIVEAPI_CHECK(GetString(env, args[2], arena, &p2));
  Callback* p3 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[3], false, &p3));
  OnMainThread([&] { return native_location_manager_reverse_geocode(p0, p1, p2, +[](native_geocode_session_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::BigInt(arg0)}, delivery); }, p3, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_location_manager_geocode_address(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  const char* p1 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p1));
  Callback* p2 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[2], false, &p2));
  OnMainThread([&] { return native_location_manager_geocode_address(p0, p1, +[](native_geocode_session_t arg0, native_event_delivery_t delivery, void* user_data) { Callback::DispatchEvent(user_data, {Value::BigInt(arg0)}, delivery); }, p2, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_location_manager_add_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  uint64_t self = 0; (void)self;
  Callback* callback = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[0], false, &callback));
  native_listener_id_t id = OnMainThread([&] { return native_location_manager_add_listener_async(+[](const native_location_event_t* event, native_event_delivery_t delivery, void* user_data) { if (event) Callback::DispatchEvent(user_data, {ToValue(*event)}, delivery); else native_event_delivery_complete(delivery, false); }, callback, &Callback::ReleaseUserData); });
  if (id) Callback::AttachRegistration(callback, [self, id] { (void)native_location_manager_remove_listener(id); });
  return Value::Number(static_cast<double>(id)).ToJs(env);
}

napi_value Js_native_location_manager_remove_listener(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_listener_id_t id = 0; NATIVEAPI_CHECK(GetNumber(env, args[0], &id));
  return Value::Bool(OnMainThread([&] { return native_location_manager_remove_listener(id); })).ToJs(env);
}

}  // namespace

void RegisterLocationManager(napi_env env, napi_value exports) {
  Export(env, exports, "native_geo_place_free", Js_native_geo_place_free);
  Export(env, exports, "native_geo_place_get_name", Js_native_geo_place_get_name);
  Export(env, exports, "native_geo_place_get_formatted_address", Js_native_geo_place_get_formatted_address);
  Export(env, exports, "native_geo_place_get_country", Js_native_geo_place_get_country);
  Export(env, exports, "native_geo_place_get_country_code", Js_native_geo_place_get_country_code);
  Export(env, exports, "native_geo_place_get_administrative_area", Js_native_geo_place_get_administrative_area);
  Export(env, exports, "native_geo_place_get_locality", Js_native_geo_place_get_locality);
  Export(env, exports, "native_geo_place_get_sub_locality", Js_native_geo_place_get_sub_locality);
  Export(env, exports, "native_geo_place_get_thoroughfare", Js_native_geo_place_get_thoroughfare);
  Export(env, exports, "native_geo_place_get_postal_code", Js_native_geo_place_get_postal_code);
  Export(env, exports, "native_geo_place_get_latitude", Js_native_geo_place_get_latitude);
  Export(env, exports, "native_geo_place_get_longitude", Js_native_geo_place_get_longitude);
  Export(env, exports, "native_geocode_session_free", Js_native_geocode_session_free);
  Export(env, exports, "native_geocode_session_get_status", Js_native_geocode_session_get_status);
  Export(env, exports, "native_geocode_session_get_error_message", Js_native_geocode_session_get_error_message);
  Export(env, exports, "native_geocode_session_get_places", Js_native_geocode_session_get_places);
  Export(env, exports, "native_location_manager_is_supported", Js_native_location_manager_is_supported);
  Export(env, exports, "native_location_manager_is_geocoding_supported", Js_native_location_manager_is_geocoding_supported);
  Export(env, exports, "native_location_manager_is_location_service_enabled", Js_native_location_manager_is_location_service_enabled);
  Export(env, exports, "native_location_manager_request_single_location", Js_native_location_manager_request_single_location);
  Export(env, exports, "native_location_manager_cancel_single_location", Js_native_location_manager_cancel_single_location);
  Export(env, exports, "native_location_manager_is_single_location_pending", Js_native_location_manager_is_single_location_pending);
  Export(env, exports, "native_location_manager_start_updating", Js_native_location_manager_start_updating);
  Export(env, exports, "native_location_manager_stop_updating", Js_native_location_manager_stop_updating);
  Export(env, exports, "native_location_manager_is_updating", Js_native_location_manager_is_updating);
  Export(env, exports, "native_location_manager_reverse_geocode", Js_native_location_manager_reverse_geocode);
  Export(env, exports, "native_location_manager_geocode_address", Js_native_location_manager_geocode_address);
  Export(env, exports, "native_location_manager_add_listener", Js_native_location_manager_add_listener);
  Export(env, exports, "native_location_manager_remove_listener", Js_native_location_manager_remove_listener);
}

}  // namespace nativeapi_js
