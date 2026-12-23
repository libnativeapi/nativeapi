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
    public Display(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Display() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_display_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_display_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new Display; returns null if the native side failed.</summary>
    public static Display? Create(IntPtr display) => Interop.WrapOwned(Interop.native_display_create(display), static __h => new Display(__h));

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_display_get_id(__h));

    public string? Name => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_display_get_name(__h)));

    public Point Position => Interop.WithHandle(this, NativeHandle, __h => Point.FromRaw(Interop.native_display_get_position(__h)));

    public Size Size => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_display_get_size(__h)));

    public Rectangle WorkArea => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_display_get_work_area(__h)));

    public double ScaleFactor => Interop.WithHandle(this, NativeHandle, __h => Interop.native_display_get_scale_factor(__h));

    public bool IsPrimary => Interop.WithHandle(this, NativeHandle, __h => Interop.native_display_is_primary(__h));

    public DisplayOrientation Orientation => Interop.WithHandle(this, NativeHandle, __h => (DisplayOrientation)Interop.native_display_get_orientation(__h));

    public int RefreshRate => Interop.WithHandle(this, NativeHandle, __h => Interop.native_display_get_refresh_rate(__h));

    public int BitDepth => Interop.WithHandle(this, NativeHandle, __h => Interop.native_display_get_bit_depth(__h));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_display_get_native_object);

}

