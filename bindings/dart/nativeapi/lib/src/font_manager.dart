// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [FontMatchStatus].
extension FontMatchStatusNativeRaw on FontMatchStatus {
  /// The corresponding raw C enum value.
  c.native_font_match_status_t get raw =>
      c.native_font_match_status_t.fromValue(value);
}

/// Raw C enum conversion for [FontFallbackGranularity].
extension FontFallbackGranularityNativeRaw on FontFallbackGranularity {
  /// The corresponding raw C enum value.
  c.native_font_fallback_granularity_t get raw =>
      c.native_font_fallback_granularity_t.fromValue(value);
}

/// Raw C enum conversion for [FontWeightMatchingMode].
extension FontWeightMatchingModeNativeRaw on FontWeightMatchingMode {
  /// The corresponding raw C enum value.
  c.native_font_weight_matching_mode_t get raw =>
      c.native_font_weight_matching_mode_t.fromValue(value);
}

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
        name: NativeFfi.fromCString(raw.name),
        displayName: NativeFfi.fromCString(raw.display_name),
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

/// Request parameters for FontManager::ResolveFont().
///
/// Units and normalization:
/// - `font_size` is in logical points (pt on macOS, DIPs at 96 DPI on Windows, logical pixels on Linux). Values &lt;= 0 or non-finite select the active backend's default system UI font size.
/// - `font_weight` is an OpenType/CSS numeric weight in `[100, 900]` (400 = Regular, 700 = Bold). Values &lt;= 0 default to 400; positive values outside `[100, 900]` are clamped.
/// - `sample_text` is optional UTF-8 text. When non-empty and the backend supports `FontFallbackGranularity::GlyphRun`, the resolver also checks whether any glyphs require a secondary fallback font beyond the primary matched face.
class FontMatchOptions {
  /// Creates a [FontMatchOptions] value.
  const FontMatchOptions({
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.italic,
    required this.sampleText,
  });

  /// Requested font family name. Empty string, `"system-ui"`, or `"sans-serif"` selects the platform UI font; `"monospace"` or `"ui-monospace"` selects the system monospace font; `"serif"` or `"ui-serif"` selects the serif font.
  final String? fontFamily;

  /// Requested font size in logical points; values &lt;= 0 use the backend default.
  final double fontSize;

  /// Requested numeric font weight in `[100, 900]`; values &lt;= 0 default to 400.
  final int fontWeight;

  /// Whether italic or oblique slant is requested.
  final bool italic;

  /// Optional UTF-8 sample text used to inspect per-glyph missing-character fallback.
  final String? sampleText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMatchOptions &&
          other.fontFamily == fontFamily &&
          other.fontSize == fontSize &&
          other.fontWeight == fontWeight &&
          other.italic == italic &&
          other.sampleText == sampleText);

  @override
  int get hashCode =>
      Object.hash(fontFamily, fontSize, fontWeight, italic, sampleText);

  @override
  String toString() =>
      'FontMatchOptions(fontFamily: $fontFamily, fontSize: $fontSize, fontWeight: $fontWeight, italic: $italic, sampleText: $sampleText)';

  /// Reads a [FontMatchOptions] from its native C form.
  factory FontMatchOptions.fromNative(c.native_font_match_options_t raw) =>
      FontMatchOptions(
        fontFamily: NativeFfi.fromCString(raw.font_family),
        fontSize: raw.font_size,
        fontWeight: raw.font_weight,
        italic: raw.italic,
        sampleText: NativeFfi.fromCString(raw.sample_text),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_font_match_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_font_match_options_t>();
    pointer.ref.font_family = fontFamily == null
        ? ffi.nullptr
        : fontFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.font_weight = fontWeight;
    pointer.ref.italic = italic;
    pointer.ref.sample_text = sampleText == null
        ? ffi.nullptr
        : sampleText!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_font_match_options_t> pointer) {
    if (pointer.ref.font_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.font_family);
    }
    if (pointer.ref.sample_text != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.sample_text);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Actual font face, weight, and fallback result returned by FontManager::ResolveFont().
