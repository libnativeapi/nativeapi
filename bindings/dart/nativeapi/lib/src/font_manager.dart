// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'support.dart';

import 'callbacks.dart';

/// Metadata for a single available font family.
///
/// Relationship between `display_name` and `name`:
/// - `name` is the canonical, renderable font family name accepted by text rendering and measurement APIs (such as `View::MeasureText()`, `View::MeasureFontMetrics()`, and `Label::SetFontFamily()`).
/// - `display_name` is the localized user-facing label intended for UI font pickers. When the platform has no distinct localized name for the current locale, `display_name` equals `name`.
/// - Each family appears once regardless of how many weights, widths, or italic faces are installed for that family.
class FontFamilyInfo {
  /// Creates a [FontFamilyInfo] value.
  const FontFamilyInfo({
    required this.name,
    required this.displayName,
    required this.isMonospace,
    required this.isAvailable,
  });

  /// Canonical renderable family name (empty when unavailable).
  final String? name;

  /// Localized user-facing display name (equals `name` if not localized).
  final String? displayName;

  /// True when the font family is fixed-pitch / monospaced.
  final bool isMonospace;

  /// True when this family is present in the system's current font list.
  final bool isAvailable;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontFamilyInfo &&
          other.name == name &&
          other.displayName == displayName &&
          other.isMonospace == isMonospace &&
          other.isAvailable == isAvailable);

  @override
  int get hashCode => Object.hash(name, displayName, isMonospace, isAvailable);

  @override
  String toString() =>
      'FontFamilyInfo(name: $name, displayName: $displayName, isMonospace: $isMonospace, isAvailable: $isAvailable)';

  /// Reads a [FontFamilyInfo] from its native C form.
  factory FontFamilyInfo.fromNative(c.native_font_family_info_t raw) =>
      FontFamilyInfo(
        name: raw.name == ffi.nullptr
            ? null
            : raw.name.cast<pkg_ffi.Utf8>().toDartString(),
        displayName: raw.display_name == ffi.nullptr
            ? null
            : raw.display_name.cast<pkg_ffi.Utf8>().toDartString(),
        isMonospace: raw.is_monospace,
        isAvailable: raw.is_available,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_font_family_info_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_font_family_info_t>();
    pointer.ref.name = name == null
        ? ffi.nullptr
        : name!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.display_name = displayName == null
        ? ffi.nullptr
        : displayName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.is_monospace = isMonospace;
    pointer.ref.is_available = isAvailable;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_font_family_info_t> pointer) {
    if (pointer.ref.name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.name);
    }
    if (pointer.ref.display_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.display_name);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class for font manager events.
sealed class FontManagerEvent {
  /// Creates a [FontManagerEvent].
  const FontManagerEvent();

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static FontManagerEvent? fromNative(c.native_font_manager_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_font_manager_event_type_t
            .NATIVE_FONT_MANAGER_EVENT_TYPE_FONT_LIST_CHANGED
            .value) {
      return FontListChangedEvent(
        addedFamilies:
            raw.data.font_list_changed.added_families.items == ffi.nullptr
            ? <String>[]
            : [
                for (
                  var i = 0;
                  i < raw.data.font_list_changed.added_families.count;
                  i++
                )
                  raw.data.font_list_changed.added_families.items[i] ==
                          ffi.nullptr
                      ? ''
                      : raw.data.font_list_changed.added_families.items[i]
                            .cast<pkg_ffi.Utf8>()
                            .toDartString(),
              ],
        removedFamilies:
            raw.data.font_list_changed.removed_families.items == ffi.nullptr
            ? <String>[]
            : [
                for (
                  var i = 0;
                  i < raw.data.font_list_changed.removed_families.count;
                  i++
                )
                  raw.data.font_list_changed.removed_families.items[i] ==
                          ffi.nullptr
                      ? ''
                      : raw.data.font_list_changed.removed_families.items[i]
                            .cast<pkg_ffi.Utf8>()
                            .toDartString(),
              ],
      );
    }
    return null;
  }
}

/// Emitted when the set of available system font families changes.
///
/// Carries the canonical renderable family names that were added or removed since the previous snapshot.
final class FontListChangedEvent extends FontManagerEvent {
  /// Creates a [FontListChangedEvent].
  const FontListChangedEvent({
    required this.addedFamilies,
    required this.removedFamilies,
  });

  /// Returns canonical family names newly available since the previous snapshot.
  final List<String> addedFamilies;

  /// Returns canonical family names removed since the previous snapshot.
  final List<String> removedFamilies;
}

