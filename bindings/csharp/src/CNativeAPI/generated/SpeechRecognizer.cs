// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;

namespace CNativeAPI;

[StructLayout(LayoutKind.Sequential)]
public struct native_speech_authorization_result_t
{
    public int status;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_speech_recognition_options_t
{
    public IntPtr language;
    public byte report_partial_results;
    public byte enable_audio_level;
}

[StructLayout(LayoutKind.Sequential)]
public struct native_speech_recognizer_event_t
{
    public int type;
    public DataUnion data;

    [StructLayout(LayoutKind.Explicit)]
    public struct DataUnion
    {
        [FieldOffset(0)] public SpeechRecognitionPartialData speech_recognition_partial;
        [FieldOffset(0)] public SpeechRecognitionFinalData speech_recognition_final;
        [FieldOffset(0)] public SpeechRecognitionAudioLevelData speech_recognition_audio_level;
        [FieldOffset(0)] public SpeechRecognitionInterruptedData speech_recognition_interrupted;
        [FieldOffset(0)] public SpeechRecognitionFailedData speech_recognition_failed;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SpeechRecognitionPartialData
    {
        public IntPtr transcript;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SpeechRecognitionFinalData
    {
        public IntPtr transcript;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SpeechRecognitionAudioLevelData
    {
        public double level;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SpeechRecognitionInterruptedData
    {
        public IntPtr partial_transcript;
    }

    [StructLayout(LayoutKind.Sequential)]
    public struct SpeechRecognitionFailedData
    {
        public int error_code;
        public IntPtr error_message;
        public IntPtr partial_transcript;
    }
}

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void SpeechRecognizerEventNativeCallback(IntPtr evt, IntPtr userData);

[UnmanagedFunctionPointer(CallingConvention.Cdecl)]
public delegate void SpeechRecognizerRequestAuthorizationCallbackNativeCallback(IntPtr arg0, ulong delivery, IntPtr userData);

public static partial class Interop
{
    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_speech_recognizer_is_listening(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_speech_recognizer_is_supported();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_speech_recognizer_remove_listener(ulong self, ulong listenerId);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool native_speech_recognizer_start(ulong self, native_speech_recognition_options_t options);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr native_speech_recognizer_get_transcript(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern double native_speech_recognizer_get_audio_level(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern int native_speech_recognizer_get_authorization_status(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_speech_recognizer_add_listener(ulong self, SpeechRecognizerEventNativeCallback callback, IntPtr userData, ReleaseUserDataNativeCallback releaseUserData);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong native_speech_recognizer_create();

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_speech_recognition_options_free(ref native_speech_recognition_options_t value);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_speech_recognizer_cancel(ulong self);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_speech_recognizer_free(ulong handle);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_speech_recognizer_request_authorization(ulong self, SpeechRecognizerRequestAuthorizationCallbackNativeCallback callback, IntPtr callback_user_data, ReleaseUserDataNativeCallback callback_release_user_data);

    [DllImport(Libraries.NativeApi, CallingConvention = CallingConvention.Cdecl)]
    public static extern void native_speech_recognizer_stop(ulong self);
}

