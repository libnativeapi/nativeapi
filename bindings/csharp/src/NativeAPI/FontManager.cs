// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum FontMatchStatus
{
    Unavailable = 0,
    Resolved = 1,
}

public enum FontFallbackGranularity
{
    Unavailable = 0,
    Family = 1,
    Face = 2,
    GlyphRun = 3,
}

public enum FontWeightMatchingMode
{
    Unavailable = 0,
    DiscreteFaces = 1,
    VariableAxis = 2,
}

public struct FontFamilyInfo
{
    public string? Name;
    public string? DisplayName;
    public bool IsMonospace;
    public bool IsAvailable;

    public FontFamilyInfo(string? name, string? displayName, bool isMonospace, bool isAvailable)
    {
        Name = name;
        DisplayName = displayName;
        IsMonospace = isMonospace;
        IsAvailable = isAvailable;
    }

    internal static FontFamilyInfo FromRaw(in native_font_family_info_t raw)
    {
        return new FontFamilyInfo(Marshal.PtrToStringUTF8(raw.name), Marshal.PtrToStringUTF8(raw.display_name), raw.is_monospace != 0, raw.is_available != 0);
    }

    internal native_font_family_info_t ToRaw()
    {
        var raw = new native_font_family_info_t();
        raw.name = Marshal.StringToCoTaskMemUTF8(Name);
        raw.display_name = Marshal.StringToCoTaskMemUTF8(DisplayName);
        raw.is_monospace = (byte)(IsMonospace ? 1 : 0);
        raw.is_available = (byte)(IsAvailable ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_font_family_info_t raw)
    {
        Marshal.FreeCoTaskMem(raw.name);
        raw.name = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.display_name);
        raw.display_name = IntPtr.Zero;
    }
}

public struct FontMatchOptions
{
    public string? FontFamily;
    public double FontSize;
    public int FontWeight;
    public bool Italic;
    public string? SampleText;

    public FontMatchOptions(string? fontFamily, double fontSize, int fontWeight, bool italic, string? sampleText)
    {
        FontFamily = fontFamily;
        FontSize = fontSize;
        FontWeight = fontWeight;
        Italic = italic;
        SampleText = sampleText;
    }

    internal static FontMatchOptions FromRaw(in native_font_match_options_t raw)
    {
        return new FontMatchOptions(Marshal.PtrToStringUTF8(raw.font_family), raw.font_size, raw.font_weight, raw.italic != 0, Marshal.PtrToStringUTF8(raw.sample_text));
    }

    internal native_font_match_options_t ToRaw()
    {
        var raw = new native_font_match_options_t();
        raw.font_family = Marshal.StringToCoTaskMemUTF8(FontFamily);
        raw.font_size = FontSize;
        raw.font_weight = FontWeight;
        raw.italic = (byte)(Italic ? 1 : 0);
        raw.sample_text = Marshal.StringToCoTaskMemUTF8(SampleText);
        return raw;
    }

    internal static void ReleaseRaw(ref native_font_match_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.font_family);
        raw.font_family = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.sample_text);
        raw.sample_text = IntPtr.Zero;
    }
}

public struct FontMatchResult
{
    public FontMatchStatus Status;
    public bool IsAvailable;
    public string? Backend;
    public string? RequestedFamily;
    public string? ResolvedFamily;
    public string? ResolvedFace;
    public string? PostscriptName;
    public double FontSize;
    public int RequestedWeight;
    public int ResolvedWeight;
    public bool RequestedItalic;
    public bool ResolvedItalic;
    public bool IsVariableFont;
    public bool IsSyntheticBold;
    public bool IsSyntheticItalic;
    public bool IsFamilyFallback;
    public bool IsWeightApproximated;
    public bool IsGlyphFallback;
    public bool IsFallback;
    public FontFallbackGranularity FallbackGranularity;
    public string[] GlyphFallbackFamilies;

