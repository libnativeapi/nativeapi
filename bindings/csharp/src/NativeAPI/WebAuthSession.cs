// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum WebAuthStatus
{
    Completed = 0,
    UserCanceled = 1,
    InvalidUrl = 2,
    PresentationContextMissing = 3,
    SessionAlreadyActive = 4,
    BrowserUnavailable = 5,
    Failed = 6,
}

public struct WebAuthResult
{
    public WebAuthStatus Status;
    public string? CallbackUrl;
    public string? ErrorMessage;

    public WebAuthResult(WebAuthStatus status, string? callbackUrl, string? errorMessage)
    {
        Status = status;
        CallbackUrl = callbackUrl;
        ErrorMessage = errorMessage;
    }

    internal static WebAuthResult FromRaw(in native_web_auth_result_t raw)
    {
        return new WebAuthResult((WebAuthStatus)raw.status, Marshal.PtrToStringUTF8(raw.callback_url), Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_web_auth_result_t ToRaw()
    {
        var raw = new native_web_auth_result_t();
        raw.status = (int)Status;
        raw.callback_url = Marshal.StringToCoTaskMemUTF8(CallbackUrl);
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_web_auth_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.callback_url);
        raw.callback_url = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

/// <summary>Owned handle to a native WebAuthSession.</summary>
public sealed partial class WebAuthSession : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public WebAuthSession(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~WebAuthSession() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_web_auth_session_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_web_auth_session_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new WebAuthSession; returns null if the native side failed.</summary>
    public static WebAuthSession? Create(string authUrl, string callbackScheme) => Interop.WrapOwned(Interop.native_web_auth_session_create(authUrl, callbackScheme), static __h => new WebAuthSession(__h));

    public static bool IsSupported() => Interop.native_web_auth_session_is_supported();

    public static bool IsEphemeralSupported() => Interop.native_web_auth_session_is_ephemeral_supported();

    public string? AuthUrl => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_web_auth_session_get_auth_url(__h)));

    public string? CallbackScheme => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_web_auth_session_get_callback_scheme(__h)));

    public void SetCallbackHttpsTarget(string host, string path) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_web_auth_session_set_callback_https_target(__h, host, path));

    public string? CallbackHttpsHost => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_web_auth_session_get_callback_https_host(__h)));

    public string? CallbackHttpsPath => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_web_auth_session_get_callback_https_path(__h)));

    public void SetPrefersEphemeral(bool isEphemeral) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_web_auth_session_set_prefers_ephemeral(__h, isEphemeral));

    public bool IsPrefersEphemeral => Interop.WithHandle(this, NativeHandle, __h => Interop.native_web_auth_session_is_prefers_ephemeral(__h));

    public void SetParentWindow(Window? window) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_web_auth_session_set_parent_window(__h, window?.NativeHandle ?? 0));

    public Window? ParentWindow => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_web_auth_session_get_parent_window(__h), static __h => new Window(__h)));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_web_auth_session_is_active(__h));

    public bool Start(Action<WebAuthResult> callback)
    {
        try
        {
            WebAuthSessionStartCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_web_auth_result_t>(arg0); callback(WebAuthResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            var rawResult = Interop.native_web_auth_session_start(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Cancel() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_web_auth_session_cancel(__h));

}

