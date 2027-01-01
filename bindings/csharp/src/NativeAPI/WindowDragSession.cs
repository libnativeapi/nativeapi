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
    public WindowDragSession(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~WindowDragSession() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_window_drag_session_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_window_drag_session_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new WindowDragSession; returns null if the native side failed.</summary>
    public static WindowDragSession? Create() => Interop.WrapOwned(Interop.native_window_drag_session_create(), static __h => new WindowDragSession(__h));

    public static bool IsRecommendedForCapturedGesture() => Interop.native_window_drag_session_is_recommended_for_captured_gesture();

    public static Rectangle GetResizeHandleBounds(Size size, double thickness, ResizeEdge edge)
    {
        var rawSize = size.ToRaw();
        var rawResult = Interop.native_window_drag_session_get_resize_handle_bounds(rawSize, thickness, (int)edge);
        return Rectangle.FromRaw(in rawResult);
    }

    public static bool HasReachedDragThreshold(Point displacement)
    {
        var rawDisplacement = displacement.ToRaw();
        var rawResult = Interop.native_window_drag_session_has_reached_drag_threshold(rawDisplacement);
        return rawResult;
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

    public void Cancel() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_drag_session_cancel(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_drag_session_is_active(__h));

    public uint WindowId => Interop.WithHandle(this, NativeHandle, __h => Interop.native_window_drag_session_get_window_id(__h));

    public Point Anchor => Interop.WithHandle(this, NativeHandle, __h => Point.FromRaw(Interop.native_window_drag_session_get_anchor(__h)));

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