    public FontMatchResult(FontMatchStatus status, bool isAvailable, string? backend, string? requestedFamily, string? resolvedFamily, string? resolvedFace, string? postscriptName, double fontSize, int requestedWeight, int resolvedWeight, bool requestedItalic, bool resolvedItalic, bool isVariableFont, bool isSyntheticBold, bool isSyntheticItalic, bool isFamilyFallback, bool isWeightApproximated, bool isGlyphFallback, bool isFallback, FontFallbackGranularity fallbackGranularity, string[] glyphFallbackFamilies)
    {
        Status = status;
        IsAvailable = isAvailable;
        Backend = backend;
        RequestedFamily = requestedFamily;
        ResolvedFamily = resolvedFamily;
        ResolvedFace = resolvedFace;
        PostscriptName = postscriptName;
        FontSize = fontSize;
        RequestedWeight = requestedWeight;
        ResolvedWeight = resolvedWeight;
        RequestedItalic = requestedItalic;
        ResolvedItalic = resolvedItalic;
        IsVariableFont = isVariableFont;
        IsSyntheticBold = isSyntheticBold;
        IsSyntheticItalic = isSyntheticItalic;
        IsFamilyFallback = isFamilyFallback;
        IsWeightApproximated = isWeightApproximated;
        IsGlyphFallback = isGlyphFallback;
        IsFallback = isFallback;
        FallbackGranularity = fallbackGranularity;
        GlyphFallbackFamilies = glyphFallbackFamilies;
    }

    internal static FontMatchResult FromRaw(in native_font_match_result_t raw)
    {
        return new FontMatchResult((FontMatchStatus)raw.status, raw.is_available != 0, Marshal.PtrToStringUTF8(raw.backend), Marshal.PtrToStringUTF8(raw.requested_family), Marshal.PtrToStringUTF8(raw.resolved_family), Marshal.PtrToStringUTF8(raw.resolved_face), Marshal.PtrToStringUTF8(raw.postscript_name), raw.font_size, raw.requested_weight, raw.resolved_weight, raw.requested_italic != 0, raw.resolved_italic != 0, raw.is_variable_font != 0, raw.is_synthetic_bold != 0, raw.is_synthetic_italic != 0, raw.is_family_fallback != 0, raw.is_weight_approximated != 0, raw.is_glyph_fallback != 0, raw.is_fallback != 0, (FontFallbackGranularity)raw.fallback_granularity, Interop.ReadStringList(in raw.glyph_fallback_families));
    }

    internal native_font_match_result_t ToRaw()
    {
        var raw = new native_font_match_result_t();
        raw.status = (int)Status;
        raw.is_available = (byte)(IsAvailable ? 1 : 0);
        raw.backend = Marshal.StringToCoTaskMemUTF8(Backend);
        raw.requested_family = Marshal.StringToCoTaskMemUTF8(RequestedFamily);
        raw.resolved_family = Marshal.StringToCoTaskMemUTF8(ResolvedFamily);
        raw.resolved_face = Marshal.StringToCoTaskMemUTF8(ResolvedFace);
        raw.postscript_name = Marshal.StringToCoTaskMemUTF8(PostscriptName);
        raw.font_size = FontSize;
        raw.requested_weight = RequestedWeight;
        raw.resolved_weight = ResolvedWeight;
        raw.requested_italic = (byte)(RequestedItalic ? 1 : 0);
        raw.resolved_italic = (byte)(ResolvedItalic ? 1 : 0);
        raw.is_variable_font = (byte)(IsVariableFont ? 1 : 0);
        raw.is_synthetic_bold = (byte)(IsSyntheticBold ? 1 : 0);
        raw.is_synthetic_italic = (byte)(IsSyntheticItalic ? 1 : 0);
        raw.is_family_fallback = (byte)(IsFamilyFallback ? 1 : 0);
        raw.is_weight_approximated = (byte)(IsWeightApproximated ? 1 : 0);
        raw.is_glyph_fallback = (byte)(IsGlyphFallback ? 1 : 0);
        raw.is_fallback = (byte)(IsFallback ? 1 : 0);
        raw.fallback_granularity = (int)FallbackGranularity;
        var glyph_fallback_familiesValues = GlyphFallbackFamilies ?? Array.Empty<string>();
        raw.glyph_fallback_families.count = new CLong(glyph_fallback_familiesValues.Length);
        raw.glyph_fallback_families.items = Marshal.AllocCoTaskMem(IntPtr.Size * glyph_fallback_familiesValues.Length);
        for (var i = 0; i < glyph_fallback_familiesValues.Length; ++i) Marshal.WriteIntPtr(raw.glyph_fallback_families.items, i * IntPtr.Size, Marshal.StringToCoTaskMemUTF8(glyph_fallback_familiesValues[i]));
        return raw;
    }

    internal static void ReleaseRaw(ref native_font_match_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.backend);
        raw.backend = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.requested_family);
        raw.requested_family = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.resolved_family);
        raw.resolved_family = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.resolved_face);
        raw.resolved_face = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.postscript_name);
        raw.postscript_name = IntPtr.Zero;
        for (var i = 0; i < (int)raw.glyph_fallback_families.count.Value; ++i) Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(raw.glyph_fallback_families.items, i * IntPtr.Size));
        Marshal.FreeCoTaskMem(raw.glyph_fallback_families.items);
        raw.glyph_fallback_families = default;
    }
}

