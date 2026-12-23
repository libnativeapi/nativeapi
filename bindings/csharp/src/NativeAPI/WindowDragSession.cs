// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>One WindowDragEvent, in its concrete form.</summary>
public abstract record WindowDragEvent
{
    private WindowDragEvent() { }

    public sealed record Moved(uint WindowId, Point CursorPosition) : WindowDragEvent;
    public sealed record Ended(uint WindowId, Point CursorPosition) : WindowDragEvent;
    public sealed record Cancelled(uint WindowId, Point CursorPosition) : WindowDragEvent;

    internal static WindowDragEvent? FromRaw(in native_window_drag_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Moved(raw.window_id, Point.FromRaw(in raw.cursor_position));
            case 1: return new Ended(raw.window_id, Point.FromRaw(in raw.cursor_position));
            case 2: return new Cancelled(raw.window_id, Point.FromRaw(in raw.cursor_position));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native WindowDragSession.</summary>
public sealed partial class WindowDragSession : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public WindowDragSession(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~WindowDragSession() => ReleaseHandle(finalizing: true);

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
                Interop.native_window_drag_session_free(handle);
            }
        }
    }

    /// <summary>Creates a new WindowDragSession; returns null if the native side failed.</summary>
    public static WindowDragSession? Create()
    {
        var handle = Interop.native_window_drag_session_create();
        return handle == 0 ? null : new WindowDragSession(handle);
    }

    public bool Start(Window? window, Point anchor)
    {
        try
        {
            var rawAnchor = anchor.ToRaw();
            var rawResult = Interop.native_window_drag_session_start(NativeHandle, window?.NativeHandle ?? 0, rawAnchor);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Cancel()
    {
        try
        {
            Interop.native_window_drag_session_cancel(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsActive
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_drag_session_is_active(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public uint WindowId
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_drag_session_get_window_id(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public Point Anchor
    {
        get
        {
            try
            {
                var rawResult = Interop.native_window_drag_session_get_anchor(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every WindowDragEvent this WindowDragSession emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<WindowDragEvent> callback)
    {
        WindowDragEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = WindowDragEvent.FromRaw(Marshal.PtrToStructure<native_window_drag_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_window_drag_session_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        try
        {
            return Interop.native_window_drag_session_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

