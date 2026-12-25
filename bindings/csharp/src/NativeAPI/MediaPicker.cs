// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum MediaType
{
    Unknown = 0,
    Image = 1,
    Video = 2,
    LivePhoto = 3,
}

public enum MediaFilter
{
    Images = 0,
    Videos = 1,
    ImagesAndVideos = 2,
}

public enum CameraDevice
{
    Rear = 0,
    Front = 1,
}

public enum MediaPickStatus
{
    Ok = 0,
    Cancelled = 1,
    PermissionDenied = 2,
    Failed = 3,
    Unsupported = 4,
}

public struct MediaPickOptions
{
    public MediaFilter Filter;
    public int MaxSelection;
    public bool IncludeLivePhoto;
    public int MaxDimensionPx;
    public double ImageQuality;

    public MediaPickOptions(MediaFilter filter, int maxSelection, bool includeLivePhoto, int maxDimensionPx, double imageQuality)
    {
        Filter = filter;
        MaxSelection = maxSelection;
        IncludeLivePhoto = includeLivePhoto;
        MaxDimensionPx = maxDimensionPx;
        ImageQuality = imageQuality;
    }

    internal static MediaPickOptions FromRaw(in native_media_pick_options_t raw)
    {
        return new MediaPickOptions((MediaFilter)raw.filter, raw.max_selection, raw.include_live_photo != 0, raw.max_dimension_px, raw.image_quality);
    }

    internal native_media_pick_options_t ToRaw()
    {
        var raw = new native_media_pick_options_t();
        raw.filter = (int)Filter;
        raw.max_selection = MaxSelection;
        raw.include_live_photo = (byte)(IncludeLivePhoto ? 1 : 0);
        raw.max_dimension_px = MaxDimensionPx;
        raw.image_quality = ImageQuality;
        return raw;
    }
}

public struct CameraCaptureOptions
{
    public MediaType CaptureType;
    public CameraDevice PreferredCamera;
    public double MaxVideoDurationSeconds;
    public double ImageQuality;

    public CameraCaptureOptions(MediaType captureType, CameraDevice preferredCamera, double maxVideoDurationSeconds, double imageQuality)
    {
        CaptureType = captureType;
        PreferredCamera = preferredCamera;
        MaxVideoDurationSeconds = maxVideoDurationSeconds;
        ImageQuality = imageQuality;
    }

    internal static CameraCaptureOptions FromRaw(in native_camera_capture_options_t raw)
    {
        return new CameraCaptureOptions((MediaType)raw.capture_type, (CameraDevice)raw.preferred_camera, raw.max_video_duration_seconds, raw.image_quality);
    }

    internal native_camera_capture_options_t ToRaw()
    {
        var raw = new native_camera_capture_options_t();
        raw.capture_type = (int)CaptureType;
        raw.preferred_camera = (int)PreferredCamera;
        raw.max_video_duration_seconds = MaxVideoDurationSeconds;
        raw.image_quality = ImageQuality;
        return raw;
    }
}

public struct CameraCaptureResult
{
    public MediaPickStatus Status;
    public MediaAsset? Asset;
    public string? ErrorMessage;

    public CameraCaptureResult(MediaPickStatus status, MediaAsset? asset, string? errorMessage)
    {
        Status = status;
        Asset = asset;
        ErrorMessage = errorMessage;
    }

    internal static CameraCaptureResult FromRaw(in native_camera_capture_result_t raw)
    {
        return new CameraCaptureResult((MediaPickStatus)raw.status, Interop.RetainOwned(raw.asset, static h => new MediaAsset(h)), Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_camera_capture_result_t ToRaw()
    {
        var raw = new native_camera_capture_result_t();
        raw.status = (int)Status;
        raw.asset = Asset?.NativeHandle ?? 0;
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_camera_capture_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

/// <summary>Owned handle to a native MediaAsset.</summary>
public sealed partial class MediaAsset : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public MediaAsset(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~MediaAsset() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_media_asset_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_media_asset_free); GC.SuppressFinalize(this); }

    public MediaType MediaType => Interop.WithHandle(this, NativeHandle, __h => (MediaType)Interop.native_media_asset_get_media_type(__h));

    public string? SourceUri => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_media_asset_get_source_uri(__h)));

    public string? LocalPath => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_media_asset_get_local_path(__h)));

    public string? FileName => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_media_asset_get_file_name(__h)));

    public string? MimeType => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_media_asset_get_mime_type(__h)));

    public long ByteSize => Interop.WithHandle(this, NativeHandle, __h => Interop.native_media_asset_get_byte_size(__h));

    public Size PixelSize => Interop.WithHandle(this, NativeHandle, __h => Size.FromRaw(Interop.native_media_asset_get_pixel_size(__h)));

    public double Duration => Interop.WithHandle(this, NativeHandle, __h => Interop.native_media_asset_get_duration(__h));

    public string? PairedVideoLocalPath => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_media_asset_get_paired_video_local_path(__h)));

    public void LoadThumbnail(int maxDimensionPx, Action<bool, Image?> callback)
    {
        try
        {
            MediaAssetLoadThumbnailCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained1 = arg1 == 0 ? 0UL : Interop.native_handle_retain(arg1); callback(arg0, retained1 == 0 ? null : new Image(retained1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_media_asset_load_thumbnail(NativeHandle, maxDimensionPx, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool ReleaseLocalCopy() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_media_asset_release_local_copy(__h));

}

/// <summary>Owned handle to a native MediaPickSession.</summary>
public sealed partial class MediaPickSession : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public MediaPickSession(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~MediaPickSession() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_media_pick_session_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_media_pick_session_free); GC.SuppressFinalize(this); }

    public MediaPickStatus Status => Interop.WithHandle(this, NativeHandle, __h => (MediaPickStatus)Interop.native_media_pick_session_get_status(__h));

    public string? ErrorMessage => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_media_pick_session_get_error_message(__h)));

    public MediaAsset[] Assets
    {
        get
        {
            try
            {
                var rawResult = Interop.native_media_pick_session_get_assets(NativeHandle);
                var count = rawResult.media_assets == IntPtr.Zero ? 0 : checked((int)rawResult.count.Value);
                var items = new MediaAsset[count];
                for (var i = 0; i < count; i++)
                {
                    items[i] = new MediaAsset((ulong)Marshal.ReadInt64(rawResult.media_assets, i * 8));
                }
                // The handles now belong to `items`; free just the array.
                Interop.native_media_asset_list_release(ref rawResult);
                return items;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

}

public sealed partial class MediaPicker
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static MediaPicker Shared { get; } = new MediaPicker();
    private MediaPicker() { }

    public bool IsSupported() => Interop.native_media_picker_is_supported();

    public bool IsCameraSupported() => Interop.native_media_picker_is_camera_supported();

    public void PickMedia(MediaPickOptions options, Action<MediaPickSession?> callback)
    {
        var rawOptions = options.ToRaw();
        MediaPickerPickMediaCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained0 = arg0 == 0 ? 0UL : Interop.native_handle_retain(arg0); callback(retained0 == 0 ? null : new MediaPickSession(retained0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_media_picker_pick_media(rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void CaptureFromCamera(CameraCaptureOptions options, Action<CameraCaptureResult> callback)
    {
        var rawOptions = options.ToRaw();
        MediaPickerCaptureFromCameraCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_camera_capture_result_t>(arg0); callback(CameraCaptureResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_media_picker_capture_from_camera(rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

}

