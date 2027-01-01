// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum SpeechAuthorizationStatus
{
    NotDetermined = 0,
    Authorized = 1,
    Denied = 2,
    Unavailable = 3,
}

public enum SpeechRecognizerErrorCode
{
    None = 0,
    MicrophonePermissionDenied = 1,
    SpeechPermissionDenied = 2,
    UnsupportedPlatform = 3,
    LanguageUnsupported = 4,
    RecognizerUnavailable = 5,
    AudioInputUnavailable = 6,
    StartFailed = 7,
    Interrupted = 8,
    RecognitionFailed = 9,
}

public struct SpeechAuthorizationResult
{
    public SpeechAuthorizationStatus Status;

    public SpeechAuthorizationResult(SpeechAuthorizationStatus status)
    {
        Status = status;
    }

    internal static SpeechAuthorizationResult FromRaw(in native_speech_authorization_result_t raw)
    {
        return new SpeechAuthorizationResult((SpeechAuthorizationStatus)raw.status);
    }

    internal native_speech_authorization_result_t ToRaw()
    {
        var raw = new native_speech_authorization_result_t();
        raw.status = (int)Status;
        return raw;
    }
}

public struct SpeechRecognitionOptions
{
    public string? Language;
    public bool ReportPartialResults;
    public bool EnableAudioLevel;

    public SpeechRecognitionOptions(string? language, bool reportPartialResults, bool enableAudioLevel)
    {
        Language = language;
        ReportPartialResults = reportPartialResults;
        EnableAudioLevel = enableAudioLevel;
    }

    internal static SpeechRecognitionOptions FromRaw(in native_speech_recognition_options_t raw)
    {
        return new SpeechRecognitionOptions(Marshal.PtrToStringUTF8(raw.language), raw.report_partial_results != 0, raw.enable_audio_level != 0);
    }

    internal native_speech_recognition_options_t ToRaw()
    {
        var raw = new native_speech_recognition_options_t();
        raw.language = Marshal.StringToCoTaskMemUTF8(Language);
        raw.report_partial_results = (byte)(ReportPartialResults ? 1 : 0);
        raw.enable_audio_level = (byte)(EnableAudioLevel ? 1 : 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_speech_recognition_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.language);
        raw.language = IntPtr.Zero;
    }
}

/// <summary>One SpeechRecognizerEvent, in its concrete form.</summary>
public abstract record SpeechRecognizerEvent
{
    private SpeechRecognizerEvent() { }

    public sealed record SpeechRecognitionPartial(string? Transcript) : SpeechRecognizerEvent;
    public sealed record SpeechRecognitionFinal(string? Transcript) : SpeechRecognizerEvent;
    public sealed record SpeechRecognitionAudioLevel(double Level) : SpeechRecognizerEvent;
    public sealed record SpeechRecognitionInterrupted(string? PartialTranscript) : SpeechRecognizerEvent;
    public sealed record SpeechRecognitionFailed(SpeechRecognizerErrorCode ErrorCode, string? ErrorMessage, string? PartialTranscript) : SpeechRecognizerEvent;

    internal static SpeechRecognizerEvent? FromRaw(in native_speech_recognizer_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new SpeechRecognitionPartial(Marshal.PtrToStringUTF8(raw.data.speech_recognition_partial.transcript));
            case 1: return new SpeechRecognitionFinal(Marshal.PtrToStringUTF8(raw.data.speech_recognition_final.transcript));
            case 2: return new SpeechRecognitionAudioLevel(raw.data.speech_recognition_audio_level.level);
            case 3: return new SpeechRecognitionInterrupted(Marshal.PtrToStringUTF8(raw.data.speech_recognition_interrupted.partial_transcript));
            case 4: return new SpeechRecognitionFailed((SpeechRecognizerErrorCode)raw.data.speech_recognition_failed.error_code, Marshal.PtrToStringUTF8(raw.data.speech_recognition_failed.error_message), Marshal.PtrToStringUTF8(raw.data.speech_recognition_failed.partial_transcript));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native SpeechRecognizer.</summary>
public sealed partial class SpeechRecognizer : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public SpeechRecognizer(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~SpeechRecognizer() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_speech_recognizer_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_speech_recognizer_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new SpeechRecognizer; returns null if the native side failed.</summary>
    public static SpeechRecognizer? Create() => Interop.WrapOwned(Interop.native_speech_recognizer_create(), static __h => new SpeechRecognizer(__h));

    public static bool IsSupported() => Interop.native_speech_recognizer_is_supported();

    public SpeechAuthorizationStatus AuthorizationStatus => Interop.WithHandle(this, NativeHandle, __h => (SpeechAuthorizationStatus)Interop.native_speech_recognizer_get_authorization_status(__h));

    public void RequestAuthorization(Action<SpeechAuthorizationResult> callback)
    {
        try
        {
            SpeechRecognizerRequestAuthorizationCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_speech_authorization_result_t>(arg0); callback(SpeechAuthorizationResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_speech_recognizer_request_authorization(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Start(SpeechRecognitionOptions options)
    {
        native_speech_recognition_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_speech_recognizer_start(NativeHandle, rawOptions);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) SpeechRecognitionOptions.ReleaseRaw(ref rawOptions);
            GC.KeepAlive(this);
        }
    }

    public void Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_recognizer_stop(__h));

    public void Cancel() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_recognizer_cancel(__h));

    public bool IsListening => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_recognizer_is_listening(__h));

    public string? Transcript => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_speech_recognizer_get_transcript(__h)));

    public double AudioLevel => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_recognizer_get_audio_level(__h));

    /// <summary>Registers <paramref name="callback"/> for every SpeechRecognizerEvent this SpeechRecognizer emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<SpeechRecognizerEvent> callback)
    {
        SpeechRecognizerEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = SpeechRecognizerEvent.FromRaw(Marshal.PtrToStructure<native_speech_recognizer_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_speech_recognizer_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        try
        {
            return Interop.native_speech_recognizer_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

