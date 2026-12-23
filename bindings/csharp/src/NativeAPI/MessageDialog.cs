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

    public MessageDialog(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~MessageDialog() => ReleaseHandle(finalizing: true);

    public void Dispose()
    {
        ReleaseHandle(finalizing: false);
        GC.SuppressFinalize(this);
    }

    private void ReleaseHandle(bool finalizing)
    {
        if (!_ownsHandle)
        {
            return;
        }
        var handle = Interlocked.Exchange(ref _nativeHandle, 0);
        if (handle != 0)
        {
            if (finalizing)
            {
                Interop.native_handle_finalize_u64(handle);
            }
            else
            {
                Interop.native_message_dialog_free(handle);
            }
        }
    }

    /// <summary>Creates a new MessageDialog; returns null if the native side failed.</summary>
    public static MessageDialog? Create(string title, string message)
    {
        var handle = Interop.native_message_dialog_create(title, message);
        return handle == 0 ? null : new MessageDialog(handle);
    }

    public static bool IsExtendedSupported()
    {
        var rawResult = Interop.native_message_dialog_is_extended_supported();
        return rawResult;
    }

    public bool SetButtons(string primary, string secondary, string close)
    {
        try
        {
            var rawResult = Interop.native_message_dialog_set_buttons(NativeHandle, primary, secondary, close);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetDefaultButton(MessageDialogResult button)
    {
        try
        {
            var rawResult = Interop.native_message_dialog_set_default_button(NativeHandle, (int)button);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetParentWindow(Window? window)
    {
        try
        {
            var rawResult = Interop.native_message_dialog_set_parent_window(NativeHandle, window?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public MessageDialogResult Result
    {
        get
        {
            try
            {
                var rawResult = Interop.native_message_dialog_get_result(NativeHandle);
                return (MessageDialogResult)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsOpen
    {
        get
        {
            try
            {
                var rawResult = Interop.native_message_dialog_is_open(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetInputEnabled(bool enabled)
    {
        try
        {
            var rawResult = Interop.native_message_dialog_set_input_enabled(NativeHandle, enabled);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetInputText(string text)
    {
        try
        {
            var rawResult = Interop.native_message_dialog_set_input_text(NativeHandle, text);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? InputText
    {
        get
        {
            try
            {
                var rawResult = Interop.native_message_dialog_get_input_text(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetCheckbox(string label, bool @checked)
    {
        try
        {
            var rawResult = Interop.native_message_dialog_set_checkbox(NativeHandle, label, @checked);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsCheckboxChecked
    {
        get
        {
            try
            {
                var rawResult = Interop.native_message_dialog_is_checkbox_checked(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetProgress(double value)
    {
        try
        {
            var rawResult = Interop.native_message_dialog_set_progress(NativeHandle, value);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void SetTitle(string title)
    {
        try
        {
            Interop.native_message_dialog_set_title(NativeHandle, title);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Title
    {
        get
        {
            try
            {
                var rawResult = Interop.native_message_dialog_get_title(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetMessage(string message)
    {
        try
        {
            Interop.native_message_dialog_set_message(NativeHandle, message);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Message
    {
        get
        {
            try
            {
                var rawResult = Interop.native_message_dialog_get_message(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public DialogModality Modality
    {
        get
        {
            try
            {
                var rawResult = Interop.native_message_dialog_get_modality(NativeHandle);
                return (DialogModality)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void SetModality(DialogModality modality)
    {
        try
        {
            Interop.native_message_dialog_set_modality(NativeHandle, (int)modality);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Open()
    {
        try
        {
            var rawResult = Interop.native_message_dialog_open(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Close()
    {
        try
        {
            var rawResult = Interop.native_message_dialog_close(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

