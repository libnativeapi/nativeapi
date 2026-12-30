// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ViewCaptureMethod
{
    Auto = 0,
    DirectSnapshot = 1,
    WindowCrop = 2,
}

public enum ViewCapturePixelFormat
{
    Unknown = 0,
    Bgra8Premultiplied = 1,
    Bgra8Straight = 2,
    Rgba8Premultiplied = 3,
    Rgba8Straight = 4,
}

public enum ViewCaptureColorSpace
{
    Unknown = 0,
    Srgb = 1,
}

public enum ViewCaptureOcclusionBehavior
{
    Unknown = 0,
    Excluded = 1,
    MayOcclude = 2,
}

public enum ViewCaptureStatus
{
    None = 0,
    Succeeded = 1,
    NotMounted = 2,
    Hidden = 3,
    EmptyRegion = 4,
    InvalidRegion = 5,
    PermissionDenied = 6,
    WindowDestroyed = 7,
    Cancelled = 8,
    Unsupported = 9,
    Failed = 10,
}

public struct ViewCaptureOptions
{
    public ViewCaptureMethod Method;
    public CaptureSource? WindowSource;
    public bool ClipToAncestors;
    public bool PreserveTransparency;
    public bool IncludeCursor;
    public bool RegionEnabled;
    public Rectangle Region;

    public ViewCaptureOptions(ViewCaptureMethod method, CaptureSource? windowSource, bool clipToAncestors, bool preserveTransparency, bool includeCursor, bool regionEnabled, Rectangle region)
    {
        Method = method;
        WindowSource = windowSource;
        ClipToAncestors = clipToAncestors;
        PreserveTransparency = preserveTransparency;
        IncludeCursor = includeCursor;
        RegionEnabled = regionEnabled;
        Region = region;
    }

    internal static ViewCaptureOptions FromRaw(in native_view_capture_options_t raw)
    {
        return new ViewCaptureOptions((ViewCaptureMethod)raw.method, Interop.RetainOwned(raw.window_source, static h => new CaptureSource(h)), raw.clip_to_ancestors != 0, raw.preserve_transparency != 0, raw.include_cursor != 0, raw.region_enabled != 0, Rectangle.FromRaw(in raw.region));
    }

    internal native_view_capture_options_t ToRaw()
    {
        var raw = new native_view_capture_options_t();
        raw.method = (int)Method;
        raw.window_source = WindowSource?.NativeHandle ?? 0;
        raw.clip_to_ancestors = (byte)(ClipToAncestors ? 1 : 0);
        raw.preserve_transparency = (byte)(PreserveTransparency ? 1 : 0);
        raw.include_cursor = (byte)(IncludeCursor ? 1 : 0);
        raw.region_enabled = (byte)(RegionEnabled ? 1 : 0);
        raw.region = Region.ToRaw();
        return raw;
    }

    internal static void ReleaseRaw(ref native_view_capture_options_t raw)
    {
    }
}

public struct ViewCaptureResult
{
    public ViewCaptureStatus Status;
    public ViewCaptureMethod Method;
    public ViewBackend ViewBackend;
    public Image? Image;
    public Size PixelSize;
    public double ScaleFactor;
    public ViewCapturePixelFormat PixelFormat;
    public ViewCaptureColorSpace ColorSpace;
    public ViewCaptureOcclusionBehavior OcclusionBehavior;
    public Rectangle LogicalBounds;
    public Rectangle PixelBounds;
    public bool PreservesTransparency;
    public string? ErrorMessage;

    public ViewCaptureResult(ViewCaptureStatus status, ViewCaptureMethod method, ViewBackend viewBackend, Image? image, Size pixelSize, double scaleFactor, ViewCapturePixelFormat pixelFormat, ViewCaptureColorSpace colorSpace, ViewCaptureOcclusionBehavior occlusionBehavior, Rectangle logicalBounds, Rectangle pixelBounds, bool preservesTransparency, string? errorMessage)
    {
        Status = status;
        Method = method;
        ViewBackend = viewBackend;
        Image = image;
        PixelSize = pixelSize;
        ScaleFactor = scaleFactor;
        PixelFormat = pixelFormat;
        ColorSpace = colorSpace;
        OcclusionBehavior = occlusionBehavior;
        LogicalBounds = logicalBounds;
        PixelBounds = pixelBounds;
        PreservesTransparency = preservesTransparency;
        ErrorMessage = errorMessage;
    }

