// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum BiometricType
{
    None = 0,
    Fingerprint = 1,
    Face = 2,
    Iris = 3,
    Optic = 4,
}

public enum BiometricAvailability
{
    Unknown = 0,
    Available = 1,
    NoHardware = 2,
    HardwareUnavailable = 3,
    NotEnrolled = 4,
    PasscodeNotSet = 5,
    SecurityUpdateRequired = 6,
}

public enum BiometricAuthStatus
{
    Authenticated = 0,
    UserCanceled = 1,
    SystemCanceled = 2,
    FallbackRequested = 3,
    NotAvailable = 4,
    NotEnrolled = 5,
    PasscodeNotSet = 6,
    Lockout = 7,
    LockoutPermanent = 8,
    Failed = 9,
}

public struct BiometricAuthOptions
{
    public string? Title;
    public string? Subtitle;
    public string? FallbackButtonTitle;
    public bool AllowDeviceCredential;
    public bool IsConfirmationRequired;

    public BiometricAuthOptions(string? title, string? subtitle, string? fallbackButtonTitle, bool allowDeviceCredential, bool isConfirmationRequired)
    {
        Title = title;
        Subtitle = subtitle;
        FallbackButtonTitle = fallbackButtonTitle;
        AllowDeviceCredential = allowDeviceCredential;
        IsConfirmationRequired = isConfirmationRequired;
    }

    internal static BiometricAuthOptions FromRaw(in native_biometric_auth_options_t raw)
    {
        return new BiometricAuthOptions(Marshal.PtrToStringUTF8(raw.title), Marshal.PtrToStringUTF8(raw.subtitle), Marshal.PtrToStringUTF8(raw.fallback_button_title), raw.allow_device_credential != 0, raw.is_confirmation_required != 0);
    }

    internal native_biometric_auth_options_t ToRaw()
    {
        var raw = new native_biometric_auth_options_t();
        raw.title = Marshal.StringToCoTaskMemUTF8(Title);
        raw.subtitle = Marshal.StringToCoTaskMemUTF8(Subtitle);
        raw.fallback_button_title = Marshal.StringToCoTaskMemUTF8(FallbackButtonTitle);
        raw.allow_device_credential = (byte)(AllowDeviceCredential ? 1 : 0);
        raw.is_confirmation_required = (byte)(IsConfirmationRequired ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_biometric_auth_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.title);
        raw.title = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.subtitle);
        raw.subtitle = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.fallback_button_title);
        raw.fallback_button_title = IntPtr.Zero;
    }
}

public struct BiometricAuthResult
{
    public BiometricAuthStatus Status;
    public bool IsAuthenticated;
    public string? ErrorMessage;

    public BiometricAuthResult(BiometricAuthStatus status, bool isAuthenticated, string? errorMessage)
    {
        Status = status;
        IsAuthenticated = isAuthenticated;
        ErrorMessage = errorMessage;
    }

    internal static BiometricAuthResult FromRaw(in native_biometric_auth_result_t raw)
    {
        return new BiometricAuthResult((BiometricAuthStatus)raw.status, raw.is_authenticated != 0, Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_biometric_auth_result_t ToRaw()
    {
        var raw = new native_biometric_auth_result_t();
        raw.status = (int)Status;
        raw.is_authenticated = (byte)(IsAuthenticated ? 1 : 0);
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_biometric_auth_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

public sealed partial class BiometricAuth
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static BiometricAuth Shared { get; } = new BiometricAuth();
    private BiometricAuth() { }

    public bool IsSupported() => Interop.native_biometric_auth_is_supported();

    public BiometricAvailability GetAvailability() => (BiometricAvailability)Interop.native_biometric_auth_get_availability();

    public bool IsDeviceCredentialAvailable() => Interop.native_biometric_auth_is_device_credential_available();

    public BiometricType[] GetAvailableTypes()
    {
        var rawResult = Interop.native_biometric_auth_get_available_types();
        var count = rawResult.values == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
        var items = new BiometricType[count];
        for (var i = 0; i < count; i++)
        {
            items[i] = (BiometricType)Marshal.ReadInt32(rawResult.values, i * sizeof(int));
        }
        Interop.native_biometric_type_list_free(ref rawResult);
        return items;
    }

    public ulong Authenticate(string reason, BiometricAuthOptions options, Action<BiometricAuthResult> callback)
    {
        native_biometric_auth_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            BiometricAuthAuthenticateCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_biometric_auth_result_t>(arg0); callback(BiometricAuthResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            var rawResult = Interop.native_biometric_auth_authenticate(reason, rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) BiometricAuthOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public bool CancelAuthentication(ulong requestId) => Interop.native_biometric_auth_cancel_authentication(requestId);

    public bool IsAuthenticationPending(ulong requestId) => Interop.native_biometric_auth_is_authentication_pending(requestId);

}