public struct FontFaceInfo
{
    public bool IsAvailable;
    public string? FamilyName;
    public string? FaceName;
    public string? PostscriptName;
    public int Weight;
    public bool Italic;
    public bool IsVariable;
    public int MinWeight;
    public int MaxWeight;

    public FontFaceInfo(bool isAvailable, string? familyName, string? faceName, string? postscriptName, int weight, bool italic, bool isVariable, int minWeight, int maxWeight)
    {
        IsAvailable = isAvailable;
        FamilyName = familyName;
        FaceName = faceName;
        PostscriptName = postscriptName;
        Weight = weight;
        Italic = italic;
        IsVariable = isVariable;
        MinWeight = minWeight;
        MaxWeight = maxWeight;
    }

    internal static FontFaceInfo FromRaw(in native_font_face_info_t raw)
    {
        return new FontFaceInfo(raw.is_available != 0, Marshal.PtrToStringUTF8(raw.family_name), Marshal.PtrToStringUTF8(raw.face_name), Marshal.PtrToStringUTF8(raw.postscript_name), raw.weight, raw.italic != 0, raw.is_variable != 0, raw.min_weight, raw.max_weight);
    }

    internal native_font_face_info_t ToRaw()
    {
        var raw = new native_font_face_info_t();
        raw.is_available = (byte)(IsAvailable ? 1 : 0);
        raw.family_name = Marshal.StringToCoTaskMemUTF8(FamilyName);
        raw.face_name = Marshal.StringToCoTaskMemUTF8(FaceName);
        raw.postscript_name = Marshal.StringToCoTaskMemUTF8(PostscriptName);
        raw.weight = Weight;
        raw.italic = (byte)(Italic ? 1 : 0);
        raw.is_variable = (byte)(IsVariable ? 1 : 0);
        raw.min_weight = MinWeight;
        raw.max_weight = MaxWeight;
        return raw;
    }

    internal static void ReleaseRaw(ref native_font_face_info_t raw)
    {
        Marshal.FreeCoTaskMem(raw.family_name);
        raw.family_name = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.face_name);
        raw.face_name = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.postscript_name);
        raw.postscript_name = IntPtr.Zero;
    }
}

public struct FontFamilyCapabilities
{
    public bool IsAvailable;
    public string? Backend;
    public string? RequestedFamily;
    public string? ResolvedFamily;
    public FontWeightMatchingMode WeightMatchingMode;
    public bool IsVariableWeight;
    public int MinWeight;
    public int MaxWeight;
    public bool SupportsItalic;
    public FontFallbackGranularity FallbackGranularity;
    public ulong FaceCount;
    public string[] FaceNames;

    public FontFamilyCapabilities(bool isAvailable, string? backend, string? requestedFamily, string? resolvedFamily, FontWeightMatchingMode weightMatchingMode, bool isVariableWeight, int minWeight, int maxWeight, bool supportsItalic, FontFallbackGranularity fallbackGranularity, ulong faceCount, string[] faceNames)
    {
        IsAvailable = isAvailable;
        Backend = backend;
        RequestedFamily = requestedFamily;
        ResolvedFamily = resolvedFamily;
        WeightMatchingMode = weightMatchingMode;
        IsVariableWeight = isVariableWeight;
        MinWeight = minWeight;
        MaxWeight = maxWeight;
        SupportsItalic = supportsItalic;
        FallbackGranularity = fallbackGranularity;
        FaceCount = faceCount;
        FaceNames = faceNames;
    }

    internal static FontFamilyCapabilities FromRaw(in native_font_family_capabilities_t raw)
    {
        return new FontFamilyCapabilities(raw.is_available != 0, Marshal.PtrToStringUTF8(raw.backend), Marshal.PtrToStringUTF8(raw.requested_family), Marshal.PtrToStringUTF8(raw.resolved_family), (FontWeightMatchingMode)raw.weight_matching_mode, raw.is_variable_weight != 0, raw.min_weight, raw.max_weight, raw.supports_italic != 0, (FontFallbackGranularity)raw.fallback_granularity, (ulong)raw.face_count.Value, Interop.ReadStringList(in raw.face_names));
    }

