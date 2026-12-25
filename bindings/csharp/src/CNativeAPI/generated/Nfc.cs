// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_nfc_ndef_record_t
{
    public int tnf;
    public IntPtr type_base64;
    public IntPtr id_base64;
    public IntPtr payload_base64;
    public IntPtr decoded_text_or_uri;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_nfc_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public TagDiscoveredData tag_discovered;
        [FieldOffset(0)] public SessionStoppedData session_stopped;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct TagDiscoveredData
    {
        public ulong tag;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SessionStoppedData
    {
        public int reason;
        public IntPtr message;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void NfcEventNativeCallback(IntPtr evt, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void NfcTagWriteNdefCallbackNativeCallback([MarshalAs(UnmanagedType.I1)] bool arg0, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_nfc_manager_is_enabled();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_nfc_manager_is_ndef_write_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_nfc_manager_is_session_active();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_nfc_manager_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_nfc_manager_remove_listener(ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_nfc_manager_start_tag_session([MarshalAs(UnmanagedType.LPUTF8Str)] string? alertMessage, [MarshalAs(UnmanagedType.I1)] bool invalidateAfterFirstRead);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_nfc_tag_is_writable(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern CULong native_nfc_tag_get_record_count(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_nfc_tag_get_identifier_hex(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_nfc_tag_get_max_capacity_bytes(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_nfc_ndef_record_t native_nfc_tag_get_record_at(ulong self, CULong index);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_nfc_manager_add_listener(NfcEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_nfc_manager_set_session_alert_message([MarshalAs(UnmanagedType.LPUTF8Str)] string? alertMessage);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_nfc_manager_stop_tag_session();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_nfc_ndef_record_free(ref native_nfc_ndef_record_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_nfc_tag_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_nfc_tag_write_ndef(ulong self, IntPtr records, nuint records_count, NfcTagWriteNdefCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);
}

