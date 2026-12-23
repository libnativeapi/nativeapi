// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native WindowShape.</summary>
public sealed partial class WindowShape : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public WindowShape(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~WindowShape() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_window_shape_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_window_shape_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new WindowShape; returns null if the native side failed.</summary>
    public static WindowShape? Create() => Interop.WrapOwned(Interop.native_window_shape_create(), static __h => new WindowShape(__h));

    public bool AddPoint(Point point)
    {
        try
        {
            var rawPoint = point.ToRaw();
            var rawResult = Interop.native_window_shape_add_point(NativeHandle, rawPoint);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Clear() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_shape_clear(__h));

    public ulong PointCount => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_window_shape_get_point_count(__h).Value);

    public Point GetPointAt(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Point.FromRaw(Interop.native_window_shape_get_point_at(__h, new CULong(checked((nuint)index)))));

}

