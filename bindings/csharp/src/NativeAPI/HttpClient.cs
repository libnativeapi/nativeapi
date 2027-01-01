// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public enum HttpMethod
{
    Get = 0,
    Head = 1,
}

public enum HttpErrorCode
{
    None = 0,
    Cancelled = 1,
    Timeout = 2,
    ConnectionFailed = 3,
    InvalidUrl = 4,
    ResponseTooLarge = 5,
    IoError = 6,
    Unsupported = 7,
}

public struct HttpRequestOptions
{
    public HttpMethod Method;
    public Dictionary<string, string> Headers;
    public long RangeStart;
    public long RangeEnd;
    public long TimeoutMs;
    public long MaxResponseBytes;

    public HttpRequestOptions(HttpMethod method, Dictionary<string, string> headers, long rangeStart, long rangeEnd, long timeoutMs, long maxResponseBytes)
    {
        Method = method;
        Headers = headers;
        RangeStart = rangeStart;
        RangeEnd = rangeEnd;
        TimeoutMs = timeoutMs;
        MaxResponseBytes = maxResponseBytes;
    }

    internal static HttpRequestOptions FromRaw(in native_http_request_options_t raw)
    {
        return new HttpRequestOptions((HttpMethod)raw.method, Interop.ReadStringMap(in raw.headers), raw.range_start, raw.range_end, raw.timeout_ms, raw.max_response_bytes);
    }

    internal native_http_request_options_t ToRaw()
    {
        var raw = new native_http_request_options_t();
        raw.method = (int)Method;
        raw.headers = Interop.AllocStringMap(Headers);
        raw.range_start = RangeStart;
        raw.range_end = RangeEnd;
        raw.timeout_ms = TimeoutMs;
        raw.max_response_bytes = MaxResponseBytes;
        return raw;
    }

    internal static void ReleaseRaw(ref native_http_request_options_t raw)
    {
        Interop.FreeStringMap(ref raw.headers);
    }
}

public struct HttpResponse
{
    public long StatusCode;
    public Dictionary<string, string> Headers;
    public byte[] Body;
    public long ContentLength;
    public long BytesReceived;
    public HttpErrorCode Error;
    public string? ErrorMessage;

    public HttpResponse(long statusCode, Dictionary<string, string> headers, byte[] body, long contentLength, long bytesReceived, HttpErrorCode error, string? errorMessage)
    {
        StatusCode = statusCode;
        Headers = headers;
        Body = body;
        ContentLength = contentLength;
        BytesReceived = bytesReceived;
        Error = error;
        ErrorMessage = errorMessage;
    }

    internal static HttpResponse FromRaw(in native_http_response_t raw)
    {
        return new HttpResponse(raw.status_code, Interop.ReadStringMap(in raw.headers), Interop.ReadBytes(in raw.body), raw.content_length, raw.bytes_received, (HttpErrorCode)raw.error, Marshal.PtrToStringUTF8(raw.error_message));
    }

    internal native_http_response_t ToRaw()
    {
        var raw = new native_http_response_t();
        raw.status_code = StatusCode;
        raw.headers = Interop.AllocStringMap(Headers);
        raw.body.data = Interop.AllocBytes(Body);
        raw.body.length = (nuint)(Body?.Length ?? 0);
        raw.content_length = ContentLength;
        raw.bytes_received = BytesReceived;
        raw.error = (int)Error;
        raw.error_message = Marshal.StringToCoTaskMemUTF8(ErrorMessage);
        return raw;
    }

    internal static void ReleaseRaw(ref native_http_response_t raw)
    {
        Interop.FreeStringMap(ref raw.headers);
        if (raw.body.data != IntPtr.Zero) Marshal.FreeCoTaskMem(raw.body.data);
        raw.body = default;
        Marshal.FreeCoTaskMem(raw.error_message);
        raw.error_message = IntPtr.Zero;
    }
}

/// <summary>One HttpClientEvent, in its concrete form.</summary>
public abstract record HttpClientEvent
{
    private HttpClientEvent() { }

