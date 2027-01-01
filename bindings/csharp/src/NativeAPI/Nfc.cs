// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum NfcTnfType
{
    Empty = 0,
    WellKnown = 1,
    MimeMedia = 2,
    AbsoluteUri = 3,
    External = 4,
    Unknown = 5,
    Unchanged = 6,
}

public enum NfcSessionStopReason
{
    UserCancelled = 0,
    Completed = 1,
    Timeout = 2,
    SystemError = 3,
    Unsupported = 4,
}

public struct NfcNdefRecord
{
    public NfcTnfType Tnf;
    public string? TypeBase64;
    public string? IdBase64;
    public string? PayloadBase64;
    public string? DecodedTextOrUri;

    public NfcNdefRecord(NfcTnfType tnf, string? typeBase64, string? idBase64, string? payloadBase64, string? decodedTextOrUri)
    {
        Tnf = tnf;
        TypeBase64 = typeBase64;
        IdBase64 = idBase64;
        PayloadBase64 = payloadBase64;
        DecodedTextOrUri = decodedTextOrUri;
    }

    internal static NfcNdefRecord FromRaw(in native_nfc_ndef_record_t raw)
    {
        return new NfcNdefRecord((NfcTnfType)raw.tnf, Marshal.PtrToStringUTF8(raw.type_base64), Marshal.PtrToStringUTF8(raw.id_base64), Marshal.PtrToStringUTF8(raw.payload_base64), Marshal.PtrToStringUTF8(raw.decoded_text_or_uri));
    }

    internal native_nfc_ndef_record_t ToRaw()
    {
        var raw = new native_nfc_ndef_record_t();
        raw.tnf = (int)Tnf;
        raw.type_base64 = Marshal.StringToCoTaskMemUTF8(TypeBase64);
        raw.id_base64 = Marshal.StringToCoTaskMemUTF8(IdBase64);
        raw.payload_base64 = Marshal.StringToCoTaskMemUTF8(PayloadBase64);
        raw.decoded_text_or_uri = Marshal.StringToCoTaskMemUTF8(DecodedTextOrUri);
        return raw;
    }

    internal static void ReleaseRaw(ref native_nfc_ndef_record_t raw)
    {
        Marshal.FreeCoTaskMem(raw.type_base64);
        raw.type_base64 = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.id_base64);
        raw.id_base64 = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.payload_base64);
        raw.payload_base64 = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.decoded_text_or_uri);
        raw.decoded_text_or_uri = IntPtr.Zero;
    }
}

/// <summary>One NfcEvent, in its concrete form.</summary>
public abstract record NfcEvent
{
    private NfcEvent() { }

    public sealed record TagDiscovered(NfcTag Tag) : NfcEvent;
    public sealed record SessionStopped(NfcSessionStopReason Reason, string? Message) : NfcEvent;

    internal static NfcEvent? FromRaw(in native_nfc_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new TagDiscovered(new NfcTag(raw.data.tag_discovered.tag, ownsHandle: false));
            case 1: return new SessionStopped((NfcSessionStopReason)raw.data.session_stopped.reason, Marshal.PtrToStringUTF8(raw.data.session_stopped.message));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native NfcTag.</summary>
public sealed partial class NfcTag : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public NfcTag(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~NfcTag() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_nfc_tag_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_nfc_tag_free); GC.SuppressFinalize(this); }

    public string? IdentifierHex => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_nfc_tag_get_identifier_hex(__h)));

    public bool IsWritable => Interop.WithHandle(this, NativeHandle, __h => Interop.native_nfc_tag_is_writable(__h));

    public int MaxCapacityBytes => Interop.WithHandle(this, NativeHandle, __h => Interop.native_nfc_tag_get_max_capacity_bytes(__h));

    public ulong RecordCount => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_nfc_tag_get_record_count(__h).Value);

    public NfcNdefRecord GetRecordAt(ulong index)
    {
        try
        {
            var rawResult = Interop.native_nfc_tag_get_record_at(NativeHandle, new CULong(checked((nuint)index)));
            var result = NfcNdefRecord.FromRaw(in rawResult);
            Interop.native_nfc_ndef_record_free(ref rawResult);
            return result;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void WriteNdef(IReadOnlyList<NfcNdefRecord> records, Action<bool> callback)
    {
        native_nfc_ndef_record_t[]? rawRecordsItems = null;
        var builtRecordsCount = 0;
        var ptrRecords = IntPtr.Zero;
        try
        {
            rawRecordsItems = new native_nfc_ndef_record_t[records.Count];
            if (records.Count > 0)
            {
                var itemSizeRecords = Marshal.SizeOf<native_nfc_ndef_record_t>();
                ptrRecords = Marshal.AllocHGlobal(itemSizeRecords * records.Count);
                for (var i = 0; i < records.Count; ++i)
                {
                    rawRecordsItems[i] = records[i].ToRaw();
                    builtRecordsCount = i + 1;
                    Marshal.StructureToPtr(rawRecordsItems[i], IntPtr.Add(ptrRecords, i * itemSizeRecords), false);
                }
            }
            NfcTagWriteNdefCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_nfc_tag_write_ndef(NativeHandle, ptrRecords, (nuint)rawRecordsItems.Length, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (rawRecordsItems is not null)
            {
                for (var i = 0; i < builtRecordsCount; ++i)
                    NfcNdefRecord.ReleaseRaw(ref rawRecordsItems[i]);
            }
            if (ptrRecords != IntPtr.Zero)
            {
                Marshal.FreeHGlobal(ptrRecords);
            }
            GC.KeepAlive(this);
        }
    }

}

public sealed partial class NfcManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static NfcManager Shared { get; } = new NfcManager();
    private NfcManager() { }

    public bool IsSupported() => Interop.native_nfc_manager_is_supported();

    public bool IsNdefWriteSupported() => Interop.native_nfc_manager_is_ndef_write_supported();

    public bool IsEnabled() => Interop.native_nfc_manager_is_enabled();

    public bool StartTagSession(string alertMessage, bool invalidateAfterFirstRead) => Interop.native_nfc_manager_start_tag_session(alertMessage, invalidateAfterFirstRead);

    public void SetSessionAlertMessage(string alertMessage) => Interop.native_nfc_manager_set_session_alert_message(alertMessage);

    public void StopTagSession() => Interop.native_nfc_manager_stop_tag_session();

    public bool IsSessionActive() => Interop.native_nfc_manager_is_session_active();

    /// <summary>Registers <paramref name="callback"/> for every NfcEvent this NfcManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<NfcEvent> callback)
    {
        NfcEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = NfcEvent.FromRaw(Marshal.PtrToStructure<native_nfc_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_nfc_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_nfc_manager_remove_listener(listenerId);
    }

}

