// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public struct ImageRGBABuffer
{
    public int Width;
    public int Height;
    public byte[] Pixels;

    public ImageRGBABuffer(int width, int height, byte[] pixels)
    {
        Width = width;
        Height = height;
        Pixels = pixels;
    }

    internal static ImageRGBABuffer FromRaw(in native_image_rgba_buffer_t raw)
    {
        return new ImageRGBABuffer(raw.width, raw.height, Interop.ReadBytes(in raw.pixels));
    }

    internal native_image_rgba_buffer_t ToRaw()
    {
        var raw = new native_image_rgba_buffer_t();
        raw.width = Width;
        raw.height = Height;
        raw.pixels.data = Interop.AllocBytes(Pixels);
        raw.pixels.length = (nuint)(Pixels?.Length ?? 0);
        return raw;
    }

    internal static void ReleaseRaw(ref native_image_rgba_buffer_t raw)
    {
        if (raw.pixels.data != IntPtr.Zero) Marshal.FreeCoTaskMem(raw.pixels.data);
        raw.pixels = default;
    }
}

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

    public static Image? FromBytes(byte[] data)
    {
        var ptrData = IntPtr.Zero;
        try
        {
            ptrData = Interop.AllocBytes(data);
            var viewData = new native_bytes_view_t { data = ptrData, length = (nuint)(data?.Length ?? 0) };
            var rawResult = Interop.native_image_from_bytes(viewData);
            return rawResult == 0 ? null : new Image(rawResult);
        }
        finally
        {
            if (ptrData != IntPtr.Zero) Marshal.FreeCoTaskMem(ptrData);
        }
    }

    public Size Size => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_image_get_size(__h)));

    public string? Format => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_image_get_format(__h)));

    public string? ToBase64() => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_image_to_base64(__h)));

    public byte[] ToPngData() => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeBytes(Interop.native_image_to_png_data(__h)));

    public Image? MakeThumbnail(int maxPixelSize) => Interop.WithHandle(this, NativeHandle, __h => Interop.WrapOwned(Interop.native_image_make_thumbnail(__h, maxPixelSize), static __h => new Image(__h)));

    public ImageRGBABuffer DecodeOrientedRgba(int maxDimension)
    {
        try
        {
            var rawResult = Interop.native_image_decode_oriented_rgba(NativeHandle, maxDimension);
            var result = ImageRGBABuffer.FromRaw(in rawResult);
            Interop.native_image_rgba_buffer_free(ref rawResult);
            return result;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool SaveToFile(string filePath) => Interop.WithHandle(this, NativeHandle, __h => Interop.native_image_save_to_file(__h, filePath));

    /// <summary>Platform-specific native object behind this handle.</summary>
    public IntPtr NativeObject => Interop.WithHandle(this, NativeHandle, Interop.native_image_get_native_object);

}

