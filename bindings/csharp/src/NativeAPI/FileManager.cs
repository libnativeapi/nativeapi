// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum FilePathKind
{
    Unknown = 0,
    File = 1,
    Directory = 2,
}

public enum FileReadTextStatus
{
    Ok = 0,
    InvalidPath = 1,
    NotFound = 2,
    PermissionDenied = 3,
    TooLarge = 4,
    InvalidUtf8 = 5,
    NotAFile = 6,
    IoError = 7,
    Unsupported = 8,
}

public struct FileReadTextResult
{
    public FileReadTextStatus Status;
    public string? Content;

    public FileReadTextResult(FileReadTextStatus status, string? content)
    {
        Status = status;
        Content = content;
    }

    internal static FileReadTextResult FromRaw(in native_file_read_text_result_t raw)
    {
        return new FileReadTextResult((FileReadTextStatus)raw.status, Marshal.PtrToStringUTF8(raw.content));
    }

    internal native_file_read_text_result_t ToRaw()
    {
        var raw = new native_file_read_text_result_t();
        raw.status = (int)Status;
        raw.content = Marshal.StringToCoTaskMemUTF8(Content);
        return raw;
    }

    internal static void ReleaseRaw(ref native_file_read_text_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.content);
        raw.content = IntPtr.Zero;
    }
}

public struct DiskSpace
{
    public bool Success;
    public ulong TotalBytes;
    public ulong UsedBytes;
    public ulong AvailableBytes;

    public DiskSpace(bool success, ulong totalBytes, ulong usedBytes, ulong availableBytes)
    {
        Success = success;
        TotalBytes = totalBytes;
        UsedBytes = usedBytes;
        AvailableBytes = availableBytes;
    }

    internal static DiskSpace FromRaw(in native_disk_space_t raw)
    {
        return new DiskSpace(raw.success != 0, raw.total_bytes, raw.used_bytes, raw.available_bytes);
    }

    internal native_disk_space_t ToRaw()
    {
        var raw = new native_disk_space_t();
        raw.success = (byte)(Success ? 1 : 0);
        raw.total_bytes = TotalBytes;
        raw.used_bytes = UsedBytes;
        raw.available_bytes = AvailableBytes;
        return raw;
    }
}

public struct FileImportResult
{
    public FileReadTextStatus Status;
    public string? LocalPath;
    public string? DisplayName;
    public string? MimeType;
    public long ByteSize;

    public FileImportResult(FileReadTextStatus status, string? localPath, string? displayName, string? mimeType, long byteSize)
    {
        Status = status;
        LocalPath = localPath;
        DisplayName = displayName;
        MimeType = mimeType;
        ByteSize = byteSize;
    }

    internal static FileImportResult FromRaw(in native_file_import_result_t raw)
    {
        return new FileImportResult((FileReadTextStatus)raw.status, Marshal.PtrToStringUTF8(raw.local_path), Marshal.PtrToStringUTF8(raw.display_name), Marshal.PtrToStringUTF8(raw.mime_type), raw.byte_size);
    }

    internal native_file_import_result_t ToRaw()
    {
        var raw = new native_file_import_result_t();
        raw.status = (int)Status;
        raw.local_path = Marshal.StringToCoTaskMemUTF8(LocalPath);
        raw.display_name = Marshal.StringToCoTaskMemUTF8(DisplayName);
        raw.mime_type = Marshal.StringToCoTaskMemUTF8(MimeType);
        raw.byte_size = ByteSize;
        return raw;
    }

    internal static void ReleaseRaw(ref native_file_import_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.local_path);
        raw.local_path = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.display_name);
        raw.display_name = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.mime_type);
        raw.mime_type = IntPtr.Zero;
    }
}

/// <summary>One FileWatchEvent, in its concrete form.</summary>
public abstract record FileWatchEvent
{
    private FileWatchEvent() { }

