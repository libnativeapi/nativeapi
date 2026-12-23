// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum DisplayOrientation
{
    Portrait = 0,
    Landscape = 90,
    PortraitFlipped = 180,
    LandscapeFlipped = 270,
}

/// <summary>One DisplayEvent, in its concrete form.</summary>
public abstract record DisplayEvent
{
    private DisplayEvent() { }

    public sealed record Added(Display Display) : DisplayEvent;
    public sealed record Removed(Display Display) : DisplayEvent;
    public sealed record Changed(Display Display) : DisplayEvent;

    internal static DisplayEvent? FromRaw(in native_display_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Added(new Display(raw.display, ownsHandle: false));
            case 1: return new Removed(new Display(raw.display, ownsHandle: false));
            case 2: return new Changed(new Display(raw.display, ownsHandle: false));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native Display.</summary>
public sealed partial class Display : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public Display(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~Display() => ReleaseHandle(finalizing: true);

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
                Interop.native_display_free(handle);
            }
        }
    }

    /// <summary>Creates a new Display; returns null if the native side failed.</summary>
    public static Display? Create(IntPtr display)
    {
        var handle = Interop.native_display_create(display);
        return handle == 0 ? null : new Display(handle);
    }

    public uint Id
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? Name
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_name(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Point Position
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_position(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Size Size
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Rectangle WorkArea
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_work_area(NativeHandle);
                return Rectangle.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public double ScaleFactor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_scale_factor(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsPrimary
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_is_primary(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public DisplayOrientation Orientation
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_orientation(NativeHandle);
                return (DisplayOrientation)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public int RefreshRate
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_refresh_rate(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public int BitDepth
    {
        get
        {
            try
            {
                var rawResult = Interop.native_display_get_bit_depth(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject
    {
        get
        {
            try
            {
                return Interop.native_display_get_native_object(NativeHandle);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

