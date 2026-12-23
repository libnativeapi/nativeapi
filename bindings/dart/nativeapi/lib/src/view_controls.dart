// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'view.dart';

import 'callbacks.dart';

/// Orientation of a visual Separator line.
enum SeparatorOrientation {
  /// Horizontal divider line (default).
  horizontal(0),

  /// Vertical divider line.
  vertical(1);

  /// Creates a [SeparatorOrientation] with its native integer [value].
  const SeparatorOrientation(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [SeparatorOrientation] matching [value], falling back to [SeparatorOrientation.horizontal].
  static SeparatorOrientation fromValue(int value) => switch (value) {
    0 => SeparatorOrientation.horizontal,
    1 => SeparatorOrientation.vertical,
    _ => SeparatorOrientation.horizontal,
  };

  /// The corresponding raw C enum value.
  c.native_separator_orientation_t get raw =>
      c.native_separator_orientation_t.fromValue(value);
}

/// On/off switch control.
///
/// Emits ToggleChangedEvent (and invokes SetChangedHandler() if installed) when toggled by the user. Programmatic SetChecked() updates the state without emitting an event.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit NSSwitch
/// - Windows: ✅ Fully supported - WinUI 3 ToggleSwitch or Win32 auto-checkbox fallback
/// - Linux: ✅ Fully supported - GTK GtkSwitch
/// - Android: ❌ Not applicable - Stores state only
/// - iOS: ❌ Not applicable - Stores state only
/// - OpenHarmony: ❌ Not supported - Stores state only
class Toggle extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Toggle.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Toggle.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a toggle switch.
  ///
  /// - `isChecked`: Initial checked state (false by default).
  ///
  /// Returns `null` if the native side failed.
  static Toggle? create(bool isChecked) {
    final handle = c.native_toggle_create(isChecked);
    if (handle == 0) return null;
    return Toggle.fromHandle(handle);
  }

  /// Sets the toggle's checked state.
  ///
  /// - `value`: true for on, false for off.
  set isChecked(bool value) {
    c.native_toggle_set_checked(nativeHandle, value);
  }

  /// Checks if the toggle is currently on.
  ///
  /// Returns: true when on, false when off.
  bool get isChecked {
    return c.native_toggle_is_checked(nativeHandle);
  }

  /// Sets a callback invoked when the user toggles the switch.
  ///
  /// - `handler`: Callback receiving the new checked state, or std::nullopt to clear.
  void setChangedHandler(void Function(bool)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
          >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
            handler(arg0);
          });
    c.native_toggle_set_changed_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }
}

/// Checkable button with a text label.
///
/// Emits CheckboxChangedEvent (and invokes SetChangedHandler() if installed) when toggled by the user. Programmatic SetChecked() updates the state without emitting an event.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit NSButton (NSButtonTypeSwitch)
/// - Windows: ✅ Fully supported - WinUI 3 CheckBox or Win32 BS_AUTOCHECKBOX
/// - Linux: ✅ Fully supported - GTK GtkCheckButton
/// - Android: ❌ Not applicable - Stores state only
/// - iOS: ❌ Not applicable - Stores state only
/// - OpenHarmony: ❌ Not supported - Stores state only
class Checkbox extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Checkbox.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Checkbox.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a checkbox.
  ///
  /// - `text`: Label text next to the checkbox.
  /// - `isChecked`: Initial checked state (false by default).
  ///
  /// Returns `null` if the native side failed.
  static Checkbox? create(String text, bool isChecked) {
    final textNative = text.toNativeUtf8().cast<ffi.Char>();
    final handle = c.native_checkbox_create(textNative, isChecked);
    pkg_ffi.calloc.free(textNative);
    if (handle == 0) return null;
    return Checkbox.fromHandle(handle);
  }

  /// Sets the checkbox label text.
  ///
  /// - `value`: UTF-8 label text.
  set text(String value) {
    final valueNative = value.toNativeUtf8().cast<ffi.Char>();
    c.native_checkbox_set_text(nativeHandle, valueNative);
    pkg_ffi.calloc.free(valueNative);
  }

  /// Gets the checkbox label text.
  ///
  /// Returns: The current label text.
  String? get text {
    final resultPointer = c.native_checkbox_get_text(nativeHandle);
    if (resultPointer == ffi.nullptr) return null;
    final result = resultPointer.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(resultPointer);
    return result;
  }

  /// Sets the checkbox's checked state.
  ///
  /// - `value`: true for checked, false for unchecked.
  set isChecked(bool value) {
    c.native_checkbox_set_checked(nativeHandle, value);
  }

  /// Checks if the checkbox is currently checked.
  ///
  /// Returns: true when checked, false when unchecked.
  bool get isChecked {
    return c.native_checkbox_is_checked(nativeHandle);
  }

  /// Sets a callback invoked when the user toggles the checkbox.
  ///
  /// - `handler`: Callback receiving the new checked state, or std::nullopt to clear.
  void setChangedHandler(void Function(bool)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.Bool, ffi.Pointer<ffi.Void>)
          >.listener((bool arg0, ffi.Pointer<ffi.Void> _) {
            handler(arg0);
          });
    c.native_checkbox_set_changed_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }
}

