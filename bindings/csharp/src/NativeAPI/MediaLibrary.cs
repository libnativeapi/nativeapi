// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum MediaSaveStatus
{
    Ok = 0,
    Cancelled = 1,
    PermissionDenied = 2,
    IoError = 3,
    Unsupported = 4,
}

public struct MediaSaveResult
{
    public MediaSaveStatus Status;
    public string? AssetUri;
    public string? ErrorMessage;

    public MediaSaveResult(MediaSaveStatus status, string? assetUri, string? errorMessage)
    {
        Status = status;
        AssetUri = assetUri;
        ErrorMessage = errorMessage;
    }

    internal static MediaSaveResult FromRaw(in native_media_save_result_t raw)
    {
        return new MediaSaveResult((MediaSaveStatus)raw.status, Marshal.PtrToStringUTF8(raw.asset_uri), Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_media_save_result_t ToRaw()
    {
        var raw = new native_media_save_result_t();
        raw.status = (int)Status;
        raw.asset_uri = Marshal.StringToCoTaskMemUTF8(AssetUri);
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_media_save_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.asset_uri);
        raw.asset_uri = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

public sealed partial class MediaLibrary
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static MediaLibrary Shared { get; } = new MediaLibrary();
    private MediaLibrary() { }

    public bool IsSupported() => Interop.native_media_library_is_supported();

    public void SaveImage(Image? image, string albumName, Action<MediaSaveResult> callback)
    {
        MediaLibrarySaveImageCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_media_save_result_t>(arg0); callback(MediaSaveResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_media_library_save_image(image?.NativeHandle ?? 0, albumName, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void SaveImageFile(string filePath, string albumName, Action<MediaSaveResult> callback)
    {
        MediaLibrarySaveImageFileCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_media_save_result_t>(arg0); callback(MediaSaveResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_media_library_save_image_file(filePath, albumName, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void SaveVideoFile(string filePath, string albumName, Action<MediaSaveResult> callback)
    {
        MediaLibrarySaveVideoFileCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_media_save_result_t>(arg0); callback(MediaSaveResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_media_library_save_video_file(filePath, albumName, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

}

