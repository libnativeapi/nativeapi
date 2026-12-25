// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum ShareStatus
{
    None = 0,
    Completed = 1,
    Canceled = 2,
    Failed = 3,
    Unsupported = 4,
}

public struct ShareContent
{
    public string? Text;
    public string? Url;
    public string? Title;
    public Image? Image;
    public string[] FilePaths;
    public string? MimeType;
    public Window? ParentWindow;

    public ShareContent(string? text, string? url, string? title, Image? image, string[] filePaths, string? mimeType, Window? parentWindow)
    {
        Text = text;
        Url = url;
        Title = title;
        Image = image;
        FilePaths = filePaths;
        MimeType = mimeType;
        ParentWindow = parentWindow;
    }

    internal static ShareContent FromRaw(in native_share_content_t raw)
    {
        return new ShareContent(Marshal.PtrToStringUTF8(raw.text), Marshal.PtrToStringUTF8(raw.url), Marshal.PtrToStringUTF8(raw.title), Interop.RetainOwned(raw.image, static h => new Image(h)), Interop.ReadStringList(in raw.file_paths), Marshal.PtrToStringUTF8(raw.mime_type), Interop.RetainOwned(raw.parent_window, static h => new Window(h)));
    }

    internal native_share_content_t ToRaw()
    {
        var raw = new native_share_content_t();
        raw.text = Marshal.StringToCoTaskMemUTF8(Text);
        raw.url = Marshal.StringToCoTaskMemUTF8(Url);
        raw.title = Marshal.StringToCoTaskMemUTF8(Title);
        raw.image = Image?.NativeHandle ?? 0;
        var file_pathsValues = FilePaths ?? Array.Empty<string>();
        raw.file_paths.count = new CLong(file_pathsValues.Length);
        raw.file_paths.items = Marshal.AllocCoTaskMem(IntPtr.Size * file_pathsValues.Length);
        for (var i = 0; i < file_pathsValues.Length; ++i) Marshal.WriteIntPtr(raw.file_paths.items, i * IntPtr.Size, Marshal.StringToCoTaskMemUTF8(file_pathsValues[i]));
        raw.mime_type = Marshal.StringToCoTaskMemUTF8(MimeType);
        raw.parent_window = ParentWindow?.NativeHandle ?? 0;
        return raw;
    }

    internal static void ReleaseRaw(ref native_share_content_t raw)
    {
        Marshal.FreeCoTaskMem(raw.text);
        raw.text = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.url);
        raw.url = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.title);
        raw.title = IntPtr.Zero;
        for (var i = 0; i < (int)raw.file_paths.count.Value; ++i) Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(raw.file_paths.items, i * IntPtr.Size));
        Marshal.FreeCoTaskMem(raw.file_paths.items);
        raw.file_paths = default;
        Marshal.FreeCoTaskMem(raw.mime_type);
        raw.mime_type = IntPtr.Zero;
    }
}

public struct ShareResult
{
    public ShareStatus Status;
    public string? ChosenTarget;
    public string? ErrorMessage;

    public ShareResult(ShareStatus status, string? chosenTarget, string? errorMessage)
    {
        Status = status;
        ChosenTarget = chosenTarget;
        ErrorMessage = errorMessage;
    }

    internal static ShareResult FromRaw(in native_share_result_t raw)
    {
        return new ShareResult((ShareStatus)raw.status, Marshal.PtrToStringUTF8(raw.chosen_target), Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_share_result_t ToRaw()
    {
        var raw = new native_share_result_t();
        raw.status = (int)Status;
        raw.chosen_target = Marshal.StringToCoTaskMemUTF8(ChosenTarget);
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_share_result_t raw)
    {
        Marshal.FreeCoTaskMem(raw.chosen_target);
        raw.chosen_target = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

public sealed partial class ShareManager
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static ShareManager Shared { get; } = new ShareManager();
    private ShareManager() { }

    public bool IsSupported() => Interop.native_share_manager_is_supported();

    public void Share(ShareContent content, Action<ShareResult> callback)
    {
        native_share_content_t rawContent = default;
        var hasRawContent = false;
        try
        {
            rawContent = content.ToRaw();
            hasRawContent = true;
            ShareManagerShareCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_share_result_t>(arg0); callback(ShareResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_share_manager_share(rawContent, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (hasRawContent) ShareContent.ReleaseRaw(ref rawContent);
        }
    }

    public void ShareAnchored(ShareContent content, Rectangle anchorRect, Action<ShareResult> callback)
    {
        native_share_content_t rawContent = default;
        var hasRawContent = false;
        try
        {
            rawContent = content.ToRaw();
            hasRawContent = true;
            var rawAnchorRect = anchorRect.ToRaw();
            ShareManagerShareAnchoredCallbackNativeCallback nativeCallback = (arg0, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg0 == IntPtr.Zero) return; var raw0 = Marshal.PtrToStructure<native_share_result_t>(arg0); callback(ShareResult.FromRaw(in raw0)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_share_manager_share_anchored(rawContent, rawAnchorRect, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (hasRawContent) ShareContent.ReleaseRaw(ref rawContent);
        }
    }

}

