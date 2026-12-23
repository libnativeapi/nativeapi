// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public struct ClipboardData
{
    public string? Text;
    public string? Html;
    public string? Rtf;
    public Image? Image;
    public string[] FilePaths;

    public ClipboardData(string? text, string? html, string? rtf, Image? image, string[] filePaths)
    {
        Text = text;
        Html = html;
        Rtf = rtf;
        Image = image;
        FilePaths = filePaths;
    }

    internal static ClipboardData FromRaw(in native_clipboard_data_t raw)
    {
        return new ClipboardData(Marshal.PtrToStringUTF8(raw.text), Marshal.PtrToStringUTF8(raw.html), Marshal.PtrToStringUTF8(raw.rtf), Interop.RetainOwned(raw.image, static h => new Image(h)), Interop.ReadStringList(in raw.file_paths));
    }

    internal native_clipboard_data_t ToRaw()
    {
        var raw = new native_clipboard_data_t();
        raw.text = Marshal.StringToCoTaskMemUTF8(Text);
        raw.html = Marshal.StringToCoTaskMemUTF8(Html);
        raw.rtf = Marshal.StringToCoTaskMemUTF8(Rtf);
        raw.image = Image?.NativeHandle ?? 0;
        var file_pathsValues = FilePaths ?? Array.Empty<string>();
        raw.file_paths.count = new CLong(file_pathsValues.Length);
        raw.file_paths.items = Marshal.AllocCoTaskMem(IntPtr.Size * file_pathsValues.Length);
        for (var i = 0; i < file_pathsValues.Length; ++i) Marshal.WriteIntPtr(raw.file_paths.items, i * IntPtr.Size, Marshal.StringToCoTaskMemUTF8(file_pathsValues[i]));
        return raw;
    }

    internal static void ReleaseRaw(ref native_clipboard_data_t raw)
    {
        Marshal.FreeCoTaskMem(raw.text);
        raw.text = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.html);
        raw.html = IntPtr.Zero;
        Marshal.FreeCoTaskMem(raw.rtf);
        raw.rtf = IntPtr.Zero;
        for (var i = 0; i < (int)raw.file_paths.count.Value; ++i) Marshal.FreeCoTaskMem(Marshal.ReadIntPtr(raw.file_paths.items, i * IntPtr.Size));
        Marshal.FreeCoTaskMem(raw.file_paths.items);
        raw.file_paths = default;
    }
}

/// <summary>One ClipboardEvent, in its concrete form.</summary>
public abstract record ClipboardEvent
{
    private ClipboardEvent() { }

    public sealed record Changed : ClipboardEvent;

    internal static ClipboardEvent? FromRaw(in native_clipboard_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Changed();
            default: return null;
        }
    }
}

