// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum SystemColorRole
{
    PrimaryText = 0,
    SecondaryText = 1,
    DisabledText = 2,
    WindowBackground = 3,
    ControlBackground = 4,
    Separator = 5,
    Accent = 6,
    SelectedBackground = 7,
    SelectedText = 8,
    UnfocusedSelectedBackground = 9,
    UnfocusedSelectedText = 10,
    FocusRing = 11,
}

public enum SystemColorSpace
{
    Unknown = 0,
    Srgb = 1,
}

public enum SystemColorSource
{
    Missing = 0,
    Native = 1,
    HighContrast = 2,
    Derived = 3,
    SystemFallback = 4,
}

public enum SystemColorBackend
{
    Auto = 0,
    Native = 1,
    WinUi3 = 2,
}

public enum SystemColorChangeReason
{
    Unknown = 0,
    Theme = 1,
    AccentColor = 2,
    HighContrast = 3,
    WindowActivation = 4,
    WindowAppearance = 5,
}

public struct SystemColorEntry
{
    public bool Available;
    public Color Color;
    public SystemColorSource Source;

    public SystemColorEntry(bool available, Color color, SystemColorSource source)
    {
        Available = available;
        Color = color;
        Source = source;
    }

    internal static SystemColorEntry FromRaw(in native_system_color_entry_t raw)
    {
        return new SystemColorEntry(raw.available != 0, Color.FromRaw(in raw.color), (SystemColorSource)raw.source);
    }

    internal native_system_color_entry_t ToRaw()
    {
        var raw = new native_system_color_entry_t();
        raw.available = (byte)(Available ? 1 : 0);
        raw.color = Color.ToRaw();
        raw.source = (int)Source;
        return raw;
    }

    internal static void ReleaseRaw(ref native_system_color_entry_t raw)
    {
    }
}

public struct SystemColorsSnapshot
{
    public bool Valid;
    public uint WindowId;
    public SystemColorBackend Backend;
    public SystemColorSpace ColorSpace;
    public Brightness EffectiveBrightness;
    public bool HighContrast;
    public bool WindowActive;
    public bool PerWindowAppearanceSupported;
    public SystemColorEntry PrimaryText;
    public SystemColorEntry SecondaryText;
    public SystemColorEntry DisabledText;
    public SystemColorEntry WindowBackground;
    public SystemColorEntry ControlBackground;
    public SystemColorEntry Separator;
    public SystemColorEntry Accent;
    public SystemColorEntry SelectedBackground;
    public SystemColorEntry SelectedText;
    public SystemColorEntry UnfocusedSelectedBackground;
    public SystemColorEntry UnfocusedSelectedText;
    public SystemColorEntry FocusRing;

    public SystemColorsSnapshot(bool valid, uint windowId, SystemColorBackend backend, SystemColorSpace colorSpace, Brightness effectiveBrightness, bool highContrast, bool windowActive, bool perWindowAppearanceSupported, SystemColorEntry primaryText, SystemColorEntry secondaryText, SystemColorEntry disabledText, SystemColorEntry windowBackground, SystemColorEntry controlBackground, SystemColorEntry separator, SystemColorEntry accent, SystemColorEntry selectedBackground, SystemColorEntry selectedText, SystemColorEntry unfocusedSelectedBackground, SystemColorEntry unfocusedSelectedText, SystemColorEntry focusRing)
    {
        Valid = valid;
        WindowId = windowId;
        Backend = backend;
        ColorSpace = colorSpace;
        EffectiveBrightness = effectiveBrightness;
        HighContrast = highContrast;
        WindowActive = windowActive;
        PerWindowAppearanceSupported = perWindowAppearanceSupported;
        PrimaryText = primaryText;
        SecondaryText = secondaryText;
        DisabledText = disabledText;
        WindowBackground = windowBackground;
        ControlBackground = controlBackground;
        Separator = separator;
        Accent = accent;
        SelectedBackground = selectedBackground;
        SelectedText = selectedText;
        UnfocusedSelectedBackground = unfocusedSelectedBackground;
        UnfocusedSelectedText = unfocusedSelectedText;
        FocusRing = focusRing;
    }

    internal static SystemColorsSnapshot FromRaw(in native_system_colors_snapshot_t raw)
    {
        return new SystemColorsSnapshot(raw.valid != 0, raw.window_id, (SystemColorBackend)raw.backend, (SystemColorSpace)raw.color_space, (Brightness)raw.effective_brightness, raw.high_contrast != 0, raw.window_active != 0, raw.per_window_appearance_supported != 0, SystemColorEntry.FromRaw(in raw.primary_text), SystemColorEntry.FromRaw(in raw.secondary_text), SystemColorEntry.FromRaw(in raw.disabled_text), SystemColorEntry.FromRaw(in raw.window_background), SystemColorEntry.FromRaw(in raw.control_background), SystemColorEntry.FromRaw(in raw.separator), SystemColorEntry.FromRaw(in raw.accent), SystemColorEntry.FromRaw(in raw.selected_background), SystemColorEntry.FromRaw(in raw.selected_text), SystemColorEntry.FromRaw(in raw.unfocused_selected_background), SystemColorEntry.FromRaw(in raw.unfocused_selected_text), SystemColorEntry.FromRaw(in raw.focus_ring));
    }

