// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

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

    public bool IsSupported()
    {
        var rawResult = Interop.native_font_manager_is_supported();
        return rawResult;
    }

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

    public bool HasFamily(string familyName)
    {
        var rawResult = Interop.native_font_manager_has_family(familyName);
        return rawResult;
    }

    public bool Refresh()
    {
        var rawResult = Interop.native_font_manager_refresh();
        return rawResult;
    }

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

