// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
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
        Interop.native_virtual_list_set_item_count(NativeHandle, count);
    }

    public int ItemCount
    {
        get
        {
            var rawResult = Interop.native_virtual_list_get_item_count(NativeHandle);
            return rawResult;
        }
    }

    public void SetVertical(bool isVertical)
    {
        Interop.native_virtual_list_set_vertical(NativeHandle, isVertical);
    }

    public bool IsVertical
    {
        get
        {
            var rawResult = Interop.native_virtual_list_is_vertical(NativeHandle);
            return rawResult;
        }
    }

    public new void SetSpacing(double spacing)
    {
        Interop.native_virtual_list_set_spacing(NativeHandle, spacing);
    }

    public new double Spacing
    {
        get
        {
            var rawResult = Interop.native_virtual_list_get_spacing(NativeHandle);
            return rawResult;
        }
    }

    public void SetEstimatedItemExtent(double extent)
    {
        Interop.native_virtual_list_set_estimated_item_extent(NativeHandle, extent);
    }

    public double EstimatedItemExtent
    {
        get
        {
            var rawResult = Interop.native_virtual_list_get_estimated_item_extent(NativeHandle);
            return rawResult;
        }
    }

    public void SetSlotContentView(long slotId, View? contentView)
    {
        Interop.native_virtual_list_set_slot_content_view(NativeHandle, slotId, contentView?.NativeHandle ?? 0);
    }

    public void SetSlotExtent(long slotId, double extent)
    {
        Interop.native_virtual_list_set_slot_extent(NativeHandle, slotId, extent);
    }

    public Rectangle GetSlotFrame(long slotId)
    {
        var rawResult = Interop.native_virtual_list_get_slot_frame(NativeHandle, slotId);
        return Rectangle.FromRaw(in rawResult);
    }

    public Point ScrollOffset
    {
        get
        {
            var rawResult = Interop.native_virtual_list_get_scroll_offset(NativeHandle);
            return Point.FromRaw(in rawResult);
        }
    }

    public void ScrollToIndex(int index, bool animated)
    {
        Interop.native_virtual_list_scroll_to_index(NativeHandle, index, animated);
    }

    public void ReloadData()
    {
        Interop.native_virtual_list_reload_data(NativeHandle);
    }

    public void SetBindSlotHandler(Action<long, int>? handler)
    {
        VirtualListSetBindSlotHandlerHandlerNativeCallback? nativeHandler = null;
        if (handler is { } bodyHandler)
        {
            nativeHandler = (arg0, arg1, userData) => bodyHandler(arg0, arg1);
        }
        Interop.native_virtual_list_set_bind_slot_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
    }

    public void SetRecycleSlotHandler(Action<long>? handler)
    {
        VirtualListSetRecycleSlotHandlerHandlerNativeCallback? nativeHandler = null;
        if (handler is { } bodyHandler)
        {
            nativeHandler = (arg0, userData) => bodyHandler(arg0);
        }
        Interop.native_virtual_list_set_recycle_slot_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
    }

    public void SetTeardownSlotHandler(Action<long>? handler)
    {
        VirtualListSetTeardownSlotHandlerHandlerNativeCallback? nativeHandler = null;
        if (handler is { } bodyHandler)
        {
            nativeHandler = (arg0, userData) => bodyHandler(arg0);
        }
        Interop.native_virtual_list_set_teardown_slot_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
    }

    public void SetScrolledHandler(Action<double, double>? handler)
    {
        VirtualListSetScrolledHandlerHandlerNativeCallback? nativeHandler = null;
        if (handler is { } bodyHandler)
        {
            nativeHandler = (arg0, arg1, userData) => bodyHandler(arg0, arg1);
        }
        Interop.native_virtual_list_set_scrolled_handler(NativeHandle, nativeHandler, CallbackKeeper.Hold(nativeHandler), CallbackKeeper.Release);
    }

}