/// Continuous or stepped numeric range slider.
///
/// Emits SliderValueChangedEvent (and invokes SetValueChangedHandler() if installed) when adjusted by the user. Programmatic SetValue() clamps to \[GetMinimumValue(), GetMaximumValue()\] without emitting an event.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit NSSlider
/// - Windows: ✅ Fully supported - WinUI 3 Slider or Win32 trackbar control
/// - Linux: ✅ Fully supported - GTK GtkScale
/// - Android: ❌ Not applicable - Stores state only
/// - iOS: ❌ Not applicable - Stores state only
/// - OpenHarmony: ❌ Not supported - Stores state only
class Slider extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Slider.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Slider.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a slider.
  ///
  /// - `minValue`: Minimum range value (0.0 by default).
  /// - `maxValue`: Maximum range value (1.0 by default).
  /// - `value`: Initial value clamped into \[min_value, max_value\].
  ///
  /// Returns `null` if the native side failed.
  static Slider? create(double minValue, double maxValue, double value) {
    final handle = c.native_slider_create(minValue, maxValue, value);
    if (handle == 0) return null;
    return Slider.fromHandle(handle);
  }

  /// Sets the current slider value, clamped to the active range.
  ///
  /// - `value`: Desired numeric value.
  set value(double value) {
    c.native_slider_set_value(nativeHandle, value);
  }

  /// Gets the current slider value.
  ///
  /// Returns: Current numeric value within \[GetMinimumValue(), GetMaximumValue()\].
  double get value {
    return c.native_slider_get_value(nativeHandle);
  }

  /// Sets the slider's minimum and maximum values.
  ///
  /// - `minValue`: Lower bound of the range.
  /// - `maxValue`: Upper bound of the range (if &lt; min_value, clamped to min_value).
  void setRange(double minValue, double maxValue) {
    c.native_slider_set_range(nativeHandle, minValue, maxValue);
  }

  /// Gets the minimum slider value.
  ///
  /// Returns: Lower bound set by SetRange().
  double get minimumValue {
    return c.native_slider_get_minimum_value(nativeHandle);
  }

  /// Gets the maximum slider value.
  ///
  /// Returns: Upper bound set by SetRange().
  double get maximumValue {
    return c.native_slider_get_maximum_value(nativeHandle);
  }

  /// Sets the step increment for discrete snapping.
  ///
  /// - `value`: Step size; values &lt;= 0 disable snapping (continuous).
  set step(double value) {
    c.native_slider_set_step(nativeHandle, value);
  }

  /// Gets the current step increment (0.0 when continuous).
  ///
  /// Returns: Step size &gt;= 0.0.
  double get step {
    return c.native_slider_get_step(nativeHandle);
  }

  /// Sets a callback invoked when the user moves the slider.
  ///
  /// - `handler`: Callback receiving the new value, or std::nullopt to clear.
  void setValueChangedHandler(void Function(double)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.Double, ffi.Pointer<ffi.Void>)
          >.listener((double arg0, ffi.Pointer<ffi.Void> _) {
            handler(arg0);
          });
    c.native_slider_set_value_changed_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }
}

