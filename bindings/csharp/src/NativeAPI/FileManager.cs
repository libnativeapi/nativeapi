// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using CNativeAPI;

namespace NativeAPI;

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

}