///
/// Unavailable semantics:
/// - When the platform or active backend cannot reliably inspect the resolved font face, `status` is `FontMatchStatus::Unavailable` and `is_available` is `false`. Callers must check `is_available` rather than assuming fallback values.
///
/// Fallback flags:
/// - `is_family_fallback`: true when an explicit (non-empty, non-generic) `requested_family` was not installed and the backend substituted another font family.
/// - `is_weight_approximated`: true when `resolved_weight` differs from `requested_weight`, or synthetic emboldening (`is_synthetic_bold`) was applied because no native face or variable axis matched `requested_weight`.
/// - `is_glyph_fallback`: true when `sample_text` was provided, the backend supports `FontFallbackGranularity::GlyphRun`, and at least one character fell back to a secondary font (`glyph_fallback_families`).
/// - `is_fallback`: true when any of `is_family_fallback`, `is_weight_approximated`, `is_glyph_fallback`, `is_synthetic_bold`, or `is_synthetic_italic` is true.
class FontMatchResult {
  /// Creates a [FontMatchResult] value.
  const FontMatchResult({
    required this.status,
    required this.isAvailable,
    required this.backend,
    required this.requestedFamily,
    required this.resolvedFamily,
    required this.resolvedFace,
    required this.postscriptName,
    required this.fontSize,
    required this.requestedWeight,
    required this.resolvedWeight,
    required this.requestedItalic,
    required this.resolvedItalic,
    required this.isVariableFont,
    required this.isSyntheticBold,
    required this.isSyntheticItalic,
    required this.isFamilyFallback,
    required this.isWeightApproximated,
    required this.isGlyphFallback,
    required this.isFallback,
    required this.fallbackGranularity,
    this.glyphFallbackFamilies = const [],
  });

  /// Whether resolution succeeded natively or is unavailable on this backend.
  final FontMatchStatus status;

  /// Convenience flag equal to `status == FontMatchStatus::Resolved`.
  final bool isAvailable;

  /// Active text backend that performed resolution (e.g. `"CoreText"`, `"DirectWrite/WinUI3"`, `"Win32/GDI"`, `"Pango/GTK4"`, `"Pango/GTK3"`).
  final String? backend;

  /// Original requested font family name (may be empty or a generic alias).
  final String? requestedFamily;

  /// Actual resolved canonical font family name (empty when unavailable).
  final String? resolvedFamily;

  /// Actual resolved font face or style name (e.g. `"Regular"`, `"Semibold"`, `"Bold Italic"`).
  final String? resolvedFace;

  /// Unique PostScript or full face identifier when reliably available (empty otherwise).
  final String? postscriptName;

  /// Effective font size in logical points (&gt; 0 when resolved).
  final double fontSize;

  /// Normalized requested numeric font weight in `[100, 900]`.
  final int requestedWeight;

  /// Actual resolved numeric font weight reported by the native face (0 when unavailable).
  final int resolvedWeight;

  /// Whether italic or oblique slant was requested.
  final bool requestedItalic;

  /// Whether the resolved face is italic or oblique (native or synthesized).
  final bool resolvedItalic;

  /// True when the resolved face is backed by a variable font with a `wght` axis on this backend.
  final bool isVariableFont;

  /// True when the backend applies synthetic emboldening to approximate the requested weight.
  final bool isSyntheticBold;

  /// True when the backend applies synthetic obliquing/slanted rendering for italic.
  final bool isSyntheticItalic;

  /// True when an explicit requested family was missing and substituted by another family.
  final bool isFamilyFallback;

  /// True when the resolved face's native weight differs from `requested_weight` or is synthesized.
  final bool isWeightApproximated;

  /// True when one or more characters in `sample_text` fell back to a secondary font.
  final bool isGlyphFallback;

  /// True when any family substitution, weight approximation, synthesis, or glyph fallback occurred.
  final bool isFallback;

  /// Granularity at which fallback was inspected by this backend.
  final FontFallbackGranularity fallbackGranularity;