/// Single-selection dropdown picker control.
///
/// Emits PickerSelectionChangedEvent (and invokes SetSelectionChangedHandler() if installed) when the user picks an item. Programmatic SetSelectedIndex() updates selection without emitting an event.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit NSPopUpButton
/// - Windows: ✅ Fully supported - WinUI 3 ComboBox or Win32 CBS_DROPDOWNLIST
/// - Linux: ✅ Fully supported - GTK 4 GtkDropDown / GTK 3 GtkComboBoxText
/// - Android: ❌ Not applicable - Stores state only
/// - iOS: ❌ Not applicable - Stores state only
/// - OpenHarmony: ❌ Not supported - Stores state only
class Picker extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Picker.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Picker.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates an empty picker with no selection (-1).
  ///
  /// Returns `null` if the native side failed.
  static Picker? create() {
    final handle = c.native_picker_create();
    if (handle == 0) return null;
    return Picker.fromHandle(handle);
  }

  /// Replaces the list of selectable item titles.
  ///
  /// - `value`: Ordered UTF-8 item labels.
  set items(List<String> value) {
    final valueItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(value.length);
    for (var i = 0; i < value.length; i++) {
      valueItems[i] = value[i].toNativeUtf8().cast<ffi.Char>();
    }
    final valueList = pkg_ffi.calloc<c.native_string_list_t>();
    valueList.ref.items = valueItems;
    valueList.ref.count = value.length;
    c.native_picker_set_items(nativeHandle, valueList.ref);
    for (var i = 0; i < value.length; i++) {
      pkg_ffi.calloc.free(valueItems[i]);
    }
    pkg_ffi.calloc.free(valueItems);
    pkg_ffi.calloc.free(valueList);
  }

  /// Gets the current item titles.
  ///
  /// Returns: Ordered list of item labels.
  List<String> get items {
    final list = c.native_picker_get_items(nativeHandle);
    final items = <String>[];
    if (list.items != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        final item = list.items[i];
        items.add(
          item == ffi.nullptr ? '' : item.cast<pkg_ffi.Utf8>().toDartString(),
        );
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_string_list_t>();
    listPointer.ref = list;
    c.native_string_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Selects an item by zero-based index, or -1 to clear selection.
  ///
  /// - `value`: Item index in \[0, item_count - 1\], or -1 for no selection.
  set selectedIndex(int value) {
    c.native_picker_set_selected_index(nativeHandle, value);
  }

  /// Gets the currently selected zero-based index.
  ///
  /// Returns: Selected index, or -1 if no item is selected.
  int get selectedIndex {
    return c.native_picker_get_selected_index(nativeHandle);
  }

  /// Sets a callback invoked when the user selects a different item.
  ///
  /// - `handler`: Callback receiving the selected index, or std::nullopt to clear.
  void setSelectionChangedHandler(void Function(int)? handler) {
    final handlerCallable = handler == null
        ? null
        : ffi.NativeCallable<
            ffi.Void Function(ffi.Int, ffi.Pointer<ffi.Void>)
          >.listener((int arg0, ffi.Pointer<ffi.Void> _) {
            handler(arg0);
          });
    c.native_picker_set_selection_changed_handler(
      nativeHandle,
      handlerCallable?.nativeFunction.cast() ?? ffi.nullptr,
      NativeCallbacks.userData(handlerCallable),
      NativeCallbacks.release,
    );
  }
}

/// Determinate or indeterminate linear progress indicator.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit NSProgressIndicator (bar style)
/// - Windows: ✅ Fully supported - WinUI 3 ProgressBar or Win32 PROGRESS_CLASSW
/// - Linux: ✅ Fully supported - GTK GtkProgressBar
/// - Android: ❌ Not applicable - Stores state only
/// - iOS: ❌ Not applicable - Stores state only
/// - OpenHarmony: ❌ Not supported - Stores state only
class ProgressBar extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  ProgressBar.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  ProgressBar.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a linear progress bar.
  ///
  /// - `value`: Initial progress fraction clamped to \[0.0, 1.0\].
  ///
  /// Returns `null` if the native side failed.
  static ProgressBar? create(double value) {
    final handle = c.native_progress_bar_create(value);
    if (handle == 0) return null;
    return ProgressBar.fromHandle(handle);
  }

  /// Sets the progress fraction, clamped to \[0.0, 1.0\].
  ///
  /// - `value`: Progress in \[0.0, 1.0\].
  set value(double value) {
    c.native_progress_bar_set_value(nativeHandle, value);
  }

  /// Gets the current progress fraction in \[0.0, 1.0\].
  ///
  /// Returns: Progress value.
  double get value {
    return c.native_progress_bar_get_value(nativeHandle);
  }

  /// Sets whether the progress bar animates in indeterminate mode.
  ///
  /// - `value`: true for indeterminate, false for determinate.
  set isIndeterminate(bool value) {
    c.native_progress_bar_set_indeterminate(nativeHandle, value);
  }

  /// Checks if the progress bar is in indeterminate mode.
  ///
  /// Returns: true when indeterminate, false when determinate.
  bool get isIndeterminate {
    return c.native_progress_bar_is_indeterminate(nativeHandle);
  }
}

/// Visual divider line separating adjacent content sections.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - AppKit NSBox (NSBoxSeparator)
/// - Windows: ✅ Fully supported - WinUI 3 Border hairline or Win32 STATIC (SS_ETCHEDHORZ / SS_ETCHEDVERT)
/// - Linux: ✅ Fully supported - GTK GtkSeparator
/// - Android: ❌ Not applicable - Stores state only
/// - iOS: ❌ Not applicable - Stores state only
/// - OpenHarmony: ❌ Not supported - Stores state only
class Separator extends View {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Separator.fromHandle(super.nativeHandle) : super.fromHandle();

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Separator.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a separator line.
  ///
  /// - `orientation`: Horizontal or vertical orientation (Horizontal by default).
  ///
  /// Returns `null` if the native side failed.
  static Separator? create(SeparatorOrientation orientation) {
    final handle = c.native_separator_create(orientation.raw);
    if (handle == 0) return null;
    return Separator.fromHandle(handle);
  }

  /// Sets the separator's orientation.
  ///
  /// - `value`: Horizontal or vertical orientation.
  set orientation(SeparatorOrientation value) {
    c.native_separator_set_orientation(nativeHandle, value.raw);
  }

  /// Gets the separator's current orientation.
  ///
  /// Returns: Current orientation.
  SeparatorOrientation get orientation {
    final raw = c.native_separator_get_orientation(nativeHandle);
    return SeparatorOrientation.fromValue(raw.value);
  }
}