    public sealed record Progress(uint ClientId, long BytesReceived, long ContentLength) : HttpClientEvent;
    public sealed record Response(uint ClientId, long StatusCode, Dictionary<string, string> Headers, byte[] Body, long ContentLength, long BytesReceived, HttpErrorCode Error, string? ErrorMessage, HttpResponse ResponseValue) : HttpClientEvent;

    internal static HttpClientEvent? FromRaw(in native_http_client_event_t raw)
    {
        switch (raw.type)
        {
            case 0: return new Progress(raw.client_id, raw.data.progress.bytes_received, raw.data.progress.content_length);
            case 1: return new Response(raw.client_id, raw.data.response.status_code, Interop.ReadStringMap(in raw.data.response.headers), Interop.ReadBytes(in raw.data.response.body), raw.data.response.content_length, raw.data.response.bytes_received, (HttpErrorCode)raw.data.response.error, Marshal.PtrToStringUTF8(raw.data.response.error_message), HttpResponse.FromRaw(in raw.data.response.response));
            default: return null;
        }
    }
}

/// <summary>Owned handle to a native HttpClient.</summary>
public sealed partial class HttpClient : IDisposable
{
    private ulong _nativeHandle;
    public ulong NativeHandle => Volatile.Read(ref _nativeHandle);
    private readonly bool _ownsHandle;
    public HttpClient(ulong nativeHandle, bool ownsHandle = true) { _nativeHandle = nativeHandle; _ownsHandle = ownsHandle; if (!ownsHandle) GC.SuppressFinalize(this); }
    ~HttpClient() => Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, true, Interop.native_http_client_free);
    public void Dispose() { Interop.ReleaseHandle(ref _nativeHandle, _ownsHandle, false, Interop.native_http_client_free); GC.SuppressFinalize(this); }

    /// <summary>Creates a new HttpClient; returns null if the native side failed.</summary>
    public static HttpClient? Create() => Interop.WrapOwned(Interop.native_http_client_create(), static __h => new HttpClient(__h));

    public static bool IsSupported() => Interop.native_http_client_is_supported();

    public uint Id => Interop.WithHandle(this, NativeHandle, __h => Interop.native_http_client_get_id(__h));

    public bool Start(string url, HttpRequestOptions options)
    {
        native_http_request_options_t rawOptions = default;
        var hasRawOptions = false;
        try
        {
            rawOptions = options.ToRaw();
            hasRawOptions = true;
            var rawResult = Interop.native_http_client_start(NativeHandle, url, rawOptions);
            return rawResult;
        }
        finally
        {
            if (hasRawOptions) HttpRequestOptions.ReleaseRaw(ref rawOptions);
            GC.KeepAlive(this);
        }
    }

    public void Cancel() => Interop.WithHandle(this, NativeHandle, __h => Interop.native_http_client_cancel(__h));

    public bool IsActive => Interop.WithHandle(this, NativeHandle, __h => Interop.native_http_client_is_active(__h));

    public string? Url => Interop.WithHandle(this, NativeHandle, __h => Interop.ConsumeString(Interop.native_http_client_get_url(__h)));

    /// <summary>Registers <paramref name="callback"/> for every HttpClientEvent this HttpClient emits.</summary>
    /// <remarks>
    /// The delegate is kept alive until the listener is removed or its emitter
    /// destroyed; the core releases it then.
    /// </remarks>
    public ulong AddListener(Action<HttpClientEvent> callback)
    {
        HttpClientEventNativeCallback native = (evt, userData) =>
        {
            try
            {
                if (evt == IntPtr.Zero)
                {
                    return;
                }
                var value = HttpClientEvent.FromRaw(Marshal.PtrToStructure<native_http_client_event_t>(evt));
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
            return Interop.native_http_client_add_listener(NativeHandle, native, CallbackKeeper.Hold(native), CallbackKeeper.Release);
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
            return Interop.native_http_client_remove_listener(NativeHandle, listenerId);
        }
        finally
        {
            GC.KeepAlive(this);
        }
    }

}