  /// Distinct secondary family names used for missing glyphs in `sample_text` (empty if none or unavailable).
  final List<String> glyphFallbackFamilies;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontMatchResult &&
          other.status == status &&
          other.isAvailable == isAvailable &&
          other.backend == backend &&
          other.requestedFamily == requestedFamily &&
          other.resolvedFamily == resolvedFamily &&
          other.resolvedFace == resolvedFace &&
          other.postscriptName == postscriptName &&
          other.fontSize == fontSize &&
          other.requestedWeight == requestedWeight &&
          other.resolvedWeight == resolvedWeight &&
          other.requestedItalic == requestedItalic &&
          other.resolvedItalic == resolvedItalic &&
          other.isVariableFont == isVariableFont &&
          other.isSyntheticBold == isSyntheticBold &&
          other.isSyntheticItalic == isSyntheticItalic &&
          other.isFamilyFallback == isFamilyFallback &&
          other.isWeightApproximated == isWeightApproximated &&
          other.isGlyphFallback == isGlyphFallback &&
          other.isFallback == isFallback &&
          other.fallbackGranularity == fallbackGranularity &&
          _listEquals(other.glyphFallbackFamilies, glyphFallbackFamilies));

  @override
  int get hashCode => Object.hashAll([
    status,
    isAvailable,
    backend,
    requestedFamily,
    resolvedFamily,
    resolvedFace,
    postscriptName,
    fontSize,
    requestedWeight,
    resolvedWeight,
    requestedItalic,
    resolvedItalic,
    isVariableFont,
    isSyntheticBold,
    isSyntheticItalic,
    isFamilyFallback,
    isWeightApproximated,
    isGlyphFallback,
    isFallback,
    fallbackGranularity,
    Object.hashAll(glyphFallbackFamilies),
  ]);

  @override
  String toString() =>
      'FontMatchResult(status: $status, isAvailable: $isAvailable, backend: $backend, requestedFamily: $requestedFamily, resolvedFamily: $resolvedFamily, resolvedFace: $resolvedFace, postscriptName: $postscriptName, fontSize: $fontSize, requestedWeight: $requestedWeight, resolvedWeight: $resolvedWeight, requestedItalic: $requestedItalic, resolvedItalic: $resolvedItalic, isVariableFont: $isVariableFont, isSyntheticBold: $isSyntheticBold, isSyntheticItalic: $isSyntheticItalic, isFamilyFallback: $isFamilyFallback, isWeightApproximated: $isWeightApproximated, isGlyphFallback: $isGlyphFallback, isFallback: $isFallback, fallbackGranularity: $fallbackGranularity, glyphFallbackFamilies: $glyphFallbackFamilies)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Reads a [FontMatchResult] from its native C form.
  factory FontMatchResult.fromNative(c.native_font_match_result_t raw) =>
      FontMatchResult(
        status: FontMatchStatus.fromValue(raw.statusAsInt),
        isAvailable: raw.is_available,
        backend: NativeFfi.fromCString(raw.backend),
        requestedFamily: NativeFfi.fromCString(raw.requested_family),
        resolvedFamily: NativeFfi.fromCString(raw.resolved_family),
        resolvedFace: NativeFfi.fromCString(raw.resolved_face),
        postscriptName: NativeFfi.fromCString(raw.postscript_name),
        fontSize: raw.font_size,
        requestedWeight: raw.requested_weight,
        resolvedWeight: raw.resolved_weight,
        requestedItalic: raw.requested_italic,
        resolvedItalic: raw.resolved_italic,
        isVariableFont: raw.is_variable_font,
        isSyntheticBold: raw.is_synthetic_bold,
        isSyntheticItalic: raw.is_synthetic_italic,
        isFamilyFallback: raw.is_family_fallback,
        isWeightApproximated: raw.is_weight_approximated,
        isGlyphFallback: raw.is_glyph_fallback,
        isFallback: raw.is_fallback,
        fallbackGranularity: FontFallbackGranularity.fromValue(
          raw.fallback_granularityAsInt,
        ),
        glyphFallbackFamilies: NativeFfi.readStringList(
          raw.glyph_fallback_families,
        ),
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_font_match_result_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_font_match_result_t>();
    pointer.ref.statusAsInt = status.value;
    pointer.ref.is_available = isAvailable;
    pointer.ref.backend = backend == null
        ? ffi.nullptr
        : backend!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.requested_family = requestedFamily == null
        ? ffi.nullptr
        : requestedFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.resolved_family = resolvedFamily == null
        ? ffi.nullptr
        : resolvedFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.resolved_face = resolvedFace == null
        ? ffi.nullptr
        : resolvedFace!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.postscript_name = postscriptName == null
        ? ffi.nullptr
        : postscriptName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.font_size = fontSize;
    pointer.ref.requested_weight = requestedWeight;
    pointer.ref.resolved_weight = resolvedWeight;
    pointer.ref.requested_italic = requestedItalic;
    pointer.ref.resolved_italic = resolvedItalic;
    pointer.ref.is_variable_font = isVariableFont;
    pointer.ref.is_synthetic_bold = isSyntheticBold;
    pointer.ref.is_synthetic_italic = isSyntheticItalic;
    pointer.ref.is_family_fallback = isFamilyFallback;
    pointer.ref.is_weight_approximated = isWeightApproximated;
    pointer.ref.is_glyph_fallback = isGlyphFallback;
    pointer.ref.is_fallback = isFallback;
    pointer.ref.fallback_granularityAsInt = fallbackGranularity.value;
    final glyphFallbackFamiliesItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      glyphFallbackFamilies.length,
    );
    for (var i = 0; i < glyphFallbackFamilies.length; ++i) {
      glyphFallbackFamiliesItems[i] = glyphFallbackFamilies[i]
          .toNativeUtf8()
          .cast<ffi.Char>();
    }
    pointer.ref.glyph_fallback_families.items = glyphFallbackFamiliesItems;
    pointer.ref.glyph_fallback_families.count = glyphFallbackFamilies.length;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_font_match_result_t> pointer) {
    if (pointer.ref.backend != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.backend);
    }
    if (pointer.ref.requested_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.requested_family);
    }
    if (pointer.ref.resolved_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.resolved_family);
    }
    if (pointer.ref.resolved_face != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.resolved_face);
    }
    if (pointer.ref.postscript_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.postscript_name);
    }
    for (var i = 0; i < pointer.ref.glyph_fallback_families.count; ++i) {
      pkg_ffi.calloc.free(pointer.ref.glyph_fallback_families.items[i]);
    }
    pkg_ffi.calloc.free(pointer.ref.glyph_fallback_families.items);
    pkg_ffi.calloc.free(pointer);
  }
}

