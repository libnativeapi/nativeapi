// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum BarcodeFormat
{
    Unknown = 0,
    QrCode = 1,
    Aztec = 2,
    DataMatrix = 4,
    Pdf417 = 8,
    Code128 = 16,
    Code39 = 32,
    Code93 = 64,
    Codabar = 128,
    Ean13 = 256,
    Ean8 = 512,
    Itf = 1024,
    UpcA = 2048,
    UpcE = 4096,
}

public enum BarcodeScanStatus
{
    Ok = 0,
    Cancelled = 1,
    PermissionDenied = 2,
    Failed = 3,
    Unsupported = 4,
}

public struct BarcodeScanOptions
{
    public uint FormatMask;
    public bool AllowGalleryImport;
    public bool EnableAutoZoom;

    public BarcodeScanOptions(uint formatMask, bool allowGalleryImport, bool enableAutoZoom)
    {
        FormatMask = formatMask;
        AllowGalleryImport = allowGalleryImport;
        EnableAutoZoom = enableAutoZoom;
    }

    internal static BarcodeScanOptions FromRaw(in native_barcode_scan_options_t raw)
    {
        return new BarcodeScanOptions(raw.format_mask, raw.allow_gallery_import != 0, raw.enable_auto_zoom != 0);
    }

    internal native_barcode_scan_options_t ToRaw()
    {
        var raw = new native_barcode_scan_options_t();
        raw.format_mask = FormatMask;
        raw.allow_gallery_import = (byte)(AllowGalleryImport ? 1 : 0);
        raw.enable_auto_zoom = (byte)(EnableAutoZoom ? 1 : 0);
        return raw;
    }
}

/// <summary>Owned handle to a native Barcode.</summary>
public sealed partial class Barcode : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public Barcode(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~Barcode() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_barcode_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_barcode_free); GC.SuppressFinalize(this); }

    public BarcodeFormat Format => Interop.WithHandle(this, NativeHandle, __h => (BarcodeFormat)Interop.native_barcode_get_format(__h));

    public string? Text => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_barcode_get_text(__h)));

    public string? RawBytesBase64 => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_barcode_get_raw_bytes_base64(__h)));

    public Rectangle Bounds => Interop.WithHandle(this, NativeHandle, __h => Rectangle.FromRaw(Interop.native_barcode_get_bounds(__h)));

}

/// <summary>Owned handle to a native BarcodeScanSession.</summary>
public sealed partial class BarcodeScanSession : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public BarcodeScanSession(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~BarcodeScanSession() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_barcode_scan_session_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_barcode_scan_session_free); GC.SuppressFinalize(this); }

    public BarcodeScanStatus Status => Interop.WithHandle(this, NativeHandle, __h => (BarcodeScanStatus)Interop.native_barcode_scan_session_get_status(__h));

    public string? ErrorMessage => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_barcode_scan_session_get_error_message(__h)));

    public Barcode[] Barcodes
    {
        get
        {
            try
            {
                var rawResult = Interop.native_barcode_scan_session_get_barcodes(NativeHandle);
                var count = rawResult.barcodes == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new Barcode[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new Barcode((ulong)Marshal.ReadInt64(rawResult.barcodes, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_barcode_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

public sealed partial class BarcodeScanner
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static BarcodeScanner Shared { get; } = new BarcodeScanner();
    private BarcodeScanner() { }

    public bool IsSystemScannerSupported() => Interop.native_barcode_scanner_is_system_scanner_supported();

    public bool IsImageDetectionSupported() => Interop.native_barcode_scanner_is_image_detection_supported();

    public void ScanWithSystemUi(BarcodeScanOptions options, Action<BarcodeScanSession?> callback)
    {
        var rawOptions = options.ToRaw();
        BarcodeScannerScanWithSystemUiCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained0 = arg0 == 0 ? 0UL : Interop.native_handle_retain(arg0); callback(retained0 == 0 ? null : new BarcodeScanSession(retained0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_barcode_scanner_scan_with_system_ui(rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void DetectInImage(Image? image, uint formatMask, Action<BarcodeScanSession?> callback)
    {
        BarcodeScannerDetectInImageCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained0 = arg0 == 0 ? 0UL : Interop.native_handle_retain(arg0); callback(retained0 == 0 ? null : new BarcodeScanSession(retained0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_barcode_scanner_detect_in_image(image?.NativeHandle ?? 0, formatMask, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public Image? GenerateBarcode(string content, BarcodeFormat format, Size pixelSize)
    {
        var rawPixelSize = pixelSize.ToRaw();
        var rawResult = Interop.native_barcode_scanner_generate_barcode(content, (int)format, rawPixelSize);
        return rawResult == 0 ? null : new Image(rawResult);
    }

}

