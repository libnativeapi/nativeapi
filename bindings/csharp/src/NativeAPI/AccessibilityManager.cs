// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum AccessibilityPreferenceState
{
    Unavailable = 0,
    Disabled = 1,
    Enabled = 2,
}

public enum AccessibilityAnnouncementPriority
{
    Normal = 0,
    High = 1,
}

public struct AccessibilityDisplayPreferences
{
    public AccessibilityPreferenceState IncreaseContrast;
    public AccessibilityPreferenceState ReduceTransparency;
    public AccessibilityPreferenceState ReduceMotion;
    public bool HasTextScale;
    public double TextScale;

    public AccessibilityDisplayPreferences(AccessibilityPreferenceState increaseContrast, AccessibilityPreferenceState reduceTransparency, AccessibilityPreferenceState reduceMotion, bool hasTextScale, double textScale)
    {
        IncreaseContrast = increaseContrast;
        ReduceTransparency = reduceTransparency;
        ReduceMotion = reduceMotion;
        HasTextScale = hasTextScale;
        TextScale = textScale;
    }

    internal static AccessibilityDisplayPreferences FromRaw(in native_accessibility_display_preferences_t raw)
    {
        return new AccessibilityDisplayPreferences((AccessibilityPreferenceState)raw.increase_contrast, (AccessibilityPreferenceState)raw.reduce_transparency, (AccessibilityPreferenceState)raw.reduce_motion, raw.has_text_scale != 0, raw.text_scale);
    }

    internal native_accessibility_display_preferences_t ToRaw()
    {
        var raw = new native_accessibility_display_preferences_t();
        raw.increase_contrast = (int)IncreaseContrast;
        raw.reduce_transparency = (int)ReduceTransparency;
        raw.reduce_motion = (int)ReduceMotion;
        raw.has_text_scale = (byte)(HasTextScale ? 1 : 0);
        raw.text_scale = TextScale;
        return raw;
    }
}

/// <summary>One AccessibilityEvent, in its concrete form.</summary>
public abstract record AccessibilityEvent
{
    private AccessibilityEvent() { }

    public sealed record DisplayPreferencesChanged(AccessibilityDisplayPreferences Preferences) : AccessibilityEvent;

    internal static AccessibilityEvent? FromRaw(in native_accessibility_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new DisplayPreferencesChanged(AccessibilityDisplayPreferences.FromRaw(in raw.data.display_preferences_changed.preferences));
            default: return null;
        }
    }
}

public sealed partial class AccessibilityManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static AccessibilityManager Shared { get; } = new AccessibilityManager();

    private AccessibilityManager() { }

    public void Enable()
    {
        Interop.native_accessibility_manager_enable();
    }

    public bool IsEnabled()
    {
        var rawResult = Interop.native_accessibility_manager_is_enabled();
        return rawResult;
    }

    public bool IsDisplayPreferencesSupported()
    {
        var rawResult = Interop.native_accessibility_manager_is_display_preferences_supported();
        return rawResult;
    }

    public AccessibilityDisplayPreferences GetDisplayPreferences()
    {
        var rawResult = Interop.native_accessibility_manager_get_display_preferences();
        return AccessibilityDisplayPreferences.FromRaw(in rawResult);
    }

    public bool IsAnnouncementSupported()
    {
        var rawResult = Interop.native_accessibility_manager_is_announcement_supported();
        return rawResult;
    }

    public bool Announce(string message, AccessibilityAnnouncementPriority priority)
    {
        var rawResult = Interop.native_accessibility_manager_announce(message, (int)priority);
        return rawResult;
    }

    /// <summary>Registers <paramref name="callback"/> for every AccessibilityEvent this AccessibilityManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<AccessibilityEvent> callback)
    {
        AccessibilityEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = AccessibilityEvent.FromRaw(Marshal.PtrToStructure<native_accessibility_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_accessibility_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_accessibility_manager_remove_listener(listenerId);
    }

}

