// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BackgroundTaskManagerBeginTaskOnExpirationNativeCallback(IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_background_task_manager_end_task(ulong taskId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_background_task_manager_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern long native_background_task_manager_get_remaining_time_ms(ulong taskId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_background_task_manager_begin_task([MarshalAs(UnmanagedType.LPUTF8Str)] string? reason, BackgroundTaskManagerBeginTaskOnExpirationNativeCallback onExpiration, IntPtr on_expiration_user_data, ReleaseUserDataNativeCallback on_expiration_release_user_data);
}

