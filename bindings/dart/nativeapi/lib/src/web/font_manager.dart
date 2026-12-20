// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async';

import 'support.dart';
import 'unsupported.dart';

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
}

/// Base class for font manager events.
sealed class FontManagerEvent {
  /// Creates a [FontManagerEvent].
  const FontManagerEvent();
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
  bool isSupported() => unsupported();

  /// Returns deduplicated, sorted canonical renderable font family names.
  ///
  /// Multiple weights, widths, or italic faces of the same family are collapsed to a single entry. Returns an empty vector if no fonts are enumerable or the backend is unsupported.
  List<String> getFamilies() => unsupported();

  /// Returns a map from canonical renderable family name to localized display name.
  ///
  /// Returns an empty map if no fonts are enumerable or the backend is unsupported.
  Map<String, String> getFamilyDisplayNames() => unsupported();

  /// Returns metadata for a specific font family.
  ///
  /// Matches exact canonical names first, then falls back to case-insensitive matching on canonical and display names. When the family is not installed (or was removed), returns a `FontFamilyInfo` with `is_available == false`.
  ///
  /// - `familyName`: Canonical or display name of the font family.
  ///
  /// Returns: Metadata struct for the family.
  FontFamilyInfo getFamilyInfo(String familyName) => unsupported();

  /// Checks whether a font family is currently available on the system.
  ///
  /// - `familyName`: Canonical or display name of the font family.
  ///
  /// Returns: True if the family is present in the current enumerated list.
  bool hasFamily(String familyName) => unsupported();

  /// Re-enumerates available system font families and updates the cache.
  ///
  /// If any families were installed or removed since the previous enumeration, emits `FontListChangedEvent` asynchronously to registered listeners. On enumeration failure, returns `false` and retains the previous cache.
  ///
  /// Returns: True if enumeration succeeded; false if unsupported or failed.
  bool refresh() => unsupported();

  /// Registers [callback] for every `FontManagerEvent` this `FontManager` emits.
  ListenerId addListener(FutureOr<void> Function(FontManagerEvent) callback) =>
      unsupported();

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) => unsupported();
}