/// Singleton for enumerating installed font families and observing font installation and removal.
///
/// Platform data sources:
/// - macOS: CoreText `CTFontManagerCopyAvailableFontFamilyNames()`, AppKit `NSFontManager` localized names and fixed-pitch traits, and `kCTFontManagerRegisteredFontsChangedNotification`.
/// - Windows: DirectWrite `IDWriteFactory::GetSystemFontCollection(..., TRUE)` (canonical en-US + user-locale display names) and `WM_FONTCHANGE` monitoring.
/// - Linux: Pango `pango_font_map_list_families()` and GLib `GFileMonitor` on user/system font directories.
///
/// Failure and empty-list semantics:
/// - On unsupported platforms, `IsSupported()` returns `false`, `GetFamilies()` returns an empty vector, `HasFamily()` returns `false`, `GetFamilyInfo()` returns `is_available = false`, and `Refresh()` returns `false`.
/// - If a previously selected font family is uninstalled, `HasFamily()` returns `false`, `GetFamilyInfo()` returns `is_available = false`, and subscribers receive `FontListChangedEvent` listing it in `GetRemovedFamilies()`.
/// - If a platform enumeration call fails transiently, `Refresh()` returns `false` and preserves the previously cached font list rather than treating the failure as all fonts being removed.
///
/// Example usage:
///
/// ```cpp
/// auto& fonts = nativeapi::FontManager::GetInstance();
/// if (nativeapi::FontManager::IsSupported()) {
///   for (const auto& name : fonts.GetFamilies()) {
///     auto info = fonts.GetFamilyInfo(name);
///     (void)info.display_name;
///   }
///   auto id = fonts.AddListener<nativeapi::FontListChangedEvent>(
///       [](const nativeapi::FontListChangedEvent& event) {
///         (void)event.GetAddedFamilies();
///         (void)event.GetRemovedFamilies();
///       });
///   fonts.Refresh();
///   fonts.RemoveListener(id);
/// }
/// ```
class FontManager {
  const FontManager._();

  /// The shared instance backed by the native singleton.
  static const FontManager instance = FontManager._();

  /// Checks if system font family enumeration is supported on this platform.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreText & AppKit NSFontManager
  /// - Windows: ✅ Fully supported - DirectWrite system font collection & WM_FONTCHANGE
  /// - Linux: ✅ Fully supported - Pango font map & font directory monitoring
  /// - Android: ❌ Not implemented - Returns false
  /// - iOS: ❌ Not implemented - Returns false
  /// - OpenHarmony: ❌ Not implemented - Returns false
  bool isSupported() {
    return c.native_font_manager_is_supported();
  }

  /// Returns deduplicated, sorted canonical renderable font family names.
  ///
  /// Multiple weights, widths, or italic faces of the same family are collapsed to a single entry. Returns an empty vector if no fonts are enumerable or the backend is unsupported.
  List<String> getFamilies() {
    final list = c.native_font_manager_get_families();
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

  /// Returns a map from canonical renderable family name to localized display name.
  ///
  /// Returns an empty map if no fonts are enumerable or the backend is unsupported.
  Map<String, String> getFamilyDisplayNames() {
    final raw = c.native_font_manager_get_family_display_names();
    final entries = <String, String>{};
    for (var i = 0; i < raw.count; i++) {
      final key = raw.keys[i];
      if (key == ffi.nullptr) continue;
      final value = raw.values[i];
      entries[key.cast<pkg_ffi.Utf8>().toDartString()] = value == ffi.nullptr
          ? ''
          : value.cast<pkg_ffi.Utf8>().toDartString();
    }
    final rawPointer = pkg_ffi.calloc<c.native_string_map_t>();
    rawPointer.ref = raw;
    c.native_string_map_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return entries;
  }

  /// Returns metadata for a specific font family.
  ///
  /// Matches exact canonical names first, then falls back to case-insensitive matching on canonical and display names. When the family is not installed (or was removed), returns a `FontFamilyInfo` with `is_available == false`.
  ///
  /// - `familyName`: Canonical or display name of the font family.
  ///
  /// Returns: Metadata struct for the family.
  FontFamilyInfo getFamilyInfo(String familyName) {
    final familyNameNative = familyName.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_font_manager_get_family_info(familyNameNative);
    pkg_ffi.calloc.free(familyNameNative);
    final result = FontFamilyInfo.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_font_family_info_t>();
    rawPointer.ref = raw;
    c.native_font_family_info_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Checks whether a font family is currently available on the system.
  ///
  /// - `familyName`: Canonical or display name of the font family.
  ///
  /// Returns: True if the family is present in the current enumerated list.
  bool hasFamily(String familyName) {
    final familyNameNative = familyName.toNativeUtf8().cast<ffi.Char>();
    final result = c.native_font_manager_has_family(familyNameNative);
    pkg_ffi.calloc.free(familyNameNative);
    return result;
  }

  /// Re-enumerates available system font families and updates the cache.
  ///
  /// If any families were installed or removed since the previous enumeration, emits `FontListChangedEvent` asynchronously to registered listeners. On enumeration failure, returns `false` and retains the previous cache.
  ///
  /// Returns: True if enumeration succeeded; false if unsupported or failed.
  bool refresh() {
    return c.native_font_manager_refresh();
  }

  /// Registers [callback] for every `FontManagerEvent` this `FontManager` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(FontManagerEvent) callback) {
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
                  : FontManagerEvent.fromNative(
                      event.cast<c.native_font_manager_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_font_manager_add_listener_async(
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_font_manager_remove_listener(listenerId);
}
