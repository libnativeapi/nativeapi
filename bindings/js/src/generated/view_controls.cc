// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

#include "types.h"

namespace nativeapi_js {
namespace {

napi_value Js_native_toggle_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_toggle_create(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_toggle_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_toggle_free(self); });
  return Undefined(env);
}

napi_value Js_native_toggle_set_checked(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  OnMainThread([&] { return native_toggle_set_checked(self, p0); });
  return Undefined(env);
}

napi_value Js_native_toggle_is_checked(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_toggle_is_checked(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_toggle_set_changed_handler(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], true, &p0));
  OnMainThread([&] { return native_toggle_set_changed_handler(self, p0 ? +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_checkbox_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[0], arena, &p0));
  bool p1 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p1));
  auto result = OnMainThread([&] { return native_checkbox_create(p0, p1); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_checkbox_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_checkbox_free(self); });
  return Undefined(env);
}

napi_value Js_native_checkbox_set_text(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  const char* p0 = {}; NATIVEAPI_CHECK(GetString(env, args[1], arena, &p0));
  OnMainThread([&] { return native_checkbox_set_text(self, p0); });
  return Undefined(env);
}

napi_value Js_native_checkbox_get_text(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_checkbox_get_text(self); });
  Value value = Value::String(result ? result : "");
  free_c_str(result);
  return value.ToJs(env);
}

napi_value Js_native_checkbox_set_checked(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  OnMainThread([&] { return native_checkbox_set_checked(self, p0); });
  return Undefined(env);
}

napi_value Js_native_checkbox_is_checked(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_checkbox_is_checked(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_checkbox_set_changed_handler(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], true, &p0));
  OnMainThread([&] { return native_checkbox_set_changed_handler(self, p0 ? +[](bool arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Bool(arg0)}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_slider_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p1));
  double p2 = {}; NATIVEAPI_CHECK(GetNumber(env, args[2], &p2));
  auto result = OnMainThread([&] { return native_slider_create(p0, p1, p2); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_slider_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_slider_free(self); });
  return Undefined(env);
}

napi_value Js_native_slider_set_value(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_slider_set_value(self, p0); });
  return Undefined(env);
}

napi_value Js_native_slider_get_value(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_slider_get_value(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_slider_set_range(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  double p1 = {}; NATIVEAPI_CHECK(GetNumber(env, args[2], &p1));
  OnMainThread([&] { return native_slider_set_range(self, p0, p1); });
  return Undefined(env);
}

napi_value Js_native_slider_get_minimum_value(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_slider_get_minimum_value(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_slider_get_maximum_value(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_slider_get_maximum_value(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_slider_set_step(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_slider_set_step(self, p0); });
  return Undefined(env);
}

napi_value Js_native_slider_get_step(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_slider_get_step(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_slider_set_value_changed_handler(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], true, &p0));
  OnMainThread([&] { return native_slider_set_value_changed_handler(self, p0 ? +[](double arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Number(static_cast<double>(arg0))}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_picker_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  auto result = OnMainThread([&] { return native_picker_create(); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_picker_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_picker_free(self); });
  return Undefined(env);
}

napi_value Js_native_picker_set_items(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  Arena arena;
  NATIVEAPI_SELF;
  native_string_list_t p0 = {}; NATIVEAPI_CHECK(GetStringList(env, args[1], arena, &p0));
  OnMainThread([&] { return native_picker_set_items(self, p0); });
  return Undefined(env);
}

napi_value Js_native_picker_get_items(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_picker_get_items(self); });
  Value value = CopyStringList(result);
  native_string_list_free(&result);
  return value.ToJs(env);
}

napi_value Js_native_picker_set_selected_index(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  int p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_picker_set_selected_index(self, p0); });
  return Undefined(env);
}

napi_value Js_native_picker_get_selected_index(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_picker_get_selected_index(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_picker_set_selection_changed_handler(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  Callback* p0 = nullptr; NATIVEAPI_CHECK(GetCallback(env, args[1], true, &p0));
  OnMainThread([&] { return native_picker_set_selection_changed_handler(self, p0 ? +[](int arg0, void* user_data) { Callback::Dispatch(user_data, {Value::Number(static_cast<double>(arg0))}); } : nullptr, p0, &Callback::ReleaseUserData); });
  return Undefined(env);
}

napi_value Js_native_progress_bar_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_progress_bar_create(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_progress_bar_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_progress_bar_free(self); });
  return Undefined(env);
}

napi_value Js_native_progress_bar_set_value(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  double p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_progress_bar_set_value(self, p0); });
  return Undefined(env);
}

