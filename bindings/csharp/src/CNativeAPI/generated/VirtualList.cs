// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void VirtualListSetBindSlotHandlerHandlerNativeCallback(long arg0, int arg1, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void VirtualListSetRecycleSlotHandlerHandlerNativeCallback(long arg0, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void VirtualListSetScrolledHandlerHandlerNativeCallback(double arg0, double arg1, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void VirtualListSetTeardownSlotHandlerHandlerNativeCallback(long arg0, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_virtual_list_is_vertical(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_virtual_list_get_estimated_item_extent(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_virtual_list_get_spacing(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_virtual_list_get_item_count(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_point_t native_virtual_list_get_scroll_offset(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_rectangle_t native_virtual_list_get_slot_frame(ulong self, long slotId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_virtual_list_create();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_reload_data(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_scroll_to_index(ulong self, int index, [MarshalAs(UnmanagedType.I1)] bool animated);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_bind_slot_handler(ulong self, VirtualListSetBindSlotHandlerHandlerNativeCallback? handler, IntPtr handler_user_data, ReleaseUserDataNativeCallback handler_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_estimated_item_extent(ulong self, double extent);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_item_count(ulong self, int count);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_recycle_slot_handler(ulong self, VirtualListSetRecycleSlotHandlerHandlerNativeCallback? handler, IntPtr handler_user_data, ReleaseUserDataNativeCallback handler_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_scrolled_handler(ulong self, VirtualListSetScrolledHandlerHandlerNativeCallback? handler, IntPtr handler_user_data, ReleaseUserDataNativeCallback handler_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_slot_content_view(ulong self, long slotId, ulong contentView);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_slot_extent(ulong self, long slotId, double extent);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_spacing(ulong self, double spacing);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_teardown_slot_handler(ulong self, VirtualListSetTeardownSlotHandlerHandlerNativeCallback? handler, IntPtr handler_user_data, ReleaseUserDataNativeCallback handler_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_virtual_list_set_vertical(ulong self, [MarshalAs(UnmanagedType.I1)] bool isVertical);
}

