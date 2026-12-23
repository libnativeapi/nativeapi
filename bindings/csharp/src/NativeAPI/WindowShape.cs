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

    public WindowShape(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~WindowShape() => ReleaseHandle(finalizing: true);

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
                Interop.native_window_shape_free(handle);
            }
        }
    }

    /// <summary>Creates a new WindowShape; returns null if the native side failed.</summary>
    public static WindowShape? Create()
    {
        var handle = Interop.native_window_shape_create();
        return handle == 0 ? null : new WindowShape(handle);
    }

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

    public void Clear()
    {
        try
        {
            Interop.native_window_shape_clear(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public ulong PointCount
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_shape_get_point_count(NativeHandle);
                return (ulong)rawResult.Value;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Point GetPointAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_window_shape_get_point_at(NativeHandle, new CULong(checked((nuint)index)));
            return Point.FromRaw(in rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

