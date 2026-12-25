// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum HapticImpactStyle
{
    Medium = 0,
    Light = 1,
    Heavy = 2,
    Soft = 3,
    Rigid = 4,
}

public enum HapticNotificationType
{
    Success = 0,
    Warning = 1,
    Error = 2,
}

public sealed partial class Haptics
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static Haptics Shared { get; } = new Haptics();
    private Haptics() { }

    public bool IsSupported() => Interop.native_haptics_is_supported();

    public bool IsCustomVibrationSupported() => Interop.native_haptics_is_custom_vibration_supported();

    public void Prepare() => Interop.native_haptics_prepare();

    public bool Impact(HapticImpactStyle style) => Interop.native_haptics_impact((int)style);

    public bool Notify(HapticNotificationType type) => Interop.native_haptics_notify((int)type);

    public bool SelectionChanged() => Interop.native_haptics_selection_changed();

    public bool Vibrate(long durationMs, double intensity) => Interop.native_haptics_vibrate(durationMs, intensity);

    public void Cancel() => Interop.native_haptics_cancel();

}

