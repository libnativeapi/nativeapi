// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_frontmost_application_t
{
    public CULong process_id;
    public IntPtr identifier;
    public IntPtr name;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_application_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public ExitingData exiting;
        [FieldOffset(0)] public QuitRequestedData quit_requested;
        [FieldOffset(0)] public SystemBrightnessChangedData system_brightness_changed;
        [FieldOffset(0)] public SecondInstanceData second_instance;
        [FieldOffset(0)] public ReopenedData reopened;
        [FieldOffset(0)] public SystemShutdownData system_shutdown;
        [FieldOffset(0)] public SystemSessionChangedData system_session_changed;
        [FieldOffset(0)] public LifecyclePhaseChangedData lifecycle_phase_changed;
        [FieldOffset(0)] public MemoryWarningData memory_warning;
        [FieldOffset(0)] public LocaleChangedData locale_changed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ExitingData
    {
        public int exit_code;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct QuitRequestedData
    {
        public ulong request;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SystemBrightnessChangedData
    {
        public int brightness;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SecondInstanceData
    {
        public native_string_list_t arguments;
        public IntPtr working_directory;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct ReopenedData
    {
        public byte has_visible_windows;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SystemShutdownData
    {
        public int shutdown_reason;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SystemSessionChangedData
    {
        public int session_change_reason;
        public int session_id;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct LifecyclePhaseChangedData
    {
        public int phase;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct MemoryWarningData
    {
        public int level;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct LocaleChangedData
    {
        public IntPtr locale;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void ApplicationEventNativeCallback(IntPtr evt, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_deactivate();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_has_single_instance_lock();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_hide();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_is_active();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_is_running();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_is_single_instance();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_is_visible();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_request_single_instance_lock([MarshalAs(UnmanagedType.LPUTF8Str)] string? identifier, native_string_list_t arguments);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_badge_label([MarshalAs(UnmanagedType.LPUTF8Str)] string? label);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_brightness(int brightness);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_dock_icon_visible([MarshalAs(UnmanagedType.I1)] bool visible);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_icon([MarshalAs(UnmanagedType.LPUTF8Str)] string? iconPath);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_log_file([MarshalAs(UnmanagedType.LPUTF8Str)] string? path);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_menu_bar(ulong menu);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_progress_bar(double progress);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_set_terminate_after_last_window_closed([MarshalAs(UnmanagedType.I1)] bool isEnabled);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_should_terminate_after_last_window_closed();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_application_show();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_application_get_badge_label();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_application_get_log_file();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_application_get_system_locale();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_application_get_lifecycle_phase();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_application_get_log_level();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_application_get_system_brightness();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_application_run();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_application_run_with_window(ulong window);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_frontmost_application_t native_application_get_frontmost_application();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_window_list_t native_application_get_all_windows();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_application_add_listener(ApplicationEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_application_get_primary_window();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_application_quit(int exitCode);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_application_release_single_instance_lock();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_application_set_log_level(int level);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_application_set_primary_window(ulong window);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_frontmost_application_free(ref native_frontmost_application_t value);
}