    public sealed record Changed(uint WatchId, string? Path) : FileWatchEvent;

    internal static FileWatchEvent? FromRaw(in native_file_watch_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Changed(raw.watch_id, Marshal.PtrToStringUTF8(raw.path));
            default: return null;
        }
    }
}

public sealed partial class FileManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static FileManager Shared { get; } = new FileManager();
    private FileManager() { }

    public bool IsSupported() => Interop.native_file_manager_is_supported();

    public FilePathKind GetPathKind(string path)
    {
        if (path is null || !Interop.ValidUtf8String(path)) return FilePathKind.Unknown;
        var rawResult = Interop.native_file_manager_get_path_kind(path);
        return (FilePathKind)rawResult;
    }

    public bool IsDiskSpaceSupported() => Interop.native_file_manager_is_disk_space_supported();

    public string[] GetDiskMountPoints()
    {
        var rawResult = Interop.native_file_manager_get_disk_mount_points();
        return Interop.ConsumeStringList(ref rawResult);
    }

    public DiskSpace GetDiskSpaceForPath(string path) => DiskSpace.FromRaw(Interop.native_file_manager_get_disk_space_for_path(path));

    public bool IsDirectoryWatchingSupported() => Interop.native_file_manager_is_directory_watching_supported();

    public bool Reveal(string path) => Interop.native_file_manager_reveal(path);

    public bool OpenPath(string path) => Interop.native_file_manager_open_path(path);

    public bool MoveToTrash(string path) => Interop.native_file_manager_move_to_trash(path);

    public bool OpenPathWithApplication(string path, string applicationPath) => Interop.native_file_manager_open_path_with_application(path, applicationPath);

    public uint WatchDirectory(string path) => Interop.native_file_manager_watch_directory(path);

    public bool UnwatchDirectory(uint watchId) => Interop.native_file_manager_unwatch_directory(watchId);

    public bool IsWatchingDirectory(uint watchId) => Interop.native_file_manager_is_watching_directory(watchId);

    public FileReadTextResult ReadUtf8TextFile(string path, ulong maxBytes)
    {
        var rawResult = Interop.native_file_manager_read_utf8_text_file(path, new CULong(checked((nuint)maxBytes)));
        var result = FileReadTextResult.FromRaw(in rawResult);
        Interop.native_file_read_text_result_free(ref rawResult);
        return result;
    }

    public bool WritePrivateUtf8TextFileAtomically(string path, string text) => Interop.native_file_manager_write_private_utf8_text_file_atomically(path, text);

    public string? GetUserConfigDirectory() => Interop.ConsumeString(Interop.native_file_manager_get_user_config_directory());

    public string? GetUserStateDirectory() => Interop.ConsumeString(Interop.native_file_manager_get_user_state_directory());

    public string? GetDocumentsDirectory() => Interop.ConsumeString(Interop.native_file_manager_get_documents_directory());

    public string? GetCacheDirectory() => Interop.ConsumeString(Interop.native_file_manager_get_cache_directory());

    public string? GetTempDirectory() => Interop.ConsumeString(Interop.native_file_manager_get_temp_directory());

    public void ImportUriToCacheAsync(string uri, Action<FileImportResult> callback)
    {
        FileManagerImportUriToCacheAsyncCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_file_import_result_t>(arg0); callback(FileImportResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_file_manager_import_uri_to_cache_async(uri, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void ExportFileToUriAsync(string sourcePath, string destinationUri, Action<bool> callback)
    {
        FileManagerExportFileToUriAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
        Interop.native_file_manager_export_file_to_uri_async(sourcePath, destinationUri, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    /// <summary>Registers <paramref name="callback"/> for every FileWatchEvent this FileManager emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<FileWatchEvent> callback)
    {
        FileWatchEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = FileWatchEvent.FromRaw(Marshal.PtrToStructure<native_file_watch_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_file_manager_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_file_manager_remove_listener(listenerId);
    }

}