public sealed partial class Clipboard
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static Clipboard Shared { get; } = new Clipboard();

    private Clipboard() { }

    public bool IsSupported()
    {
        var rawResult = Interop.native_clipboard_is_supported();
        return rawResult;
    }

    public bool IsChangeMonitoringSupported()
    {
        var rawResult = Interop.native_clipboard_is_change_monitoring_supported();
        return rawResult;
    }

    public void Read(Action<bool, ClipboardData> callback)
    {
        ClipboardReadCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg1 == IntPtr.Zero) return; var raw1 = Marshal.PtrToStructure<native_clipboard_data_t>(arg1); callback(arg0, ClipboardData.FromRaw(in raw1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_clipboard_read(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void ReadText(Action<bool, string?> callback)
    {
        ClipboardReadTextCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_clipboard_read_text(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void ReadHtml(Action<bool, string?> callback)
    {
        ClipboardReadHtmlCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_clipboard_read_html(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void ReadRtf(Action<bool, string?> callback)
    {
        ClipboardReadRtfCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_clipboard_read_rtf(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void ReadImage(Action<bool, Image?> callback)
    {
        ClipboardReadImageCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained1 = arg1 == 0 ? 0UL : Interop.native_handle_retain(arg1); callback(arg0, retained1 == 0 ? null : new Image(retained1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_clipboard_read_image(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void ReadFilePaths(Action<bool, string[]> callback)
    {
        ClipboardReadFilePathsCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg1 == IntPtr.Zero) return; var raw1 = Marshal.PtrToStructure<native_string_list_t>(arg1); callback(arg0, Interop.ReadStringList(in raw1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_clipboard_read_file_paths(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void ReadFormatBase64(string format, Action<bool, string?> callback)
    {
        ClipboardReadFormatBase64CallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
        Interop.native_clipboard_read_format_base64(format, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public bool Write(ClipboardData data)
    {
        if (!ValidText(data.Text) || !ValidText(data.Html) || !ValidText(data.Rtf) || Array.Exists(data.FilePaths ?? Array.Empty<string>(), path => !ValidText(path))) return false;
        native_clipboard_data_t rawData = default;
        var hasRawData = false;
        try
        {
            rawData = data.ToRaw();
            hasRawData = true;
            var rawResult = Interop.native_clipboard_write(rawData);
            return rawResult;
        }
        finally
        {
            if (hasRawData) ClipboardData.ReleaseRaw(ref rawData);
        }
    }

    public bool WriteText(string text)
    {
        if (!ValidText(text)) return false;
        var rawResult = Interop.native_clipboard_write_text(text);
        return rawResult;
    }

    public void WriteAsync(ClipboardData data, Action<bool> callback)
    {
        if (!ValidText(data.Text) || !ValidText(data.Html) || !ValidText(data.Rtf) || Array.Exists(data.FilePaths ?? Array.Empty<string>(), path => !ValidText(path))) { callback(false); return; }
        native_clipboard_data_t rawData = default;
        var hasRawData = false;
        try
        {
            rawData = data.ToRaw();
            hasRawData = true;
            ClipboardWriteAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
            Interop.native_clipboard_write_async(rawData, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            if (hasRawData) ClipboardData.ReleaseRaw(ref rawData);
        }
    }

    public void WriteTextAsync(string text, Action<bool> callback)
    {
        if (!ValidText(text)) { callback(false); return; }
        ClipboardWriteTextAsyncCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
        Interop.native_clipboard_write_text_async(text, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public bool WriteHtml(string html)
    {
        if (!ValidText(html)) return false;
        var rawResult = Interop.native_clipboard_write_html(html);
        return rawResult;
    }

    public bool WriteRtf(string rtf)
    {
        if (!ValidText(rtf)) return false;
        var rawResult = Interop.native_clipboard_write_rtf(rtf);
        return rawResult;
    }

    public bool WriteImage(Image? image)
    {
        var rawResult = Interop.native_clipboard_write_image(image?.NativeHandle ?? 0);
        return rawResult;
    }

    public bool WriteFilePaths(IReadOnlyList<string> filePaths)
    {
        if (System.Linq.Enumerable.Any(filePaths, path => !ValidText(path))) return false;
        IntPtr[]? itemsFilePaths = null;
        var blockFilePaths = IntPtr.Zero;
        try
        {
            itemsFilePaths = Interop.AllocUtf8Array(filePaths);
            blockFilePaths = Interop.AllocPointerArray(itemsFilePaths);
            var listFilePaths = new native_string_list_t { items = blockFilePaths, count = new CLong(itemsFilePaths.Length) };
            var rawResult = Interop.native_clipboard_write_file_paths(listFilePaths);
            return rawResult;
        }
        finally
        {
            if (itemsFilePaths is not null) Interop.FreeUtf8Array(itemsFilePaths);
            if (blockFilePaths != IntPtr.Zero) Marshal.FreeHGlobal(blockFilePaths);
        }
    }

    public bool WriteFormatBase64(string format, string base64Data)
    {
        if (!ValidText(format) || !ValidText(base64Data)) return false;
        var rawResult = Interop.native_clipboard_write_format_base64(format, base64Data);
        return rawResult;
    }

    public bool Clear()
    {
        var rawResult = Interop.native_clipboard_clear();
        return rawResult;
    }

    public long GetChangeCount()
    {
        var rawResult = Interop.native_clipboard_get_change_count();
        return rawResult;
    }

    public bool IsConcealed()
    {
        var rawResult = Interop.native_clipboard_is_concealed();
        return rawResult;
    }

    public bool HasText()
    {
        var rawResult = Interop.native_clipboard_has_text();
        return rawResult;
    }

    public bool HasHtml()
    {
        var rawResult = Interop.native_clipboard_has_html();
        return rawResult;
    }

    public bool HasRtf()
    {
        var rawResult = Interop.native_clipboard_has_rtf();
        return rawResult;
    }

    public bool HasImage()
    {
        var rawResult = Interop.native_clipboard_has_image();
        return rawResult;
    }

    public bool HasFilePaths()
    {
        var rawResult = Interop.native_clipboard_has_file_paths();
        return rawResult;
    }

    public bool HasFormat(string format)
    {
        var rawResult = Interop.native_clipboard_has_format(format);
        return rawResult;
    }

    public bool IsMonitoring()
    {
        var rawResult = Interop.native_clipboard_is_monitoring();
        return rawResult;
    }

    private static bool ValidText(string? value)
    {
        if (value is null) return true;
        if (value.IndexOf((char)0) >= 0) return false;
        try { new System.Text.UTF8Encoding(false, true).GetByteCount(value); return true; }
        catch (System.Text.EncoderFallbackException) { return false; }
    }
    public System.Threading.Tasks.Task<ClipboardData> ReadAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<ClipboardData>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        Read((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string?> ReadTextAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadText((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string?> ReadHtmlAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadHtml((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string?> ReadRtfAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadRtf((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<Image?> ReadImageAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<Image?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadImage((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string[]> ReadFilePathsAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string[]>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadFilePaths((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    /// <summary>Registers <paramref name="callback"/> for every ClipboardEvent this Clipboard emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<ClipboardEvent> callback)
    {
        ClipboardEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = ClipboardEvent.FromRaw(Marshal.PtrToStructure<native_clipboard_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        return Interop.native_clipboard_add_listener(native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        return Interop.native_clipboard_remove_listener(listenerId);
    }

}

/// <summary>Owned handle to a native ClipboardScope.</summary>
public sealed partial class ClipboardScope : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;

    public ClipboardScope(ulong nativeHandle, bool ownsHandle = true)
    {
        _nativeHandle = nativeHandle;
        _ownsHandle = ownsHandle;
        if (!ownsHandle)
        {
            GC.SuppressFinalize(this);
        }
    }

    ~ClipboardScope() => ReleaseHandle(finalizing: true);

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
                Interop.native_clipboard_scope_free(handle);
            }
        }
    }

    public static bool IsSupported()
    {
        var rawResult = Interop.native_clipboard_scope_is_supported();
        return rawResult;
    }

    public static ClipboardScope? CreateUnique()
    {
        var rawResult = Interop.native_clipboard_scope_create_unique();
        return rawResult == 0 ? null : new ClipboardScope(rawResult);
    }

    public static ClipboardScope? FromName(string name)
    {
        var rawResult = Interop.native_clipboard_scope_from_name(name);
        return rawResult == 0 ? null : new ClipboardScope(rawResult);
    }

    public string? Name
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_get_name(NativeHandle);
                return Interop.ConsumeString(rawResult);
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsUnique
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_is_unique(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsReleased
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_is_released(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public void Release()
    {
        try
        {
            Interop.native_clipboard_scope_release(NativeHandle);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void Read(Action<bool, ClipboardData> callback)
    {
        try
        {
            ClipboardScopeReadCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg1 == IntPtr.Zero) return; var raw1 = Marshal.PtrToStructure<native_clipboard_data_t>(arg1); callback(arg0, ClipboardData.FromRaw(in raw1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_clipboard_scope_read(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReadText(Action<bool, string?> callback)
    {
        try
        {
            ClipboardScopeReadTextCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_clipboard_scope_read_text(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReadHtml(Action<bool, string?> callback)
    {
        try
        {
            ClipboardScopeReadHtmlCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_clipboard_scope_read_html(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReadRtf(Action<bool, string?> callback)
    {
        try
        {
            ClipboardScopeReadRtfCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_clipboard_scope_read_rtf(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReadImage(Action<bool, Image?> callback)
    {
        try
        {
            ClipboardScopeReadImageCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; var retained1 = arg1 == 0 ? 0UL : Interop.native_handle_retain(arg1); callback(arg0, retained1 == 0 ? null : new Image(retained1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_clipboard_scope_read_image(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReadFilePaths(Action<bool, string[]> callback)
    {
        try
        {
            ClipboardScopeReadFilePathsCallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; if (arg1 == IntPtr.Zero) return; var raw1 = Marshal.PtrToStructure<native_string_list_t>(arg1); callback(arg0, Interop.ReadStringList(in raw1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_clipboard_scope_read_file_paths(NativeHandle, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public void ReadFormatBase64(string format, Action<bool, string?> callback)
    {
        try
        {
            ClipboardScopeReadFormatBase64CallbackNativeCallback nativeCallback = (arg0, arg1, delivery, userData) => { var accept = false; try { if (!Interop.native_event_delivery_is_active(delivery)) return; callback(arg0, Marshal.PtrToStringUTF8(arg1)); accept = true; } catch (Exception) { } finally { Interop.native_event_delivery_complete(delivery, accept); } };
            Interop.native_clipboard_scope_read_format_base64(NativeHandle, format, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Write(ClipboardData data)
    {
        if (!ValidText(data.Text) || !ValidText(data.Html) || !ValidText(data.Rtf) || Array.Exists(data.FilePaths ?? Array.Empty<string>(), path => !ValidText(path))) return false;
        native_clipboard_data_t rawData = default;
        var hasRawData = false;
        try
        {
            rawData = data.ToRaw();
            hasRawData = true;
            var rawResult = Interop.native_clipboard_scope_write(NativeHandle, rawData);
            return rawResult;
        }
        finally
        {
            if (hasRawData) ClipboardData.ReleaseRaw(ref rawData);
            GC.KeepAlive(this);
        }
    }

    public bool WriteText(string text)
    {
        if (!ValidText(text)) return false;
        try
        {
            var rawResult = Interop.native_clipboard_scope_write_text(NativeHandle, text);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool WriteHtml(string html)
    {
        if (!ValidText(html)) return false;
        try
        {
            var rawResult = Interop.native_clipboard_scope_write_html(NativeHandle, html);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool WriteRtf(string rtf)
    {
        if (!ValidText(rtf)) return false;
        try
        {
            var rawResult = Interop.native_clipboard_scope_write_rtf(NativeHandle, rtf);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool WriteImage(Image? image)
    {
        try
        {
            var rawResult = Interop.native_clipboard_scope_write_image(NativeHandle, image?.NativeHandle ?? 0);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool WriteFilePaths(IReadOnlyList<string> filePaths)
    {
        if (System.Linq.Enumerable.Any(filePaths, path => !ValidText(path))) return false;
        IntPtr[]? itemsFilePaths = null;
        var blockFilePaths = IntPtr.Zero;
        try
        {
            itemsFilePaths = Interop.AllocUtf8Array(filePaths);
            blockFilePaths = Interop.AllocPointerArray(itemsFilePaths);
            var listFilePaths = new native_string_list_t { items = blockFilePaths, count = new CLong(itemsFilePaths.Length) };
            var rawResult = Interop.native_clipboard_scope_write_file_paths(NativeHandle, listFilePaths);
            return rawResult;
        }
        finally
        {
            if (itemsFilePaths is not null) Interop.FreeUtf8Array(itemsFilePaths);
            if (blockFilePaths != IntPtr.Zero) Marshal.FreeHGlobal(blockFilePaths);
            GC.KeepAlive(this);
        }
    }

    public bool WriteFormatBase64(string format, string base64Data)
    {
        if (!ValidText(format) || !ValidText(base64Data)) return false;
        try
        {
            var rawResult = Interop.native_clipboard_scope_write_format_base64(NativeHandle, format, base64Data);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool Clear()
    {
        try
        {
            var rawResult = Interop.native_clipboard_scope_clear(NativeHandle);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public long ChangeCount
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_get_change_count(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool IsConcealed
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_is_concealed(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool HasText
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_has_text(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool HasHtml
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_has_html(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool HasRtf
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_has_rtf(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool HasImage
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_has_image(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool HasFilePaths
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_has_file_paths(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    public bool HasFormat(string format)
    {
        try
        {
            var rawResult = Interop.native_clipboard_scope_has_format(NativeHandle, format);
            return rawResult;
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    public bool IsMonitoring
    {
        get
        {
            try
            {
                var rawResult = Interop.native_clipboard_scope_is_monitoring(NativeHandle);
                return rawResult;
            }
            finally
            {
                GC.KeepAlive(this);
            }
        }
    }

    private static bool ValidText(string? value)
    {
        if (value is null) return true;
        if (value.IndexOf((char)0) >= 0) return false;
        try { new System.Text.UTF8Encoding(false, true).GetByteCount(value); return true; }
        catch (System.Text.EncoderFallbackException) { return false; }
    }
    public System.Threading.Tasks.Task<ClipboardData> ReadAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<ClipboardData>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        Read((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string?> ReadTextAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadText((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string?> ReadHtmlAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadHtml((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string?> ReadRtfAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadRtf((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<Image?> ReadImageAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<Image?>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadImage((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    public System.Threading.Tasks.Task<string[]> ReadFilePathsAsync()
    {
        var completion = new System.Threading.Tasks.TaskCompletionSource<string[]>(System.Threading.Tasks.TaskCreationOptions.RunContinuationsAsynchronously);
        ReadFilePaths((success, value) => { if (success) completion.TrySetResult(value); else completion.TrySetException(new InvalidOperationException("Clipboard operation failed")); });
        return completion.Task;
    }
    /// <summary>Registers <paramref name="callback"/> for every ClipboardEvent this ClipboardScope emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<ClipboardEvent> callback)
    {
        ClipboardEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = ClipboardEvent.FromRaw(Marshal.PtrToStructure<native_clipboard_event_t>(evt));
                if (value is not null)
                {
                    callback(value);
                }
            }
            catch (Exception)
            {
            }
        };
        try
        {
            return Interop.native_clipboard_scope_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

    /// <summary>Unregisters a listener. Returns false if unknown.</summary>
    public bool RemoveListener(ulong listenerId)
    {
        try
        {
            return Interop.native_clipboard_scope_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

