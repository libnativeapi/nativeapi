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
    public new static VirtualList? Create() => Interop.WrapOwned(Interop.native_virtual_list_create(), static __h => new VirtualList(__h));

    public void SetItemCount(int count) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_set_item_count(__h, count));

    public int ItemCount => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_get_item_count(__h));

    public void SetVertical(bool isVertical) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_set_vertical(__h, isVertical));

    public bool IsVertical => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_is_vertical(__h));

    public new void SetSpacing(double spacing) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_set_spacing(__h, spacing));

    public new double Spacing => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_get_spacing(__h));

    public void SetEstimatedItemExtent(double extent) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_set_estimated_item_extent(__h, extent));

    public double EstimatedItemExtent => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_get_estimated_item_extent(__h));

    public void SetSlotContentView(long slotId, View? contentView) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_set_slot_content_view(__h, slotId, contentView?.NativeHandle ?? 0));

    public void SetSlotExtent(long slotId, double extent) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_set_slot_extent(__h, slotId, extent));

    public Rectangle GetSlotFrame(long slotId) => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_virtual_list_get_slot_frame(__h, slotId)));

    public Point ScrollOffset => Interop.WithHandle(this, NativeHandle, __h => Point.FromRaw(Interop.native_virtual_list_get_scroll_offset(__h)));

    public void ScrollToIndex(int index, bool animated) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_scroll_to_index(__h, index, animated));

    public void ReloadData() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_virtual_list_reload_data(__h));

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

