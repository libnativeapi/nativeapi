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
    public FileDialog(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~FileDialog() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_file_dialog_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_file_dialog_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new FileDialog; returns null if the native side failed.</summary>
    public static FileDialog? Create(FileDialogMode mode) => Interop.WrapOwned(Interop.native_file_dialog_create((int)mode), static __h => new FileDialog(__h));

    public static bool IsSupported() => Interop.native_file_dialog_is_supported();

    public static bool IsModeSupported(FileDialogMode mode) => Interop.native_file_dialog_is_mode_supported((int)mode);

    public bool SetParentWindow(Window? window) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_set_parent_window(__h, window?.NativeHandle ?? 0));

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

    public bool SetSuggestedFileName(string name) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_set_suggested_file_name(__h, name));

    public bool SetPrompt(string prompt) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_set_prompt(__h, prompt));

    public string? Prompt => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_file_dialog_get_prompt(__h)));

    public bool SetMessage(string message) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_set_message(__h, message));

    public string? Message => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_file_dialog_get_message(__h)));

    public bool SetCanCreateDirectories(bool canCreateDirectories) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_set_can_create_directories(__h, canCreateDirectories));

    public bool CanCreateDirectories => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_get_can_create_directories(__h));

    public DialogModality Modality => Interop.WithHandle(this, NativeHandle, __h => (DialogModality)Interop.native_file_dialog_get_modality(__h));

    public void SetModality(DialogModality modality) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_set_modality(__h, (int)modality));

    public bool Open() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_open(__h));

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

    public bool Close() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_close(__h));

    public FileDialogResult Result => Interop.WithHandle(this, NativeHandle, __h => (FileDialogResult)Interop.native_file_dialog_get_result(__h));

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

    public ulong SelectedFileCount => Interop.WithHandle(this, NativeHandle, __h => (ulong)Interop.native_file_dialog_get_selected_file_count(__h).Value);

    public string? GetSelectedFileName(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_file_dialog_get_selected_file_name(__h, new CULong(checked((nuint)index)))));

    public string? GetSelectedFileMimeType(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_file_dialog_get_selected_file_mime_type(__h, new CULong(checked((nuint)index)))));

    public string? GetSelectedFileDataBase64(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_file_dialog_get_selected_file_data_base64(__h, new CULong(checked((nuint)index)))));

    public long GetSelectedFileSize(ulong index) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_get_selected_file_size(__h, new CULong(checked((nuint)index))));

    public void CopySelectedFileToPathAsync(ulong index, string destinationPath, Action<bool> callback)
    {
        try
        {
            FileDialogCopySelectedFileToPathAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_file_dialog_copy_selected_file_to_path_async(NativeHandle, new CULong(checked((nuint)index)), destinationPath, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void WriteSavedFileFromPathAsync(string sourcePath, Action<bool> callback)
    {
        try
        {
            FileDialogWriteSavedFileFromPathAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_file_dialog_write_saved_file_from_path_async(NativeHandle, sourcePath, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ClearSelectedFiles() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_file_dialog_clear_selected_files(__h));

    public string? LastError => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_file_dialog_get_last_error(__h)));

}