/// Metadata for a single concrete font face within a font family, returned by FontManager::GetFamilyFaceAt().
class FontFaceInfo {
  /// Creates a [FontFaceInfo] value.
  const FontFaceInfo({
    required this.isAvailable,
    required this.familyName,
    required this.faceName,
    required this.postscriptName,
    required this.weight,
    required this.italic,
    required this.isVariable,
    required this.minWeight,
    required this.maxWeight,
  });

  /// True when this face entry is valid and populated from native font data.
  final bool isAvailable;

  /// Canonical font family name this face belongs to.
  final String? familyName;

  /// Face or style name within the family (e.g. `"Light"`, `"Regular"`, `"Semibold Italic"`).
  final String? faceName;

  /// PostScript or unique native face identifier when reliably available (empty otherwise).
  final String? postscriptName;

  /// Native numeric OpenType/CSS weight of this face (typically 100-900; 0 if unknown).
  final int weight;

  /// True when this face is natively italic or oblique.
  final bool italic;

  /// True when this face exposes a variable weight (`wght`) axis on the active backend.
  final bool isVariable;

  /// Minimum weight supported by this face (equals `weight` for static faces).
  final int minWeight;

  /// Maximum weight supported by this face (equals `weight` for static faces).
  final int maxWeight;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontFaceInfo &&
          other.isAvailable == isAvailable &&
          other.familyName == familyName &&
          other.faceName == faceName &&
          other.postscriptName == postscriptName &&
          other.weight == weight &&
          other.italic == italic &&
          other.isVariable == isVariable &&
          other.minWeight == minWeight &&
          other.maxWeight == maxWeight);

  @override
  int get hashCode => Object.hash(
    isAvailable,
    familyName,
    faceName,
    postscriptName,
    weight,
    italic,
    isVariable,
    minWeight,
    maxWeight,
  );

  @override
  String toString() =>
      'FontFaceInfo(isAvailable: $isAvailable, familyName: $familyName, faceName: $faceName, postscriptName: $postscriptName, weight: $weight, italic: $italic, isVariable: $isVariable, minWeight: $minWeight, maxWeight: $maxWeight)';

  /// Reads a [FontFaceInfo] from its native C form.
  factory FontFaceInfo.fromNative(c.native_font_face_info_t raw) =>
      FontFaceInfo(
        isAvailable: raw.is_available,
        familyName: NativeFfi.fromCString(raw.family_name),
        faceName: NativeFfi.fromCString(raw.face_name),
        postscriptName: NativeFfi.fromCString(raw.postscript_name),
        weight: raw.weight,
        italic: raw.italic,
        isVariable: raw.is_variable,
        minWeight: raw.min_weight,
        maxWeight: raw.max_weight,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_font_face_info_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_font_face_info_t>();
    pointer.ref.is_available = isAvailable;
    pointer.ref.family_name = familyName == null
        ? ffi.nullptr
        : familyName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.face_name = faceName == null
        ? ffi.nullptr
        : faceName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.postscript_name = postscriptName == null
        ? ffi.nullptr
        : postscriptName!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.weight = weight;
    pointer.ref.italic = italic;
    pointer.ref.is_variable = isVariable;
    pointer.ref.min_weight = minWeight;
    pointer.ref.max_weight = maxWeight;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_font_face_info_t> pointer) {
    if (pointer.ref.family_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.family_name);
    }
    if (pointer.ref.face_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.face_name);
    }
    if (pointer.ref.postscript_name != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.postscript_name);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Supported weights, variable-font range, and fallback granularity for a font family on the active backend, returned by FontManager::GetFamilyCapabilities().
