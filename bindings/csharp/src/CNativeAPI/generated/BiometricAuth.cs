// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_biometric_type_list_t
{
    public IntPtr values;
    public CLong count;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_biometric_auth_options_t
{
    public IntPtr title;
    public IntPtr subtitle;
    public IntPtr fallback_button_title;
    public byte allow_device_credential;
    public byte is_confirmation_required;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_biometric_auth_result_t
{
    public int status;
    public byte is_authenticated;
    public IntPtr error_message;
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void BiometricAuthAuthenticateCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_biometric_auth_cancel_authentication(ulong requestId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_biometric_auth_is_authentication_pending(ulong requestId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_biometric_auth_is_device_credential_available();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_biometric_auth_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_biometric_auth_get_availability();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern native_biometric_type_list_t native_biometric_auth_get_available_types();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_biometric_auth_authenticate([MarshalAs(UnmanagedType.LPUTF8Str)] string? reason, native_biometric_auth_options_t options, BiometricAuthAuthenticateCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_biometric_auth_options_free(ref native_biometric_auth_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_biometric_auth_result_free(ref native_biometric_auth_result_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_biometric_type_list_free(ref native_biometric_type_list_t list);
}

