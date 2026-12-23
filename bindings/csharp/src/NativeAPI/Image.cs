// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

/// <summary>Owned handle to a native Image.</summary>
public sealed partial class Image : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public Image(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~Image() => ReleaseHandle(finalizing: true);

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
                Interop.native_image_free(handle);
            }
        }
    }

    public static Image? FromFile(string filePath)
    {
        var rawResult = Interop.native_image_from_file(filePath);
        return rawResult == 0 ? null : new Image(rawResult);
    }

    public static Image? FromBase64(string base64Data)
    {
        var rawResult = Interop.native_image_from_base64(base64Data);
        return rawResult == 0 ? null : new Image(rawResult);
    }

    public Size Size
    {
        get
        {
            try
            {
                var rawResult = Interop.native_image_get_size(NativeHandle);
                return Size.FromRaw(in rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? Format
    {
        get
        {
            try
            {
                var rawResult = Interop.native_image_get_format(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public string? ToBase64()
    {
        try
        {
            var rawResult = Interop.native_image_to_base64(NativeHandle);
            return Interop.ConsumeString(rawResult);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SaveToFile(string filePath)
    {
        try
        {
            var rawResult = Interop.native_image_save_to_file(NativeHandle, filePath);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject
    {
        get
        {
            try
            {
                return Interop.native_image_get_native_object(NativeHandle);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

