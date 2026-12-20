// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'support.dart';

import 'callbacks.dart';

/// Standard control size tiers for system-aligned UI controls.
///
/// `Regular` is the default neutral tier. Not every operating system defines native metrics for all five tiers; callers can inspect `ControlSizingMetrics::is_native_tier` or `SystemTypography::GetSupportedControlSizes()` to distinguish native OS tiers from scaled fallback tiers.
enum ControlSize {
  /// Standard default control size tier.
  regular(0),

  /// Most compact control size tier (native on macOS).
  mini(1),

  /// Compact control size tier (native on macOS).
  small(2),

  /// Prominent control size tier (native on macOS).
  large(3),

  /// Extra-large control size tier (native on macOS 26+).
  extraLarge(4);

  /// Creates a [ControlSize] with its native integer [value].
  const ControlSize(this.value);

  /// The underlying native integer value.
  final int value;

  /// Returns the [ControlSize] matching [value], falling back to [ControlSize.regular].
  static ControlSize fromValue(int value) => switch (value) {
    0 => ControlSize.regular,
    1 => ControlSize.mini,
    2 => ControlSize.small,
    3 => ControlSize.large,
    4 => ControlSize.extraLarge,
    _ => ControlSize.regular,
  };

  /// The corresponding raw C enum value.
  c.native_control_size_t get raw => c.native_control_size_t.fromValue(value);
}

/// Description of a system preferred font.
///
/// Units and scaling:
/// - `size` is in logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux).
/// - `size` already incorporates the system's user text scaling where applicable. Callers must NOT multiply `size` by `display_scale_factor` or `text_scale_factor` again.
class SystemFontInfo {
  /// Creates a [SystemFontInfo] value.
  const SystemFontInfo({
    required this.familyName,
    required this.size,
    required this.weight,
    required this.italic,
  });

  /// Preferred font family name (empty when unavailable).
  final String? familyName;

  /// Preferred font size in logical points (&gt; 0 when valid).
  final double size;

  /// Numeric font weight in the range 100-900 (400 = Regular).
  final int weight;