///
/// Generic aliases (`""`, `"system-ui"`, `"sans-serif"`, `"monospace"`, `"ui-monospace"`, `"serif"`, `"ui-serif"`) resolve to the active backend's concrete system family. Explicit non-generic family names that are not installed return `is_available == false`.
class FontFamilyCapabilities {
  /// Creates a [FontFamilyCapabilities] value.
  const FontFamilyCapabilities({
    required this.isAvailable,
    required this.backend,
    required this.requestedFamily,
    required this.resolvedFamily,
    required this.weightMatchingMode,
    required this.isVariableWeight,
    required this.minWeight,
    required this.maxWeight,
    required this.supportsItalic,
    required this.fallbackGranularity,
    required this.faceCount,
    this.faceNames = const [],
  });

  /// True when the family exists and its capabilities were queried natively.
  final bool isAvailable;

  /// Active backend that reported these capabilities.
  final String? backend;

  /// Original requested font family name.
  final String? requestedFamily;

  /// Resolved canonical font family name (empty when unavailable).
  final String? resolvedFamily;

  /// How this family matches requested weights (discrete faces vs variable axis).
  final FontWeightMatchingMode weightMatchingMode;

  /// True when the family supports a continuous variable weight (`wght`) axis on this backend.
  final bool isVariableWeight;

  /// Minimum natively supported numeric weight (100-900; 0 when unavailable).
  final int minWeight;

  /// Maximum natively supported numeric weight (100-900; 0 when unavailable).
  final int maxWeight;

  /// True when the family has at least one native italic or oblique face.
  final bool supportsItalic;

  /// Granularity at which substitution and missing-glyph fallback are inspected.
  final FontFallbackGranularity fallbackGranularity;

  /// Number of distinct installed faces queryable via FontManager::GetFamilyFaceAt().
  final int faceCount;

