// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ContactPickStatus
{
    Ok = 0,
    Cancelled = 1,
    Failed = 2,
    Unsupported = 3,
}

/// <summary>Owned handle to a native PickedContact.</summary>
public sealed partial class PickedContact : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public PickedContact(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~PickedContact() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_picked_contact_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_picked_contact_free); GC.SuppressFinalize(this); }

    public string? Identifier => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_picked_contact_get_identifier(__h)));

    public string? DisplayName => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_picked_contact_get_display_name(__h)));

    public string[] PhoneNumbers
    {
        get
        {
            try
            {
                var rawResult = Interop.native_picked_contact_get_phone_numbers(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string[] Emails
    {
        get
        {
            try
            {
                var rawResult = Interop.native_picked_contact_get_emails(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

/// <summary>Owned handle to a native ContactPickSession.</summary>
public sealed partial class ContactPickSession : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public ContactPickSession(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~ContactPickSession() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_contact_pick_session_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_contact_pick_session_free); GC.SuppressFinalize(this); }

    public ContactPickStatus Status => Interop.WithHandle(this, NativeHandle, __h => (ContactPickStatus)Interop.native_contact_pick_session_get_status(__h));

    public string? ErrorMessage => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_contact_pick_session_get_error_message(__h)));

    public PickedContact[] Contacts
    {
        get
        {
            try
            {
                var rawResult = Interop.native_contact_pick_session_get_contacts(NativeHandle);
                var count = rawResult.picked_contacts == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new PickedContact[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new PickedContact((ulong)Marshal.ReadInt64(rawResult.picked_contacts, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_picked_contact_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

public sealed partial class ContactPicker
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static ContactPicker Shared { get; } = new ContactPicker();
    private ContactPicker() { }

    public bool IsSupported() => Interop.native_contact_picker_is_supported();

    public void PickContacts(bool allowMultiple, Action<ContactPickSession?> callback)
    {
        ContactPickerPickContactsCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained0 = arg0 == 0 ? 0UL : Interop.native_handle_retain(arg0); callback(retained0 == 0 ? null : new ContactPickSession(retained0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_contact_picker_pick_contacts(allowMultiple, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

}

