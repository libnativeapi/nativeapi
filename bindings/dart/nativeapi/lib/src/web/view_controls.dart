// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'view.dart';
import 'unsupported.dart';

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
  static Toggle? create(bool isChecked) => unsupported();

  /// Sets the toggle's checked state.
  ///
  /// - `value`: true for on, false for off.
  set isChecked(bool value) => unsupported();

  /// Checks if the toggle is currently on.
  ///
  /// Returns: true when on, false when off.
  bool get isChecked => unsupported();

  /// Sets a callback invoked when the user toggles the switch.
  ///
  /// - `handler`: Callback receiving the new checked state, or std::nullopt to clear.
  void setChangedHandler(void Function(bool)? handler) => unsupported();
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
  static Checkbox? create(String text, bool isChecked) => unsupported();

  /// Sets the checkbox label text.
  ///
  /// - `value`: UTF-8 label text.
  set text(String value) => unsupported();

  /// Gets the checkbox label text.
  ///
  /// Returns: The current label text.
  String? get text => unsupported();

  /// Sets the checkbox's checked state.
  ///
  /// - `value`: true for checked, false for unchecked.
  set isChecked(bool value) => unsupported();

  /// Checks if the checkbox is currently checked.
  ///
  /// Returns: true when checked, false when unchecked.
  bool get isChecked => unsupported();

  /// Sets a callback invoked when the user toggles the checkbox.
  ///
  /// - `handler`: Callback receiving the new checked state, or std::nullopt to clear.
  void setChangedHandler(void Function(bool)? handler) => unsupported();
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
  static Slider? create(double minValue, double maxValue, double value) =>
      unsupported();

  /// Sets the current slider value, clamped to the active range.
  ///
  /// - `value`: Desired numeric value.
  set value(double value) => unsupported();

  /// Gets the current slider value.
  ///
  /// Returns: Current numeric value within \[GetMinimumValue(), GetMaximumValue()\].
  double get value => unsupported();

  /// Sets the slider's minimum and maximum values.
  ///
  /// - `minValue`: Lower bound of the range.
  /// - `maxValue`: Upper bound of the range (if &lt; min_value, clamped to min_value).
  void setRange(double minValue, double maxValue) => unsupported();

  /// Gets the minimum slider value.
  ///
  /// Returns: Lower bound set by SetRange().
  double get minimumValue => unsupported();

  /// Gets the maximum slider value.
  ///
  /// Returns: Upper bound set by SetRange().
  double get maximumValue => unsupported();

  /// Sets the step increment for discrete snapping.
  ///
  /// - `value`: Step size; values &lt;= 0 disable snapping (continuous).
  set step(double value) => unsupported();

  /// Gets the current step increment (0.0 when continuous).
  ///
  /// Returns: Step size &gt;= 0.0.
  double get step => unsupported();

  /// Sets a callback invoked when the user moves the slider.
  ///
  /// - `handler`: Callback receiving the new value, or std::nullopt to clear.
  void setValueChangedHandler(void Function(double)? handler) => unsupported();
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
  static Picker? create() => unsupported();

  /// Replaces the list of selectable item titles.
  ///
  /// - `value`: Ordered UTF-8 item labels.
  set items(List<String> value) => unsupported();

  /// Gets the current item titles.
  ///
  /// Returns: Ordered list of item labels.
  List<String> get items => unsupported();

  /// Selects an item by zero-based index, or -1 to clear selection.
  ///
  /// - `value`: Item index in \[0, item_count - 1\], or -1 for no selection.
  set selectedIndex(int value) => unsupported();

  /// Gets the currently selected zero-based index.
  ///
  /// Returns: Selected index, or -1 if no item is selected.
  int get selectedIndex => unsupported();

  /// Sets a callback invoked when the user selects a different item.
  ///
  /// - `handler`: Callback receiving the selected index, or std::nullopt to clear.
  void setSelectionChangedHandler(void Function(int)? handler) => unsupported();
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
  static ProgressBar? create(double value) => unsupported();

  /// Sets the progress fraction, clamped to \[0.0, 1.0\].
  ///
  /// - `value`: Progress in \[0.0, 1.0\].
  set value(double value) => unsupported();

  /// Gets the current progress fraction in \[0.0, 1.0\].
  ///
  /// Returns: Progress value.
  double get value => unsupported();

  /// Sets whether the progress bar animates in indeterminate mode.
  ///
  /// - `value`: true for indeterminate, false for determinate.
  set isIndeterminate(bool value) => unsupported();

  /// Checks if the progress bar is in indeterminate mode.
  ///
  /// Returns: true when indeterminate, false when determinate.
  bool get isIndeterminate => unsupported();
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
  static Separator? create(SeparatorOrientation orientation) => unsupported();

  /// Sets the separator's orientation.
  ///
  /// - `value`: Horizontal or vertical orientation.
  set orientation(SeparatorOrientation value) => unsupported();

  /// Gets the separator's current orientation.
  ///
  /// Returns: Current orientation.
  SeparatorOrientation get orientation => unsupported();
}