    internal static ViewCaptureResult FromRaw(in native_view_capture_result_t raw)
    {
        return new ViewCaptureResult((ViewCaptureStatus)raw.status, (ViewCaptureMethod)raw.method, (ViewBackend)raw.view_backend, Interop.RetainOwned(raw.image, static h => new Image(h)), Size.FromRaw(in raw.pixel_size), raw.scale_factor, (ViewCapturePixelFormat)raw.pixel_format, (ViewCaptureColorSpace)raw.color_space, (ViewCaptureOcclusionBehavior)raw.occlusion_behavior, Rectangle.FromRaw(in raw.logical_bounds), Rectangle.FromRaw(in raw.pixel_bounds), raw.preserves_transparency != 0, Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_view_capture_result_t ToRaw()
    {
        var raw = new native_view_capture_result_t();
        raw.status = (int)Status;
        raw.method = (int)Method;
        raw.view_backend = (int)ViewBackend;
        raw.image = Image?.NativeHandle ?? 0;
        raw.pixel_size = PixelSize.ToRaw();
        raw.scale_factor = ScaleFactor;
        raw.pixel_format = (int)PixelFormat;
        raw.color_space = (int)ColorSpace;
        raw.occlusion_behavior = (int)OcclusionBehavior;
        raw.logical_bounds = LogicalBounds.ToRaw();
        raw.pixel_bounds = PixelBounds.ToRaw();
        raw.preserves_transparency = (byte)(PreservesTransparency ? 1 : 0);
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_view_capture_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

public struct CaptureSourceSelectionOptions
{
    public bool AllowDisplays;
    public bool AllowWindows;
    public Window? ParentWindow;

    public CaptureSourceSelectionOptions(bool allowDisplays, bool allowWindows, Window? parentWindow)
    {
        AllowDisplays = allowDisplays;
        AllowWindows = allowWindows;
        ParentWindow = parentWindow;
    }

    internal static CaptureSourceSelectionOptions FromRaw(in native_capture_source_selection_options_t raw)
    {
        return new CaptureSourceSelectionOptions(raw.allow_displays != 0, raw.allow_windows != 0, Interop.RetainOwned(raw.parent_window, static h => new Window(h)));
    }

    internal native_capture_source_selection_options_t ToRaw()
    {
        var raw = new native_capture_source_selection_options_t();
        raw.allow_displays = (byte)(AllowDisplays ? 1 : 0);
        raw.allow_windows = (byte)(AllowWindows ? 1 : 0);
        raw.parent_window = ParentWindow?.NativeHandle ?? 0;
        return raw;
    }

    internal static void ReleaseRaw(ref native_capture_source_selection_options_t raw)
    {
    }
}

public struct ScreenCaptureOptions
{
    public bool IncludeCursor;
    public bool ExcludeOwnWindows;
    public bool CropEnabled;
    public Rectangle Crop;

    public ScreenCaptureOptions(bool includeCursor, bool excludeOwnWindows, bool cropEnabled, Rectangle crop)
    {
        IncludeCursor = includeCursor;
        ExcludeOwnWindows = excludeOwnWindows;
        CropEnabled = cropEnabled;
        Crop = crop;
    }

    internal static ScreenCaptureOptions FromRaw(in native_screen_capture_options_t raw)
    {
        return new ScreenCaptureOptions(raw.include_cursor != 0, raw.exclude_own_windows != 0, raw.crop_enabled != 0, Rectangle.FromRaw(in raw.crop));
    }

    internal native_screen_capture_options_t ToRaw()
    {
        var raw = new native_screen_capture_options_t();
        raw.include_cursor = (byte)(IncludeCursor ? 1 : 0);
        raw.exclude_own_windows = (byte)(ExcludeOwnWindows ? 1 : 0);
        raw.crop_enabled = (byte)(CropEnabled ? 1 : 0);
        raw.crop = Crop.ToRaw();
        return raw;
    }

    internal static void ReleaseRaw(ref native_screen_capture_options_t raw)
    {
    }
}

public static partial class ScreenCapturer
{
    public static bool IsSupported() => Interop.native_screen_capturer_is_supported();

    public static bool HasPermission() => Interop.native_screen_capturer_has_permission();

    public static bool RequestPermission() => Interop.native_screen_capturer_request_permission();

    public static bool OpenPermissionSettings() => Interop.native_screen_capturer_open_permission_settings();

    public static bool IsSourceSelectionSupported() => Interop.native_screen_capturer_is_source_selection_supported();

    public static bool IsDirectCaptureSupported(CaptureSourceType type) => Interop.native_screen_capturer_is_direct_capture_supported((int)type);

    public static void SelectSource(CaptureSourceSelectionOptions options, Action<bool, CaptureSource?> callback)
    {
        native_capture_source_selection_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            ScreenCapturerSelectSourceCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained1 = arg1 == 0 ? 0UL : Interop.native_handle_retain(arg1); callback(arg0, retained1 == 0 ? null : new CaptureSource(retained1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_screen_capturer_select_source(rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (hasRawOptions) CaptureSourceSelectionOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public static void Capture(CaptureSource? source, ScreenCaptureOptions options, Action<bool, Image?> callback)
    {
        native_screen_capture_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            ScreenCapturerCaptureCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained1 = arg1 == 0 ? 0UL : Interop.native_handle_retain(arg1); callback(arg0, retained1 == 0 ? null : new Image(retained1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_screen_capturer_capture(source?.NativeHandle ?? 0, rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (hasRawOptions) ScreenCaptureOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public static bool IsViewCaptureSupported(ViewCaptureMethod method) => Interop.native_screen_capturer_is_view_capture_supported((int)method);

    public static bool IsViewCaptureSupportedForBackend(ViewBackend backend, ViewCaptureMethod method) => Interop.native_screen_capturer_is_view_capture_supported_for_backend((int)backend, (int)method);

    public static ulong CaptureView(View? view, ViewCaptureOptions options, Action<ViewCaptureResult> callback)
    {
        native_view_capture_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            ScreenCapturerCaptureViewCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_view_capture_result_t>(arg0); callback(ViewCaptureResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            var rawResult = Interop.native_screen_capturer_capture_view(view?.NativeHandle ?? 0, rawOptions, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) ViewCaptureOptions.ReleaseRaw(ref rawOptions);
        }
    }

    public static bool CancelViewCapture(ulong requestId) => Interop.native_screen_capturer_cancel_view_capture(requestId);

    public static bool IsViewCapturePending(ulong requestId) => Interop.native_screen_capturer_is_view_capture_pending(requestId);

}

