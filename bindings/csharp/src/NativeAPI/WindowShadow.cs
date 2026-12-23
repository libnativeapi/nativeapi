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

    public WindowShadow(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~WindowShadow() => ReleaseHandle(finalizing: true);

    public void Dispose()
    {
        ReleaseHandle(finalizing: false);
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle(bool finalizing)
    {
        if (!_ownsHandle)
        {
            return;
        }
        var handle = Interlocked.Exchange(ref _nativeHandle, 0);
        if (handle != 0)
        {
            if (finalizing)
            {
                Interop.native_handle_finalize_u64(handle);
            }
            else
            {
                Interop.native_window_shadow_free(handle);
            }
        }
    }

    /// <summary>Creates a new WindowShadow; returns null if the native side failed.</summary>
    public static WindowShadow? Create()
    {
        var handle = Interop.native_window_shadow_create();
        return handle == 0 ? null : new WindowShadow(handle);
    }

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

    public Color Color
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_shadow_get_color(NativeHandle);
                return Color.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetBlurRadius(double radius)
    {
        try
        {
            var rawResult = Interop.native_window_shadow_set_blur_radius(NativeHandle, radius);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double BlurRadius
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_shadow_get_blur_radius(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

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

    public Point Offset
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_shadow_get_offset(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

