// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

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

    public bool IsSupported()
    {
        var rawResult = Interop.native_file_manager_is_supported();
        return rawResult;
    }

    public bool IsDirectoryWatchingSupported()
    {
        var rawResult = Interop.native_file_manager_is_directory_watching_supported();
        return rawResult;
    }

    public bool Reveal(string path)
    {
        var rawResult = Interop.native_file_manager_reveal(path);
        return rawResult;
    }

    public bool OpenPath(string path)
    {
        var rawResult = Interop.native_file_manager_open_path(path);
        return rawResult;
    }

    public uint WatchDirectory(string path)
    {
        var rawResult = Interop.native_file_manager_watch_directory(path);
        return rawResult;
    }

    public bool UnwatchDirectory(uint watchId)
    {
        var rawResult = Interop.native_file_manager_unwatch_directory(watchId);
        return rawResult;
    }

    public bool IsWatchingDirectory(uint watchId)
    {
        var rawResult = Interop.native_file_manager_is_watching_directory(watchId);
        return rawResult;
    }

    public FileReadTextResult ReadUtf8TextFile(string path, ulong maxBytes)
    {
        var rawResult = Interop.native_file_manager_read_utf8_text_file(path, new CULong(checked((nuint)maxBytes)));
        var result = FileReadTextResult.FromRaw(in rawResult);
        Interop.native_file_read_text_result_free(ref rawResult);
        return result;
    }

    public string? GetUserConfigDirectory()
    {
        var rawResult = Interop.native_file_manager_get_user_config_directory();
        return Interop.ConsumeString(rawResult);
    }

    public string? GetUserStateDirectory()
    {
        var rawResult = Interop.native_file_manager_get_user_state_directory();
        return Interop.ConsumeString(rawResult);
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

