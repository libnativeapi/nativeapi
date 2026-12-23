// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native VirtualList.</summary>
public partial class VirtualList : View
{
    public VirtualList(ulong nativeHandle, bool ownsHandle = true) : base(nativeHandle, ownsHandle) { }

    /// <summary>Creates a new VirtualList; returns null if the native side failed.</summary>
    public new static VirtualList? Create()
    {
        var handle = Interop.native_virtual_list_create();
        return handle == 0 ? null : new VirtualList(handle);
    }

    public void SetItemCount(int count)
    {
        try
        {
            Interop.native_virtual_list_set_item_count(NativeHandle, count);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public int ItemCount
    {
        get
        {
            try
            {
                var rawResult = Interop.native_virtual_list_get_item_count(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetVertical(bool isVertical)
    {
        try
        {
            Interop.native_virtual_list_set_vertical(NativeHandle, isVertical);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsVertical
    {
        get
        {
            try
            {
                var rawResult = Interop.native_virtual_list_is_vertical(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public new void SetSpacing(double spacing)
    {
        try
        {
            Interop.native_virtual_list_set_spacing(NativeHandle, spacing);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public new double Spacing
    {
        get
        {
            try
            {
                var rawResult = Interop.native_virtual_list_get_spacing(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetEstimatedItemExtent(double extent)
    {
        try
        {
            Interop.native_virtual_list_set_estimated_item_extent(NativeHandle, extent);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public double EstimatedItemExtent
    {
        get
        {
            try
            {
                var rawResult = Interop.native_virtual_list_get_estimated_item_extent(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetSlotContentView(long slotId, View? contentView)
    {
        try
        {
            Interop.native_virtual_list_set_slot_content_view(NativeHandle, slotId, contentView?.NativeHandle ?? 0);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetSlotExtent(long slotId, double extent)
    {
        try
        {
            Interop.native_virtual_list_set_slot_extent(NativeHandle, slotId, extent);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Rectangle GetSlotFrame(long slotId)
    {
        try
        {
            var rawResult = Interop.native_virtual_list_get_slot_frame(NativeHandle, slotId);
            return Rectangle.FromRaw(in rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public Point ScrollOffset
    {
        get
        {
            try
            {
                var rawResult = Interop.native_virtual_list_get_scroll_offset(NativeHandle);
                return Point.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void ScrollToIndex(int index, bool animated)
    {
        try
        {
            Interop.native_virtual_list_scroll_to_index(NativeHandle, index, animated);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReloadData()
    {
        try
        {
            Interop.native_virtual_list_reload_data(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetBindSlotHandler(Action<long, int>? handler)
    {
        try
        {
            VirtualListSetBindSlotHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, arg1, userData) => { try { bodyHandler(arg0, arg1); } catch (Exception) { } };
            }
            Interop.native_virtual_list_set_bind_slot_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetRecycleSlotHandler(Action<long>? handler)
    {
        try
        {
            VirtualListSetRecycleSlotHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, userData) => { try { bodyHandler(arg0); } catch (Exception) { } };
            }
            Interop.native_virtual_list_set_recycle_slot_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetTeardownSlotHandler(Action<long>? handler)
    {
        try
        {
            VirtualListSetTeardownSlotHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, userData) => { try { bodyHandler(arg0); } catch (Exception) { } };
            }
            Interop.native_virtual_list_set_teardown_slot_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetScrolledHandler(Action<double, double>? handler)
    {
        try
        {
            VirtualListSetScrolledHandlerHandlerNativeCallback? nativeHandler = null;
            if (handler is { } bodyHandler)
            {
                nativeHandler = (arg0, arg1, userData) => { try { bodyHandler(arg0, arg1); } catch (Exception) { } };
            }
            Interop.native_virtual_list_set_scrolled_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

