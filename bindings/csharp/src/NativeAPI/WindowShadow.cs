// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native WindowShadow.</summary>
public sealed partial class WindowShadow : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public WindowShadow(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~WindowShadow() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_window_shadow_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_window_shadow_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new WindowShadow; returns null if the native side failed.</summary>
    public static WindowShadow? Create() => Interop.WrapOwned(Interop.native_window_shadow_create(), static __h => new WindowShadow(__h));

    public void SetColor(Color color)
    {
        try
        {
            var rawColor = color.ToRaw();
            Interop.native_window_shadow_set_color(NativeHandle, rawColor);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Color Color => Interop.WithHandle(this, NativeHandle, __h => Color.FromRaw(Interop.native_window_shadow_get_color(__h)));

    public bool SetBlurRadius(double radius) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_shadow_set_blur_radius(__h, radius));

    public double BlurRadius => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_shadow_get_blur_radius(__h));

    public bool SetOffset(Point offset)
    {
        try
        {
            var rawOffset = offset.ToRaw();
            var rawResult = Interop.native_window_shadow_set_offset(NativeHandle, rawOffset);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Point Offset => Interop.WithHandle(this, NativeHandle, __h => Point.FromRaw(Interop.native_window_shadow_get_offset(__h)));

}

