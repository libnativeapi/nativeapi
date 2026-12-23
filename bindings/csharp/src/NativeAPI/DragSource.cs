// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum DragOperation
{
    None = 0,
    Copy = 1,
    Move = 2,
    Link = 3,
}

/// <summary>One DragSourceEvent, in its concrete form.</summary>
public abstract record DragSourceEvent
{
    private DragSourceEvent() { }

    public sealed record Ended(uint WindowId, Point Position, DragOperation Operation) : DragSourceEvent;

    internal static DragSourceEvent? FromRaw(in native_drag_source_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Ended(raw.window_id, Point.FromRaw(in raw.position), (DragOperation)raw.data.ended.operation);
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native DragSource.</summary>
public sealed partial class DragSource : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public DragSource(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~DragSource() => ReleaseHandle(finalizing: true);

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
                Interop.native_drag_source_free(handle);
            }
        }
    }

    /// <summary>Creates a new DragSource; returns null if the native side failed.</summary>
    public static DragSource? Create()
    {
        var handle = Interop.native_drag_source_create();
        return handle == 0 ? null : new DragSource(handle);
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_drag_source_is_supported();
        return rawResult;
    }

    public static bool IsPositionSupported()
    {
        var rawResult = Interop.native_drag_source_is_position_supported();
        return rawResult;
    }

    public static bool IsOperationSelectionSupported()
    {
        var rawResult = Interop.native_drag_source_is_operation_selection_supported();
        return rawResult;
    }

    public void SetFilePaths(IReadOnlyList<string> filePaths)
    {
        IntPtr[]? itemsFilePaths = null;
        var blockFilePaths = IntPtr.Zero;
        try
        {
            itemsFilePaths = Interop.AllocUtf8Array(filePaths);
            blockFilePaths = Interop.AllocPointerArray(itemsFilePaths);
            var listFilePaths = new native_string_list_t { items = blockFilePaths, count = new CLong(itemsFilePaths.Length) };
            Interop.native_drag_source_set_file_paths(NativeHandle, listFilePaths);
        }
        finally
        {
            if (itemsFilePaths is not null) Interop.FreeUtf8Array(itemsFilePaths);
            if (blockFilePaths != IntPtr.Zero) Marshal.FreeHGlobal(blockFilePaths);
            GC.KeepAlive(this);
        }
    }

    public string[] FilePaths
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drag_source_get_file_paths(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetText(string? text)
    {
        try
        {
            Interop.native_drag_source_set_text(NativeHandle, text);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Text
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drag_source_get_text(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetImage(Image? image)
    {
        try
        {
            Interop.native_drag_source_set_image(NativeHandle, image?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Image? Image
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drag_source_get_image(NativeHandle);
                return rawResult == 0 ? null : new Image(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetDragOperation(DragOperation operation)
    {
        try
        {
            Interop.native_drag_source_set_drag_operation(NativeHandle, (int)operation);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public DragOperation DragOperation
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drag_source_get_drag_operation(NativeHandle);
                return (DragOperation)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool StartDragging(Window? window)
    {
        try
        {
            var rawResult = Interop.native_drag_source_start_dragging(NativeHandle, window?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsDragging
    {
        get
        {
            try
            {
                var rawResult = Interop.native_drag_source_is_dragging(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every DragSourceEvent this DragSource emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<DragSourceEvent> callback)
    {
        DragSourceEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = DragSourceEvent.FromRaw(Marshal.PtrToStructure<native_drag_source_event_t>(evt));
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
            return Interop.native_drag_source_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_drag_source_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

