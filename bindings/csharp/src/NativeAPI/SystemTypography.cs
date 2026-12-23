// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ControlSize
{
    Regular = 0,
    Mini = 1,
    Small = 2,
    Large = 3,
    ExtraLarge = 4,
}

public struct SystemFontInfo
{
    public string? FamilyName;
    public double Size;
    public int Weight;
    public bool Italic;

    public SystemFontInfo(string? familyName, double size, int weight, bool italic)
    {
        FamilyName = familyName;
        Size = size;
        Weight = weight;
        Italic = italic;
    }

    internal static SystemFontInfo FromRaw(in native_system_font_info_t raw)
    {
        return new SystemFontInfo(Marshal.PtrToStringUTF8(raw.family_name), raw.size, raw.weight, raw.italic != 0);
    }

    internal native_system_font_info_t ToRaw()
    {
        var raw = new native_system_font_info_t();
        raw.family_name = Marshal.StringToCoTaskMemUTF8(FamilyName);
        raw.size = Size;
        raw.weight = Weight;
        raw.italic = (byte)(Italic ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_system_font_info_t raw)
    {
        Marshal.FreeCoTaskMem(raw.family_name);
        raw.family_name = IntPtr.Zero;
    }
}

public struct ControlSizingMetrics
{
    public ControlSize ControlSize;
    public bool IsNativeTier;
    public double FontSize;
    public double StandardHeight;
    public double MinHeight;

    public ControlSizingMetrics(ControlSize controlSize, bool isNativeTier, double fontSize, double standardHeight, double minHeight)
    {
        ControlSize = controlSize;
        IsNativeTier = isNativeTier;
        FontSize = fontSize;
        StandardHeight = standardHeight;
        MinHeight = minHeight;
    }

    internal static ControlSizingMetrics FromRaw(in native_control_sizing_metrics_t raw)
    {
        return new ControlSizingMetrics((ControlSize)raw.control_size, raw.is_native_tier != 0, raw.font_size, raw.standard_height, raw.min_height);
    }

    internal native_control_sizing_metrics_t ToRaw()
    {
        var raw = new native_control_sizing_metrics_t();
        raw.control_size = (int)ControlSize;
        raw.is_native_tier = (byte)(IsNativeTier ? 1 : 0);
        raw.font_size = FontSize;
        raw.standard_height = StandardHeight;
        raw.min_height = MinHeight;
        return raw;
    }
}

public struct SystemTypographySnapshot
{
    public bool Valid;
    public SystemFontInfo BodyFont;
    public SystemFontInfo LabelFont;
    public SystemFontInfo MonospaceFont;
    public double TextScaleFactor;
    public double DisplayScaleFactor;

    public SystemTypographySnapshot(bool valid, SystemFontInfo bodyFont, SystemFontInfo labelFont, SystemFontInfo monospaceFont, double textScaleFactor, double displayScaleFactor)
    {
        Valid = valid;
        BodyFont = bodyFont;
        LabelFont = labelFont;
        MonospaceFont = monospaceFont;
        TextScaleFactor = textScaleFactor;
        DisplayScaleFactor = displayScaleFactor;
    }

    internal static SystemTypographySnapshot FromRaw(in native_system_typography_snapshot_t raw)
    {
        return new SystemTypographySnapshot(raw.valid != 0, SystemFontInfo.FromRaw(in raw.body_font), SystemFontInfo.FromRaw(in raw.label_font), SystemFontInfo.FromRaw(in raw.monospace_font), raw.text_scale_factor, raw.display_scale_factor);
    }

    internal native_system_typography_snapshot_t ToRaw()
    {
        var raw = new native_system_typography_snapshot_t();
        raw.valid = (byte)(Valid ? 1 : 0);
        raw.body_font = BodyFont.ToRaw();
        raw.label_font = LabelFont.ToRaw();
        raw.monospace_font = MonospaceFont.ToRaw();
        raw.text_scale_factor = TextScaleFactor;
        raw.display_scale_factor = DisplayScaleFactor;
        return raw;
    }

    internal static void ReleaseRaw(ref native_system_typography_snapshot_t raw)
    {
    }
}

/// <summary>One SystemTypographyEvent, in its concrete form.</summary>
public abstract record SystemTypographyEvent
{
    private SystemTypographyEvent() { }

    public sealed record Changed(SystemTypographySnapshot Snapshot) : SystemTypographyEvent;

    internal static SystemTypographyEvent? FromRaw(in native_system_typography_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Changed(SystemTypographySnapshot.FromRaw(in raw.data.changed.snapshot));
            default: return null;
        }
    }
}

public sealed partial class SystemTypography
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static SystemTypography Shared { get; } = new SystemTypography();

    private SystemTypography() { }

    public bool IsSupported()
    {
        var rawResult = Interop.native_system_typography_is_supported();
        return rawResult;
    }

    public SystemTypographySnapshot GetSnapshot()
    {
        var rawResult = Interop.native_system_typography_get_snapshot();
        var result = SystemTypographySnapshot.FromRaw(in rawResult);
        Interop.native_system_typography_snapshot_free(ref rawResult);
        return result;
    }

    public SystemFontInfo GetBodyFont()
    {
        var rawResult = Interop.native_system_typography_get_body_font();
        var result = SystemFontInfo.FromRaw(in rawResult);
        Interop.native_system_font_info_free(ref rawResult);
        return result;
    }

    public ControlSizingMetrics GetControlSizing(ControlSize size)
    {
        var rawResult = Interop.native_system_typography_get_control_sizing((int)size);
        return ControlSizingMetrics.FromRaw(in rawResult);
    }

    public ControlSize[] GetSupportedControlSizes()
    {
        var rawResult = Interop.native_system_typography_get_supported_control_sizes();
        var count = rawResult.values == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new ControlSize[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = (ControlSize)Marshal.ReadInt32(rawResult.values, i * sizeof(int));
        }
        Interop.native_control_size_list_free(ref rawResult);
        return items;
    }

    public bool Refresh()
    {
        var rawResult = Interop.native_system_typography_refresh();
        return rawResult;
    }

    /// <summary>Registers <paramref name="callback"/> for every SystemTypographyEvent this SystemTypography emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<SystemTypographyEvent> callback)
    {
        SystemTypographyEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = SystemTypographyEvent.FromRaw(Marshal.PtrToStructure<native_system_typography_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_system_typography_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_system_typography_remove_listener(listenerId);
    }

}