  /// Ordered face names corresponding 1:1 with indices `0 .. face_count - 1`.
  final List<String> faceNames;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FontFamilyCapabilities &&
          other.isAvailable == isAvailable &&
          other.backend == backend &&
          other.requestedFamily == requestedFamily &&
          other.resolvedFamily == resolvedFamily &&
          other.weightMatchingMode == weightMatchingMode &&
          other.isVariableWeight == isVariableWeight &&
          other.minWeight == minWeight &&
          other.maxWeight == maxWeight &&
          other.supportsItalic == supportsItalic &&
          other.fallbackGranularity == fallbackGranularity &&
          other.faceCount == faceCount &&
          _listEquals(other.faceNames, faceNames));

  @override
  int get hashCode => Object.hash(
    isAvailable,
    backend,
    requestedFamily,
    resolvedFamily,
    weightMatchingMode,
    isVariableWeight,
    minWeight,
    maxWeight,
    supportsItalic,
    fallbackGranularity,
    faceCount,
    Object.hashAll(faceNames),
  );

  @override
  String toString() =>
      'FontFamilyCapabilities(isAvailable: $isAvailable, backend: $backend, requestedFamily: $requestedFamily, resolvedFamily: $resolvedFamily, weightMatchingMode: $weightMatchingMode, isVariableWeight: $isVariableWeight, minWeight: $minWeight, maxWeight: $maxWeight, supportsItalic: $supportsItalic, fallbackGranularity: $fallbackGranularity, faceCount: $faceCount, faceNames: $faceNames)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Reads a [FontFamilyCapabilities] from its native C form.
  factory FontFamilyCapabilities.fromNative(
    c.native_font_family_capabilities_t raw,
  ) => FontFamilyCapabilities(
    isAvailable: raw.is_available,
    backend: NativeFfi.fromCString(raw.backend),
    requestedFamily: NativeFfi.fromCString(raw.requested_family),
    resolvedFamily: NativeFfi.fromCString(raw.resolved_family),
    weightMatchingMode: FontWeightMatchingMode.fromValue(
      raw.weight_matching_modeAsInt,
    ),
    isVariableWeight: raw.is_variable_weight,
    minWeight: raw.min_weight,
    maxWeight: raw.max_weight,
    supportsItalic: raw.supports_italic,
    fallbackGranularity: FontFallbackGranularity.fromValue(
      raw.fallback_granularityAsInt,
    ),
    faceCount: raw.face_count,
    faceNames: NativeFfi.readStringList(raw.face_names),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_font_family_capabilities_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_font_family_capabilities_t>();
    pointer.ref.is_available = isAvailable;
    pointer.ref.backend = backend == null
        ? ffi.nullptr
        : backend!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.requested_family = requestedFamily == null
        ? ffi.nullptr
        : requestedFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.resolved_family = resolvedFamily == null
        ? ffi.nullptr
        : resolvedFamily!.toNativeUtf8().cast<ffi.Char>();
    pointer.ref.weight_matching_modeAsInt = weightMatchingMode.value;
    pointer.ref.is_variable_weight = isVariableWeight;
    pointer.ref.min_weight = minWeight;
    pointer.ref.max_weight = maxWeight;
    pointer.ref.supports_italic = supportsItalic;
    pointer.ref.fallback_granularityAsInt = fallbackGranularity.value;
    pointer.ref.face_count = faceCount;
    final faceNamesItems = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
      faceNames.length,
    );
    for (var i = 0; i < faceNames.length; ++i) {
      faceNamesItems[i] = faceNames[i].toNativeUtf8().cast<ffi.Char>();
    }
    pointer.ref.face_names.items = faceNamesItems;
    pointer.ref.face_names.count = faceNames.length;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(
    ffi.Pointer<c.native_font_family_capabilities_t> pointer,
  ) {
    if (pointer.ref.backend != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.backend);
    }
    if (pointer.ref.requested_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.requested_family);
    }
    if (pointer.ref.resolved_family != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.resolved_family);
    }
    for (var i = 0; i < pointer.ref.face_names.count; ++i) {
      pkg_ffi.calloc.free(pointer.ref.face_names.items[i]);
    }
    pkg_ffi.calloc.free(pointer.ref.face_names.items);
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
        addedFamilies: NativeFfi.readStringList(
          raw.data.font_list_changed.added_families,
        ),
        removedFamilies: NativeFfi.readStringList(
          raw.data.font_list_changed.removed_families,
        ),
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

