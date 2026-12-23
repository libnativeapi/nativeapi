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
    public CaptureSource(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~CaptureSource() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_capture_source_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_capture_source_free); GC.SuppressFinalize(this); }

    public static CaptureSource? FromDisplay(Display? display) => Interop.WrapOwned(Interop.native_capture_source_from_display(display?.NativeHandle ?? 0), static __h => new CaptureSource(__h));

    public static CaptureSource? FromWindow(Window? window) => Interop.WrapOwned(Interop.native_capture_source_from_window(window?.NativeHandle ?? 0), static __h => new CaptureSource(__h));

    public CaptureSourceType Type => Interop.WithHandle(this, NativeHandle, __h => (CaptureSourceType)Interop.native_capture_source_get_type(__h));

    public string? Name => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_capture_source_get_name(__h)));

}