    internal native_font_family_capabilities_t ToRaw()
    {
        var raw = new native_font_family_capabilities_t();
        raw.is_available = (byte)(IsAvailable ? 1 : 0);
        raw.backend = Marshal.StringToCoTaskMemUTF8(Backend);
        raw.requested_family = Marshal.StringToCoTaskMemUTF8(RequestedFamily);
        raw.resolved_family = Marshal.StringToCoTaskMemUTF8(ResolvedFamily);
        raw.weight_matching_mode = (int)WeightMatchingMode;
        raw.is_variable_weight = (byte)(IsVariableWeight ? 1 : 0);
        raw.min_weight = MinWeight;
        raw.max_weight = MaxWeight;
        raw.supports_italic = (byte)(SupportsItalic ? 1 : 0);
        raw.fallback_granularity = (int)FallbackGranularity;
        raw.face_count = new CULong(checked((nuint)FaceCount));
        var face_namesValues = FaceNames ?? Array.Empty<string>();
        raw.face_names.count = new CLong(face_namesValues.Length);
        raw.face_names.items = Marshal.AllocCoTaskMem(IntPtr.Size * face_namesValues.Length);
        for (var i = 0; i < face_namesValues.Length; ++i) Marshal.WriteIntPtr(raw.face_names.items, i * IntPtr.Size, Marshal.StringToCoTaskMemUTF8(face_namesValues[i]));
        return raw;
    }

    internal static void ReleaseRaw(ref native_font_family_capabilities_t raw)
    {
        Marshal.FreeCoTaskMem(raw.backend);
        raw.backend = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.requested_family);
        raw.requested_family = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.resolved_family);
        raw.resolved_family = IntPtr.Zero;
        for (var i = 0; i < (int)raw.face_names.count.Value; ++i) Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(raw.face_names.items, i * IntPtr.Size));
        Marshal.FreeCoTaskMem(raw.face_names.items);
        raw.face_names = default;
    }
}

/// <summary>One FontManagerEvent, in its concrete form.</summary>
public abstract record FontManagerEvent
{
    private FontManagerEvent() { }

    public sealed record FontListChanged(string?[] AddedFamilies, string?[] RemovedFamilies) : FontManagerEvent;

    internal static FontManagerEvent? FromRaw(in native_font_manager_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new FontListChanged(Interop.ReadStringList(in raw.data.font_list_changed.added_families), Interop.ReadStringList(in raw.data.font_list_changed.removed_families));
            default: return null;
        }
    }
}

public sealed partial class FontManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static FontManager Shared { get; } = new FontManager();
    private FontManager() { }

    public bool IsSupported() => Interop.native_font_manager_is_supported();

    public bool IsFontMatchingSupported() => Interop.native_font_manager_is_font_matching_supported();

    public string[] GetFamilies()
    {
        var rawResult = Interop.native_font_manager_get_families();
        return Interop.ConsumeStringList(ref rawResult);
    }

    public Dictionary<string, string> GetFamilyDisplayNames()
    {
        var rawResult = Interop.native_font_manager_get_family_display_names();
        return Interop.ConsumeStringMap(ref rawResult);
    }

    public FontFamilyInfo GetFamilyInfo(string familyName)
    {
        var rawResult = Interop.native_font_manager_get_family_info(familyName);
        var result = FontFamilyInfo.FromRaw(in rawResult);
        Interop.native_font_family_info_free(ref rawResult);
        return result;
    }

    public bool HasFamily(string familyName) => Interop.native_font_manager_has_family(familyName);

    public FontMatchResult ResolveFont(FontMatchOptions options)
    {
        native_font_match_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_font_manager_resolve_font(rawOptions);
            var result = FontMatchResult.FromRaw(in rawResult);
            Interop.native_font_match_result_free(ref rawResult);
            return result;
        }
        finally
        {
            if (hasRawOptions) FontMatchOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public FontFamilyCapabilities GetFamilyCapabilities(string familyName)
    {
        var rawResult = Interop.native_font_manager_get_family_capabilities(familyName);
        var result = FontFamilyCapabilities.FromRaw(in rawResult);
        Interop.native_font_family_capabilities_free(ref rawResult);
        return result;
    }

    public FontFaceInfo GetFamilyFaceAt(string familyName, ulong index)
    {
        var rawResult = Interop.native_font_manager_get_family_face_at(familyName, new CULong(checked((nuint)index)));
        var result = FontFaceInfo.FromRaw(in rawResult);
        Interop.native_font_face_info_free(ref rawResult);
        return result;
    }

    public bool Refresh() => Interop.native_font_manager_refresh();

    /// <summary>Registers <paramref name="callback"/> for every FontManagerEvent this FontManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<FontManagerEvent> callback)
    {
        FontManagerEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = FontManagerEvent.FromRaw(Marshal.PtrToStructure<native_font_manager_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_font_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_font_manager_remove_listener(listenerId);
    }

}