/// Singleton for enumerating installed font families, inspecting actual resolved font faces/weights/fallback outcomes, and observing font installation and removal.
///
/// Platform data sources:
/// - macOS: CoreText (`CTFontManagerCopyAvailableFontFamilyNames()`, `CTFontCopyVariationAxes()`, `CTFontCopyTable(kCTFontTableOS2)`, `CTLine` run fallback inspection), AppKit `NSFont` / `NSFontManager`, and `kCTFontManagerRegisteredFontsChangedNotification`.
/// - Windows: DirectWrite (`IDWriteFactory::GetSystemFontCollection(..., TRUE)`, `IDWriteFontFamily::GetFirstMatchingFont()`, `IDWriteFontFace5` variation axes, `IDWriteFontFallback::MapCharacters()`), classic Win32/GDI face realization (`IDWriteGdiInterop::ConvertFontToLOGFONT`, `GetTextFaceW`, `GetOutlineTextMetricsW`) when `ViewBackend::Native` is active, and `WM_FONTCHANGE` monitoring.
/// - Linux: Pango (`pango_font_map_list_families()`, `pango_font_map_load_font()`, `pango_layout_get_iter()` run inspection, optional HarfBuzz `wght` axis inspection) and GLib `GFileMonitor` on user/system font directories.
///
/// Failure and empty-list semantics:
/// - On unsupported platforms, `IsSupported()` and `IsFontMatchingSupported()` return `false`, `GetFamilies()` returns an empty vector, `HasFamily()` returns `false`, `GetFamilyInfo()` returns `is_available = false`, `ResolveFont()` returns `status = FontMatchStatus::Unavailable`, `GetFamilyCapabilities()` and `GetFamilyFaceAt()` return `is_available = false`, and `Refresh()` returns `false`.
/// - If a previously selected font family is uninstalled, `HasFamily()` returns `false`, `GetFamilyInfo()` returns `is_available = false`, and subscribers receive `FontListChangedEvent` listing it in `GetRemovedFamilies()`.
/// - Calling `Refresh()` (or receiving a native font-change notification) clears cached font match, capability, and view text/font metrics caches so subsequent queries observe updated system fonts.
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
///   if (nativeapi::FontManager::IsFontMatchingSupported()) {
///     nativeapi::FontMatchOptions req;
///     req.font_family = "system-ui";
///     req.font_size = 13.0;
///     req.font_weight = 600;
///     req.sample_text = "Hello";
///     auto matched = fonts.ResolveFont(req);
///     auto caps = fonts.GetFamilyCapabilities(req.font_family);
///     (void)matched.resolved_weight;
///     (void)caps.is_variable_weight;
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

  /// Checks if native font face matching and weight capability inspection (`ResolveFont()`, `GetFamilyCapabilities()`, `GetFamilyFaceAt()`) are supported on this platform.
  ///
  /// Returns: True when the platform can reliably report resolved font faces, weights, and fallback status; false when unsupported.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreText / AppKit face, variation axis, and CTLine glyph fallback inspection
  /// - Windows: ✅ Fully supported - DirectWrite (WinUI 3) and DirectWrite + GDI realization (Win32/GDI), with IDWriteFontFallback glyph inspection
  /// - Linux: ✅ Fully supported - Pango font loading, face inspection, and PangoLayout run fallback inspection
  /// - Android: ❌ Not implemented - Returns false; queries return Unavailable
  /// - iOS: ❌ Not implemented - Returns false; queries return Unavailable
  /// - OpenHarmony: ❌ Not implemented - Returns false; queries return Unavailable
  bool isFontMatchingSupported() {
    return c.native_font_manager_is_font_matching_supported();
  }

  /// Returns deduplicated, sorted canonical renderable font family names.
  ///
  /// Multiple weights, widths, or italic faces of the same family are collapsed to a single entry. Returns an empty vector if no fonts are enumerable or the backend is unsupported.
  List<String> getFamilies() {
    final list = c.native_font_manager_get_families();
    return NativeFfi.consumeStringList(list);
  }

  /// Returns a map from canonical renderable family name to localized display name.
  ///
  /// Returns an empty map if no fonts are enumerable or the backend is unsupported.
  Map<String, String> getFamilyDisplayNames() {
    final raw = c.native_font_manager_get_family_display_names();
    return NativeFfi.consumeStringMap(raw);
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

  /// Resolves the actual font family, face, weight, and fallback outcome for a font request using the active backend's native text engine.
  ///
  /// Uses the same font resolution path as `View::MeasureText()`, `View::MeasureFontMetrics()`, and native label rendering on the active backend (for example, DirectWrite on WinUI 3 vs GDI realization on classic Win32/GDI). On unsupported backends or when resolution fails, returns `status == FontMatchStatus::Unavailable` (`is_available == false`).
  ///
  /// - `options`: Requested family, logical size in points, numeric weight (100-900), italic flag, and optional UTF-8 sample text.
  ///
  /// Returns: Resolved face, weight, and fallback details, or an unavailable result when native resolution cannot be performed reliably.
  ///
  /// **Note:** Platform availability:
  /// - macOS: ✅ Fully supported - CoreText / AppKit resolution with CTLine per-glyph fallback inspection
  /// - Windows: ✅ Fully supported - DirectWrite (WinUI 3) or DirectWrite + GDI realization (Win32/GDI) with IDWriteFontFallback inspection
  /// - Linux: ✅ Fully supported - Pango font loading and PangoLayout per-glyph fallback inspection
  /// - Android: ❌ Not implemented - Returns FontMatchStatus::Unavailable
  /// - iOS: ❌ Not implemented - Returns FontMatchStatus::Unavailable
  /// - OpenHarmony: ❌ Not implemented - Returns FontMatchStatus::Unavailable
  FontMatchResult resolveFont(FontMatchOptions options) {
    final optionsPointer = options.allocNative();
    final raw = c.native_font_manager_resolve_font(optionsPointer.ref);
    FontMatchOptions.freeNative(optionsPointer);
    final result = FontMatchResult.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_font_match_result_t>();
    rawPointer.ref = raw;
    c.native_font_match_result_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Queries supported weights, variable-font range, italic support, and fallback granularity for a font family on the active backend.
  ///
  /// Generic aliases (`""`, `"system-ui"`, `"sans-serif"`, `"monospace"`, `"ui-monospace"`, `"serif"`, `"ui-serif"`) resolve to the active backend's concrete system family. Explicit non-generic family names that are not installed return `is_available == false`.
  ///
  /// - `familyName`: Canonical family name, localized display name, or generic alias.
  ///
  /// Returns: Family weight and fallback capabilities (`is_available == false` when the family is missing or the backend is unsupported).
  ///
  /// **See also:** ResolveFont() for platform availability.
  FontFamilyCapabilities getFamilyCapabilities(String familyName) {
    final familyNameNative = familyName.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_font_manager_get_family_capabilities(familyNameNative);
    pkg_ffi.calloc.free(familyNameNative);
    final result = FontFamilyCapabilities.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_font_family_capabilities_t>();
    rawPointer.ref = raw;
    c.native_font_family_capabilities_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Returns detailed metadata for one installed face of a font family.
  ///
  /// Face indices are zero-based in `[0, GetFamilyCapabilities(family_name).face_count)` and ordered by ascending numeric weight, upright before italic, then face name.
  ///
  /// - `familyName`: Canonical family name, localized display name, or generic alias.
  /// - `index`: Zero-based face index within the family.
  ///
  /// Returns: Face metadata with `is_available == false` if the family is missing, `index` is out of range, or the backend is unsupported.
  ///
  /// **See also:** ResolveFont() for platform availability.
  FontFaceInfo getFamilyFaceAt(String familyName, int index) {
    final familyNameNative = familyName.toNativeUtf8().cast<ffi.Char>();
    final raw = c.native_font_manager_get_family_face_at(
      familyNameNative,
      index,
    );
    pkg_ffi.calloc.free(familyNameNative);
    final result = FontFaceInfo.fromNative(raw);
    final rawPointer = pkg_ffi.calloc<c.native_font_face_info_t>();
    rawPointer.ref = raw;
    c.native_font_face_info_free(rawPointer);
    pkg_ffi.calloc.free(rawPointer);
    return result;
  }

  /// Re-enumerates available system font families and invalidates font resolution, capability, and text/font metrics caches.
  ///
  /// If any families were installed or removed since the previous enumeration, emits `FontListChangedEvent` asynchronously to registered listeners. On enumeration failure, returns `false` and retains the previous family cache.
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
