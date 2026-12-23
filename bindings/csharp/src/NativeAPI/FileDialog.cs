// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum FileDialogMode
{
    OpenFile = 0,
    OpenFiles = 1,
    SaveFile = 2,
    SelectFolder = 3,
    SelectFolders = 4,
}

public enum FileDialogResult
{
    None = 0,
    Accepted = 1,
    Cancelled = 2,
    Failed = 3,
    PermissionDenied = 4,
    Unsupported = 5,
}

/// <summary>Owned handle to a native FileDialog.</summary>
public sealed partial class FileDialog : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public FileDialog(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~FileDialog() => ReleaseHandle(finalizing: true);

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
                Interop.native_file_dialog_free(handle);
            }
        }
    }

    /// <summary>Creates a new FileDialog; returns null if the native side failed.</summary>
    public static FileDialog? Create(FileDialogMode mode)
    {
        var handle = Interop.native_file_dialog_create((int)mode);
        return handle == 0 ? null : new FileDialog(handle);
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_file_dialog_is_supported();
        return rawResult;
    }

    public static bool IsModeSupported(FileDialogMode mode)
    {
        var rawResult = Interop.native_file_dialog_is_mode_supported((int)mode);
        return rawResult;
    }

    public bool SetParentWindow(Window? window)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_set_parent_window(NativeHandle, window?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetFileTypes(IReadOnlyList<string> extensions)
    {
        IntPtr[]? itemsExtensions = null;
        var blockExtensions = IntPtr.Zero;
        try
        {
            itemsExtensions = Interop.AllocUtf8Array(extensions);
            blockExtensions = Interop.AllocPointerArray(itemsExtensions);
            var listExtensions = new native_string_list_t { items = blockExtensions, count = new CLong(itemsExtensions.Length) };
            var rawResult = Interop.native_file_dialog_set_file_types(NativeHandle, listExtensions);
            return rawResult;
        }
        finally
        {
            if (itemsExtensions is not null) Interop.FreeUtf8Array(itemsExtensions);
            if (blockExtensions != IntPtr.Zero) Marshal.FreeHGlobal(blockExtensions);
            GC.KeepAlive(this);
        }
    }

    public bool SetSuggestedFileName(string name)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_set_suggested_file_name(NativeHandle, name);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SetPrompt(string prompt)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_set_prompt(NativeHandle, prompt);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? Prompt
    {
        get
        {
            try
            {
                var rawResult = Interop.native_file_dialog_get_prompt(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetMessage(string message)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_set_message(NativeHandle, message);
            return rawResult;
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
                var rawResult = Interop.native_file_dialog_get_message(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool SetCanCreateDirectories(bool canCreateDirectories)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_set_can_create_directories(NativeHandle, canCreateDirectories);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool CanCreateDirectories
    {
        get
        {
            try
            {
                var rawResult = Interop.native_file_dialog_get_can_create_directories(NativeHandle);
                return rawResult;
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
                var rawResult = Interop.native_file_dialog_get_modality(NativeHandle);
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
            Interop.native_file_dialog_set_modality(NativeHandle, (int)modality);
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
            var rawResult = Interop.native_file_dialog_open(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void OpenAsync(Action<bool> callback)
    {
        try
        {
            FileDialogOpenAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_file_dialog_open_async(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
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
            var rawResult = Interop.native_file_dialog_close(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public FileDialogResult Result
    {
        get
        {
            try
            {
                var rawResult = Interop.native_file_dialog_get_result(NativeHandle);
                return (FileDialogResult)rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string[] Paths
    {
        get
        {
            try
            {
                var rawResult = Interop.native_file_dialog_get_paths(NativeHandle);
                return Interop.ConsumeStringList(ref rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public ulong SelectedFileCount
    {
        get
        {
            try
            {
                var rawResult = Interop.native_file_dialog_get_selected_file_count(NativeHandle);
                return (ulong)rawResult.Value;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? GetSelectedFileName(ulong index)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_get_selected_file_name(NativeHandle, new CULong(checked((nuint)index)));
            return Interop.ConsumeString(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? GetSelectedFileMimeType(ulong index)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_get_selected_file_mime_type(NativeHandle, new CULong(checked((nuint)index)));
            return Interop.ConsumeString(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? GetSelectedFileDataBase64(ulong index)
    {
        try
        {
            var rawResult = Interop.native_file_dialog_get_selected_file_data_base64(NativeHandle, new CULong(checked((nuint)index)));
            return Interop.ConsumeString(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ClearSelectedFiles()
    {
        try
        {
            Interop.native_file_dialog_clear_selected_files(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public string? LastError
    {
        get
        {
            try
            {
                var rawResult = Interop.native_file_dialog_get_last_error(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

