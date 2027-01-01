// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum MessageDialogResult
{
    None = 0,
    Primary = 1,
    Secondary = 2,
    Close = 3,
}

/// <summary>Owned handle to a native MessageDialog.</summary>
public sealed partial class MessageDialog : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public MessageDialog(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~MessageDialog() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_message_dialog_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_message_dialog_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new MessageDialog; returns null if the native side failed.</summary>
    public static MessageDialog? Create(string title, string message) => Interop.WrapOwned(Interop.native_message_dialog_create(title, message), static __h => new MessageDialog(__h));

    public static bool IsExtendedSupported() => Interop.native_message_dialog_is_extended_supported();

    public bool SetButtons(string primary, string secondary, string close) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_buttons(__h, primary, secondary, close));

    public bool SetDefaultButton(MessageDialogResult button) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_default_button(__h, (int)button));

    public bool SetParentWindow(Window? window) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_parent_window(__h, window?.NativeHandle ?? 0));

    public MessageDialogResult Result => Interop.WithHandle(this, NativeHandle, __h => (MessageDialogResult)Interop.native_message_dialog_get_result(__h));

    public bool IsOpen => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_is_open(__h));

    public bool SetInputEnabled(bool enabled) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_input_enabled(__h, enabled));

    public bool SetInputText(string text) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_input_text(__h, text));

    public string? InputText => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_message_dialog_get_input_text(__h)));

    public bool SetCheckbox(string label, bool @checked) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_checkbox(__h, label, @checked));

    public bool IsCheckboxChecked => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_is_checkbox_checked(__h));

    public bool SetProgress(double value) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_progress(__h, value));

    public void SetTitle(string title) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_title(__h, title));

    public string? Title => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_message_dialog_get_title(__h)));

    public void SetMessage(string message) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_message(__h, message));

    public string? Message => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_message_dialog_get_message(__h)));

    public DialogModality Modality => Interop.WithHandle(this, NativeHandle, __h => (DialogModality)Interop.native_message_dialog_get_modality(__h));

    public void SetModality(DialogModality modality) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_set_modality(__h, (int)modality));

    public bool Open() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_open(__h));

    public void OpenAsync(Action<bool> callback)
    {
        try
        {
            MessageDialogOpenAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_message_dialog_open_async(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Close() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_message_dialog_close(__h));

}

