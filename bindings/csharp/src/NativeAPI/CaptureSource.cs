// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum CaptureSourceType
{
    None = 0,
    Display = 1,
    Window = 2,
    Unknown = 3,
}

/// <summary>Owned handle to a native CaptureSource.</summary>
public sealed partial class CaptureSource : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public CaptureSource(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~CaptureSource() => ReleaseHandle(finalizing: true);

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
                Interop.native_capture_source_free(handle);
            }
        }
    }

    public static CaptureSource? FromDisplay(Display? display)
    {
        var rawResult = Interop.native_capture_source_from_display(display?.NativeHandle ?? 0);
        return rawResult == 0 ? null : new CaptureSource(rawResult);
    }

    public static CaptureSource? FromWindow(Window? window)
    {
        var rawResult = Interop.native_capture_source_from_window(window?.NativeHandle ?? 0);
        return rawResult == 0 ? null : new CaptureSource(rawResult);
    }

    public CaptureSourceType Type
    {
        get
        {
            try
            {
                var rawResult = Interop.native_capture_source_get_type(NativeHandle);
                return (CaptureSourceType)rawResult;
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
                var rawResult = Interop.native_capture_source_get_name(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

