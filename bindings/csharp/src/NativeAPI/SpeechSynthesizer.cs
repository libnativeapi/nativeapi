// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum SpeechSynthesizerState
{
    Idle = 0,
    Speaking = 1,
    Paused = 2,
}

public struct SpeechSynthesisOptions
{
    public string? Language;
    public string? VoiceId;
    public double Rate;
    public double Pitch;
    public double Volume;

    public SpeechSynthesisOptions(string? language, string? voiceId, double rate, double pitch, double volume)
    {
        Language = language;
        VoiceId = voiceId;
        Rate = rate;
        Pitch = pitch;
        Volume = volume;
    }

    internal static SpeechSynthesisOptions FromRaw(in native_speech_synthesis_options_t raw)
    {
        return new SpeechSynthesisOptions(Marshal.PtrToStringUTF8(raw.language), Marshal.PtrToStringUTF8(raw.voice_id), raw.rate, raw.pitch, raw.volume);
    }

    internal native_speech_synthesis_options_t ToRaw()
    {
        var raw = new native_speech_synthesis_options_t();
        raw.language = Marshal.StringToCoTaskMemUTF8(Language);
        raw.voice_id = Marshal.StringToCoTaskMemUTF8(VoiceId);
        raw.rate = Rate;
        raw.pitch = Pitch;
        raw.volume = Volume;
        return raw;
    }

    internal static void ReleaseRaw(ref native_speech_synthesis_options_t raw)
    {
        Marshal.FreeCoTaskMem(raw.language);
        raw.language = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.voice_id);
        raw.voice_id = IntPtr.Zero;
    }
}

/// <summary>One SpeechSynthesizerEvent, in its concrete form.</summary>
public abstract record SpeechSynthesizerEvent
{
    private SpeechSynthesizerEvent() { }

    public sealed record StateChanged(SpeechSynthesizerState State) : SpeechSynthesizerEvent;
    public sealed record Completed : SpeechSynthesizerEvent;
    public sealed record Cancelled : SpeechSynthesizerEvent;
    public sealed record Failed(string? Message) : SpeechSynthesizerEvent;

    internal static SpeechSynthesizerEvent? FromRaw(in native_speech_synthesizer_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new StateChanged((SpeechSynthesizerState)raw.data.state_changed.state);
            case 1: return new Completed();
            case 2: return new Cancelled();
            case 3: return new Failed(Marshal.PtrToStringUTF8(raw.data.failed.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native SpeechVoice.</summary>
public sealed partial class SpeechVoice : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public SpeechVoice(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~SpeechVoice() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_speech_voice_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_speech_voice_free); GC.SuppressFinalize(this); }

    public string? Id => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_speech_voice_get_id(__h)));

    public string? Name => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_speech_voice_get_name(__h)));

    public string? Language => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_speech_voice_get_language(__h)));

}

/// <summary>Owned handle to a native SpeechSynthesizer.</summary>
public sealed partial class SpeechSynthesizer : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public SpeechSynthesizer(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~SpeechSynthesizer() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_speech_synthesizer_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_speech_synthesizer_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new SpeechSynthesizer; returns null if the native side failed.</summary>
    public static SpeechSynthesizer? Create() => Interop.WrapOwned(Interop.native_speech_synthesizer_create(), static __h => new SpeechSynthesizer(__h));

    public static bool IsSupported() => Interop.native_speech_synthesizer_is_supported();

    public bool Speak(string text, SpeechSynthesisOptions options)
    {
        native_speech_synthesis_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_speech_synthesizer_speak(NativeHandle, text, rawOptions);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) SpeechSynthesisOptions.ReleaseRaw(ref rawOptions);
            GC.KeepAlive(this);
        }
    }

    public bool Stop() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_synthesizer_stop(__h));

    public bool Pause() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_synthesizer_pause(__h));

    public bool Resume() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_synthesizer_resume(__h));

    public bool IsSpeaking => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_synthesizer_is_speaking(__h));

    public bool IsPaused => Interop.WithHandle(this, NativeHandle, __h => Interop.native_speech_synthesizer_is_paused(__h));

    public SpeechSynthesizerState State => Interop.WithHandle(this, NativeHandle, __h => (SpeechSynthesizerState)Interop.native_speech_synthesizer_get_state(__h));

    public SpeechVoice[] AvailableVoices
    {
        get
        {
            try
            {
                var rawResult = Interop.native_speech_synthesizer_get_available_voices(NativeHandle);
                var count = rawResult.speech_voices == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new SpeechVoice[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new SpeechVoice((ulong)Marshal.ReadInt64(rawResult.speech_voices, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_speech_voice_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    /// <summary>Registers <paramref name="callback"/> for every SpeechSynthesizerEvent this SpeechSynthesizer emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<SpeechSynthesizerEvent> callback)
    {
        SpeechSynthesizerEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = SpeechSynthesizerEvent.FromRaw(Marshal.PtrToStructure<native_speech_synthesizer_event_t>(evt));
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
            return Interop.native_speech_synthesizer_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_speech_synthesizer_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

