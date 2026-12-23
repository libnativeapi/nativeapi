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
    public Image(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Image() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_image_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_image_free); GC.SuppressFinalize(this); }

    public static Image? FromFile(string filePath) => Interop.WrapOwned(Interop.native_image_from_file(filePath), static __h => new Image(__h));

    public static Image? FromBase64(string base64Data) => Interop.WrapOwned(Interop.native_image_from_base64(base64Data), static __h => new Image(__h));

    public Size Size => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_image_get_size(__h)));

    public string? Format => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_image_get_format(__h)));

    public string? ToBase64() => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_image_to_base64(__h)));

    public bool SaveToFile(string filePath) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_image_save_to_file(__h, filePath));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_image_get_native_object);

}