napi_value Js_native_progress_bar_get_value(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_progress_bar_get_value(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

napi_value Js_native_progress_bar_set_indeterminate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  bool p0 = {}; NATIVEAPI_CHECK(GetBool(env, args[1], &p0));
  OnMainThread([&] { return native_progress_bar_set_indeterminate(self, p0); });
  return Undefined(env);
}

napi_value Js_native_progress_bar_is_indeterminate(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_progress_bar_is_indeterminate(self); });
  return Value::Bool(result).ToJs(env);
}

napi_value Js_native_separator_create(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  native_separator_orientation_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[0], &p0));
  auto result = OnMainThread([&] { return native_separator_create(p0); });
  return Value::BigInt(result).ToJs(env);
}

napi_value Js_native_separator_free(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  OnMainThread([&] { return native_separator_free(self); });
  return Undefined(env);
}

napi_value Js_native_separator_set_orientation(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  native_separator_orientation_t p0 = {}; NATIVEAPI_CHECK(GetNumber(env, args[1], &p0));
  OnMainThread([&] { return native_separator_set_orientation(self, p0); });
  return Undefined(env);
}

napi_value Js_native_separator_get_orientation(napi_env env, napi_callback_info info) {
  NATIVEAPI_ARGS;
  NATIVEAPI_SELF;
  auto result = OnMainThread([&] { return native_separator_get_orientation(self); });
  return Value::Number(static_cast<double>(result)).ToJs(env);
}

}  // namespace

void RegisterViewControls(napi_env env, napi_value exports) {
  Export(env, exports, "native_toggle_create", Js_native_toggle_create);
  Export(env, exports, "native_toggle_free", Js_native_toggle_free);
  Export(env, exports, "native_toggle_set_checked", Js_native_toggle_set_checked);
  Export(env, exports, "native_toggle_is_checked", Js_native_toggle_is_checked);
  Export(env, exports, "native_toggle_set_changed_handler", Js_native_toggle_set_changed_handler);
  Export(env, exports, "native_checkbox_create", Js_native_checkbox_create);
  Export(env, exports, "native_checkbox_free", Js_native_checkbox_free);
  Export(env, exports, "native_checkbox_set_text", Js_native_checkbox_set_text);
  Export(env, exports, "native_checkbox_get_text", Js_native_checkbox_get_text);
  Export(env, exports, "native_checkbox_set_checked", Js_native_checkbox_set_checked);
  Export(env, exports, "native_checkbox_is_checked", Js_native_checkbox_is_checked);
  Export(env, exports, "native_checkbox_set_changed_handler", Js_native_checkbox_set_changed_handler);
  Export(env, exports, "native_slider_create", Js_native_slider_create);
  Export(env, exports, "native_slider_free", Js_native_slider_free);
  Export(env, exports, "native_slider_set_value", Js_native_slider_set_value);
  Export(env, exports, "native_slider_get_value", Js_native_slider_get_value);
  Export(env, exports, "native_slider_set_range", Js_native_slider_set_range);
  Export(env, exports, "native_slider_get_minimum_value", Js_native_slider_get_minimum_value);
  Export(env, exports, "native_slider_get_maximum_value", Js_native_slider_get_maximum_value);
  Export(env, exports, "native_slider_set_step", Js_native_slider_set_step);
  Export(env, exports, "native_slider_get_step", Js_native_slider_get_step);
  Export(env, exports, "native_slider_set_value_changed_handler", Js_native_slider_set_value_changed_handler);
  Export(env, exports, "native_picker_create", Js_native_picker_create);
  Export(env, exports, "native_picker_free", Js_native_picker_free);
  Export(env, exports, "native_picker_set_items", Js_native_picker_set_items);
  Export(env, exports, "native_picker_get_items", Js_native_picker_get_items);
  Export(env, exports, "native_picker_set_selected_index", Js_native_picker_set_selected_index);
  Export(env, exports, "native_picker_get_selected_index", Js_native_picker_get_selected_index);
  Export(env, exports, "native_picker_set_selection_changed_handler", Js_native_picker_set_selection_changed_handler);
  Export(env, exports, "native_progress_bar_create", Js_native_progress_bar_create);
  Export(env, exports, "native_progress_bar_free", Js_native_progress_bar_free);
  Export(env, exports, "native_progress_bar_set_value", Js_native_progress_bar_set_value);
  Export(env, exports, "native_progress_bar_get_value", Js_native_progress_bar_get_value);
  Export(env, exports, "native_progress_bar_set_indeterminate", Js_native_progress_bar_set_indeterminate);
  Export(env, exports, "native_progress_bar_is_indeterminate", Js_native_progress_bar_is_indeterminate);
  Export(env, exports, "native_separator_create", Js_native_separator_create);
  Export(env, exports, "native_separator_free", Js_native_separator_free);
  Export(env, exports, "native_separator_set_orientation", Js_native_separator_set_orientation);
  Export(env, exports, "native_separator_get_orientation", Js_native_separator_get_orientation);
}

}  // namespace nativeapi_js