  /// Whether italic or oblique slant is active.
  final bool italic;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemFontInfo &&
          other.familyName == familyName &&
          other.size == size &&
          other.weight == weight &&
          other.italic == italic);

  @override
  int get hashCode => Object.hash(familyName, size, weight, italic);

  @override
  String toString() =>
      'SystemFontInfo(familyName: $familyName, size: $size, weight: $weight, italic: $italic)';

  /// Reads a [SystemFontInfo] from its native C form.
  factory SystemFontInfo.fromNative(c.native_system_font_info_t raw) =>
      SystemFontInfo(
        familyName: raw.family_name == ffi.nullptr
            ? null
            : raw.family_name.cast<pkg_ffi.Utf8>().toDartString(),
        size: raw.size,
        weight: raw.weight,
        italic: raw.italic,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_system_font_info_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_system_font_info_t>();
    pointer.ref.family_name = familyName == null
        ? ffi.nullptr
        : familyName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.size = size;
    pointer.ref.weight = weight;
    pointer.ref.italic = italic;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_system_font_info_t> pointer) {
    if (pointer.ref.family_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.family_name);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Recommended font size and height metrics for a control size tier.
///
/// All dimensions are in logical points (pt / DIPs), decoupled from backing pixel density so callers never double-apply display scaling.
///
/// Missing-tier semantics:
/// - On platforms that do not natively define a requested `ControlSize` tier (for example `Mini`, `Small`, `Large`, or `ExtraLarge` on Windows/Linux, or `ExtraLarge` on macOS releases prior to macOS 26), `GetControlSizing()` still returns deterministic scaled values derived from the nearest native tier and sets `is_native_tier = false`.
class ControlSizingMetrics {
  /// Creates a [ControlSizingMetrics] value.
  const ControlSizingMetrics({
    required this.controlSize,
    required this.isNativeTier,
    required this.fontSize,
    required this.standardHeight,
    required this.minHeight,
  });

  /// The control size tier these metrics describe.
  final ControlSize controlSize;

  /// True when the OS natively defines this tier; false when synthesized.
  final bool isNativeTier;

  /// Recommended control label font size in logical points.
  final double fontSize;

  /// Recommended standard single-line control height in logical points.
  final double standardHeight;

  /// Recommended minimum usable control height in logical points.
  final double minHeight;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlSizingMetrics &&
          other.controlSize == controlSize &&
          other.isNativeTier == isNativeTier &&
          other.fontSize == fontSize &&
          other.standardHeight == standardHeight &&
          other.minHeight == minHeight);

  @override
  int get hashCode => Object.hash(
    controlSize,
    isNativeTier,
    fontSize,
    standardHeight,
    minHeight,
  );

  @override
  String toString() =>
      'ControlSizingMetrics(controlSize: $controlSize, isNativeTier: $isNativeTier, fontSize: $fontSize, standardHeight: $standardHeight, minHeight: $minHeight)';

  /// Reads a [ControlSizingMetrics] from its native C form.
  factory ControlSizingMetrics.fromNative(
    c.native_control_sizing_metrics_t raw,
  ) => ControlSizingMetrics(
    controlSize: ControlSize.fromValue(raw.control_sizeAsInt),
    isNativeTier: raw.is_native_tier,
    fontSize: raw.font_size,
    standardHeight: raw.standard_height,
    minHeight: raw.min_height,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_control_sizing_metrics_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_control_sizing_metrics_t>();
    pointer.ref.control_sizeAsInt = controlSize.value;
    pointer.ref.is_native_tier = isNativeTier;
    pointer.ref.font_size = fontSize;
    pointer.ref.standard_height = standardHeight;
    pointer.ref.min_height = minHeight;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_control_sizing_metrics_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Snapshot of the operating system's preferred fonts and scaling factors.
class SystemTypographySnapshot {
  /// Creates a [SystemTypographySnapshot] value.
  const SystemTypographySnapshot({
    required this.valid,
    required this.bodyFont,
    required this.labelFont,
    required this.monospaceFont,
    required this.textScaleFactor,
    required this.displayScaleFactor,
  });

  /// True when system typography was successfully read from the OS.
  final bool valid;

  /// System preferred body / UI font.
  final SystemFontInfo bodyFont;

  /// System preferred label font.
  final SystemFontInfo labelFont;

  /// System preferred monospaced / fixed-pitch font.
  final SystemFontInfo monospaceFont;

  /// User accessibility text scaling multiplier relative to the platform baseline (1.0 = 100%). Informational only: font sizes in this snapshot already reflect user text preferences.
  final double textScaleFactor;

  /// Primary display backing scale factor (e.g., 2.0 on Retina, 1.5 at 150% Windows DPI). Informational only for pixel snapping; do not multiply logical font sizes or control heights by this value.
  final double displayScaleFactor;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemTypographySnapshot &&
          other.valid == valid &&
          other.bodyFont == bodyFont &&
          other.labelFont == labelFont &&
          other.monospaceFont == monospaceFont &&
          other.textScaleFactor == textScaleFactor &&
          other.displayScaleFactor == displayScaleFactor);

  @override
  int get hashCode => Object.hash(
    valid,
    bodyFont,
    labelFont,
    monospaceFont,
    textScaleFactor,
    displayScaleFactor,
  );

  @override
  String toString() =>
      'SystemTypographySnapshot(valid: $valid, bodyFont: $bodyFont, labelFont: $labelFont, monospaceFont: $monospaceFont, textScaleFactor: $textScaleFactor, displayScaleFactor: $displayScaleFactor)';

  /// Reads a [SystemTypographySnapshot] from its native C form.
  factory SystemTypographySnapshot.fromNative(
    c.native_system_typography_snapshot_t raw,
  ) => SystemTypographySnapshot(
    valid: raw.valid,
    bodyFont: SystemFontInfo.fromNative(raw.body_font),
    labelFont: SystemFontInfo.fromNative(raw.label_font),
    monospaceFont: SystemFontInfo.fromNative(raw.monospace_font),
    textScaleFactor: raw.text_scale_factor,
    displayScaleFactor: raw.display_scale_factor,
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_system_typography_snapshot_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_system_typography_snapshot_t>();
    pointer.ref.valid = valid;
    final bodyFontPointer = bodyFont.allocNative();
    pointer.ref.body_font = bodyFontPointer.ref;
    pkg_ffi.calloc.free(bodyFontPointer);
    final labelFontPointer = labelFont.allocNative();
    pointer.ref.label_font = labelFontPointer.ref;
    pkg_ffi.calloc.free(labelFontPointer);
    final monospaceFontPointer = monospaceFont.allocNative();
    pointer.ref.monospace_font = monospaceFontPointer.ref;
    pkg_ffi.calloc.free(monospaceFontPointer);
    pointer.ref.text_scale_factor = textScaleFactor;
    pointer.ref.display_scale_factor = displayScaleFactor;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_system_typography_snapshot_t> pointer,
  ) {
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for system typography change events.
sealed class SystemTypographyEvent {
  /// Creates a [SystemTypographyEvent].
  const SystemTypographyEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static SystemTypographyEvent? fromNative(
    c.native_system_typography_event_t raw,
  ) {
    if (raw.typeAsInt ==
        c
            .native_system_typography_event_type_t
            .NATIVE_SYSTEM_TYPOGRAPHY_EVENT_TYPE_CHANGED
            .value) {
      return SystemTypographyChangedEvent(
        snapshot: SystemTypographySnapshot.fromNative(
          raw.data.changed.snapshot,
        ),
      );
    }
    return null;
  }
}

/// Emitted when system preferred fonts, text scale, or display settings change.
final class SystemTypographyChangedEvent extends SystemTypographyEvent {
  /// Creates a [SystemTypographyChangedEvent].
  const SystemTypographyChangedEvent({required this.snapshot});

  /// Returns the updated system typography snapshot.
  final SystemTypographySnapshot snapshot;
}

/// Singleton providing system preferred fonts, control sizing tiers, and live change notifications.
///
/// Platform data sources:
/// - macOS: AppKit `NSFont` (`systemFontOfSize:`, `labelFontOfSize:`, `monospacedSystemFontOfSize:weight:`, `systemFontSizeForControlSize:`), `NSButton` intrinsic heights per `NSControlSize`, `NSScreen.backingScaleFactor`, and AppKit/Workspace notifications.
/// - Windows: Win32 `SystemParametersInfoW(SPI_GETNONCLIENTMETRICS)`, `GetDpiForSystem()`, Windows Accessibility `TextScaleFactor`, and `WM_SETTINGCHANGE` / `WM_DPICHANGED` / `WM_DISPLAYCHANGE` monitoring.
/// - Linux: GTK `GtkSettings` (`gtk-font-name`, `gtk-xft-dpi`) and Pango font descriptions, with GObject property change signals.
///
/// Example usage:
///
/// ```cpp
/// auto& typography = nativeapi::SystemTypography::GetInstance();
/// if (nativeapi::SystemTypography::IsSupported()) {
///   auto body = typography.GetBodyFont();
///   auto regular = typography.GetControlSizing(nativeapi::ControlSize::Regular);
///   auto listener_id = typography.AddListener<nativeapi::SystemTypographyChangedEvent>(
///       [](const nativeapi::SystemTypographyChangedEvent& event) {
///         auto snap = event.GetSnapshot();
///         (void)snap;
///       });
///   typography.RemoveListener(listener_id);
/// }
/// ```
class SystemTypography {
  const SystemTypography._();

  /// The shared instance backed by the native singleton.
  static const SystemTypography instance = SystemTypography._();

  /// Checks if system typography queries are supported on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - AppKit NSFont & NSControlSize metrics
  /// - Windows: ✅ Fully supported - Win32 NonClientMetrics & Accessibility scale
  /// - Linux: ✅ Fully supported - GTK Settings / Pango defaults
  /// - Android: ❌ Not implemented - Returns false
  /// - iOS: ❌ Not implemented - Returns false
  /// - OpenHarmony: ❌ Not implemented - Returns false
  bool isSupported() {
    return c.native_system_typography_is_supported();
  }

  /// Returns the current cached snapshot of system preferred fonts and scale factors.
  ///
  /// Lazily queries the OS on first call. On unsupported platforms or when querying fails, `snapshot.valid` is `false`.
  SystemTypographySnapshot getSnapshot() {
    final raw = c.native_system_typography_get_snapshot();
    final result = SystemTypographySnapshot.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_system_typography_snapshot_t>();
    rawPointer.ref = raw;
    c.native_system_typography_snapshot_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Returns the system preferred body font.
  ///
  /// Equivalent to `GetSnapshot().body_font`.
  SystemFontInfo getBodyFont() {
    final raw = c.native_system_typography_get_body_font();
    final result = SystemFontInfo.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_system_font_info_t>();
    rawPointer.ref = raw;
    c.native_system_font_info_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Returns font size and height metrics for the requested control size tier.
  ///
  /// Dimensions are in logical points. When a tier is not natively defined by the current OS, `is_native_tier` is `false` and deterministic scaled values are returned. On unsupported platforms, returns zeroed metrics.
  ///
  /// - `size`: Control size tier to query.
  ///
  /// Returns: Control sizing metrics in logical points.
  ControlSizingMetrics getControlSizing(ControlSize size) {
    final raw = c.native_system_typography_get_control_sizing(size.raw);
    return ControlSizingMetrics.fromNative(raw);
  }

  /// Returns the list of control size tiers natively defined by the OS.
  ///
  /// Empty on unsupported platforms.
  List<ControlSize> getSupportedControlSizes() {
    final list = c.native_system_typography_get_supported_control_sizes();
    final items = <ControlSize>[];
    if (list.values != ffi.nullptr) {
      for (var i = 0; i < list.count; i++) {
        items.add(ControlSize.fromValue(list.values[i]));
      }
    }
    final listPointer = pkg_ffi.calloc<c.native_control_size_list_t>();
    listPointer.ref = list;
    c.native_control_size_list_free(listPointer);
    pkg_ffi.calloc.free(listPointer);
    return items;
  }

  /// Re-reads system font and display settings from the OS.
  ///
  /// If any value in the snapshot or control sizing changed since the last query, emits `SystemTypographyChangedEvent` asynchronously to registered listeners. On failure, the previously cached snapshot is preserved.
  ///
  /// Returns: True if the OS query succeeded; false if unsupported or query failed.
  bool refresh() {
    return c.native_system_typography_refresh();
  }

  /// Registers [callback] for every `SystemTypographyEvent` this `SystemTypography` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(
    FutureOr<void> Function(SystemTypographyEvent) callback,
  ) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : SystemTypographyEvent.fromNative(
                      event.cast<c.native_system_typography_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_system_typography_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_system_typography_remove_listener(listenerId);
}