    internal native_system_colors_snapshot_t ToRaw()
    {
        var raw = new native_system_colors_snapshot_t();
        raw.valid = (byte)(Valid ? 1 : 0);
        raw.window_id = WindowId;
        raw.backend = (int)Backend;
        raw.color_space = (int)ColorSpace;
        raw.effective_brightness = (int)EffectiveBrightness;
        raw.high_contrast = (byte)(HighContrast ? 1 : 0);
        raw.window_active = (byte)(WindowActive ? 1 : 0);
        raw.per_window_appearance_supported = (byte)(PerWindowAppearanceSupported ? 1 : 0);
        raw.primary_text = PrimaryText.ToRaw();
        raw.secondary_text = SecondaryText.ToRaw();
        raw.disabled_text = DisabledText.ToRaw();
        raw.window_background = WindowBackground.ToRaw();
        raw.control_background = ControlBackground.ToRaw();
        raw.separator = Separator.ToRaw();
        raw.accent = Accent.ToRaw();
        raw.selected_background = SelectedBackground.ToRaw();
        raw.selected_text = SelectedText.ToRaw();
        raw.unfocused_selected_background = UnfocusedSelectedBackground.ToRaw();
        raw.unfocused_selected_text = UnfocusedSelectedText.ToRaw();
        raw.focus_ring = FocusRing.ToRaw();
        return raw;
    }

    internal static void ReleaseRaw(ref native_system_colors_snapshot_t raw)
    {
    }
}

/// <summary>One SystemColorsEvent, in its concrete form.</summary>
public abstract record SystemColorsEvent
{
    private SystemColorsEvent() { }

    public sealed record Changed(uint WindowId, SystemColorChangeReason ChangeReason, SystemColorsSnapshot Snapshot) : SystemColorsEvent;

    internal static SystemColorsEvent? FromRaw(in native_system_colors_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Changed(raw.data.changed.window_id, (SystemColorChangeReason)raw.data.changed.change_reason, SystemColorsSnapshot.FromRaw(in raw.data.changed.snapshot));
            default: return null;
        }
    }
}

public sealed partial class SystemColors
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static SystemColors Shared { get; } = new SystemColors();
    private SystemColors() { }

    public bool IsSupported() => Interop.native_system_colors_is_supported();

    public bool IsBackendSupported(SystemColorBackend backend) => Interop.native_system_colors_is_backend_supported((int)backend);

    public bool IsPerWindowAppearanceSupported(SystemColorBackend backend) => Interop.native_system_colors_is_per_window_appearance_supported((int)backend);

    public SystemColorsSnapshot GetSystemSnapshot(SystemColorBackend backend)
    {
        var rawResult = Interop.native_system_colors_get_system_snapshot((int)backend);
        var result = SystemColorsSnapshot.FromRaw(in rawResult);
        Interop.native_system_colors_snapshot_free(ref rawResult);
        return result;
    }

    public SystemColorsSnapshot GetWindowSnapshot(Window? window, SystemColorBackend backend)
    {
        var rawResult = Interop.native_system_colors_get_window_snapshot(window?.NativeHandle ?? 0, (int)backend);
        var result = SystemColorsSnapshot.FromRaw(in rawResult);
        Interop.native_system_colors_snapshot_free(ref rawResult);
        return result;
    }

    public SystemColorEntry GetSystemColor(SystemColorRole role, SystemColorBackend backend)
    {
        var rawResult = Interop.native_system_colors_get_system_color((int)role, (int)backend);
        var result = SystemColorEntry.FromRaw(in rawResult);
        Interop.native_system_color_entry_free(ref rawResult);
        return result;
    }

    public SystemColorEntry GetWindowColor(Window? window, SystemColorRole role, SystemColorBackend backend)
    {
        var rawResult = Interop.native_system_colors_get_window_color(window?.NativeHandle ?? 0, (int)role, (int)backend);
        var result = SystemColorEntry.FromRaw(in rawResult);
        Interop.native_system_color_entry_free(ref rawResult);
        return result;
    }

    public bool ObserveWindow(Window? window, SystemColorBackend backend) => Interop.native_system_colors_observe_window(window?.NativeHandle ?? 0, (int)backend);

    public bool UnobserveWindow(uint windowId) => Interop.native_system_colors_unobserve_window(windowId);

    public bool IsObservingWindow(uint windowId) => Interop.native_system_colors_is_observing_window(windowId);

    public bool Refresh() => Interop.native_system_colors_refresh();

    public bool RefreshWindow(Window? window, SystemColorBackend backend) => Interop.native_system_colors_refresh_window(window?.NativeHandle ?? 0, (int)backend);

    /// <summary>Registers <paramref name="callback"/> for every SystemColorsEvent this SystemColors emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<SystemColorsEvent> callback)
    {
        SystemColorsEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = SystemColorsEvent.FromRaw(Marshal.PtrToStructure<native_system_colors_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_system_colors_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_system_colors_remove_listener(listenerId);
    }

}

