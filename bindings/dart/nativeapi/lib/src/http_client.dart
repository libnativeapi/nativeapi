// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;
import 'dart:typed_data';

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Raw C enum conversion for [HttpMethod].
extension HttpMethodNativeRaw on HttpMethod {
  /// The corresponding raw C enum value.
  c.native_http_method_t get raw => c.native_http_method_t.fromValue(value);
}

/// Raw C enum conversion for [HttpErrorCode].
extension HttpErrorCodeNativeRaw on HttpErrorCode {
  /// The corresponding raw C enum value.
  c.native_http_error_code_t get raw =>
      c.native_http_error_code_t.fromValue(value);
}

/// Per-request settings passed to HttpClient::Start().
///
/// Only GET and HEAD are available; the body is never uploaded. Headers are added to the platform's defaults, with the exception of Range, which is derived from range_start and range_end.
class HttpRequestOptions {
  /// Creates a [HttpRequestOptions] value.
  const HttpRequestOptions({
    required this.method,
    required this.headers,
    required this.rangeStart,
    required this.rangeEnd,
    required this.timeoutMs,
    required this.maxResponseBytes,
  });

  /// HTTP method; GET by default.
  final HttpMethod method;

  /// Extra request headers, sent in addition to the platform's defaults.
  final Map<String, String> headers;

  /// First byte to request (inclusive), or -1 for the whole resource.
  final int rangeStart;

  /// Last byte to request (inclusive). Only used when range_start is not -1; -1 then requests everything from range_start to the end of the resource.
  final int rangeEnd;

  /// Overall deadline in milliseconds; 0 or a negative value disables it.
  final int timeoutMs;

  /// Maximum response body size in bytes; 0 means unlimited.
  final int maxResponseBytes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HttpRequestOptions &&
          other.method == method &&
          _mapEquals(other.headers, headers) &&
          other.rangeStart == rangeStart &&
          other.rangeEnd == rangeEnd &&
          other.timeoutMs == timeoutMs &&
          other.maxResponseBytes == maxResponseBytes);

  @override
  int get hashCode => Object.hash(
    method,
    Object.hashAllUnordered(
      headers.entries.map((e) => Object.hash(e.key, e.value)),
    ),
    rangeStart,
    rangeEnd,
    timeoutMs,
    maxResponseBytes,
  );

  @override
  String toString() =>
      'HttpRequestOptions(method: $method, headers: $headers, rangeStart: $rangeStart, rangeEnd: $rangeEnd, timeoutMs: $timeoutMs, maxResponseBytes: $maxResponseBytes)';

  static bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (!b.containsKey(entry.key) || b[entry.key] != entry.value) {
        return false;
      }
    }
    return true;
  }

  /// Reads a [HttpRequestOptions] from its native C form.
  factory HttpRequestOptions.fromNative(c.native_http_request_options_t raw) =>
      HttpRequestOptions(
        method: HttpMethod.fromValue(raw.methodAsInt),
        headers: NativeFfi.readStringMap(raw.headers),
        rangeStart: raw.range_start,
        rangeEnd: raw.range_end,
        timeoutMs: raw.timeout_ms,
        maxResponseBytes: raw.max_response_bytes,
      );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_http_request_options_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_http_request_options_t>();
    pointer.ref.methodAsInt = method.value;
    if (headers.isNotEmpty) {
      final headersKeys = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(headers.length);
      final headersValues = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
        headers.length,
      );
      var headersIndex = 0;
      headers.forEach((key, value) {
        headersKeys[headersIndex] = key
            .toNativeUtf8(allocator: pkg_ffi.calloc)
            .cast<ffi.Char>();
        headersValues[headersIndex] = value
            .toNativeUtf8(allocator: pkg_ffi.calloc)
            .cast<ffi.Char>();
        headersIndex++;
      });
      pointer.ref.headers.keys = headersKeys;
      pointer.ref.headers.values = headersValues;
      pointer.ref.headers.count = headers.length;
    }
    pointer.ref.range_start = rangeStart;
    pointer.ref.range_end = rangeEnd;
    pointer.ref.timeout_ms = timeoutMs;
    pointer.ref.max_response_bytes = maxResponseBytes;
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_http_request_options_t> pointer) {
    if (pointer.ref.headers.keys != ffi.nullptr) {
      for (var i = 0; i < pointer.ref.headers.count; ++i) {
        if (pointer.ref.headers.keys[i] != ffi.nullptr) {
          pkg_ffi.calloc.free(pointer.ref.headers.keys[i]);
        }
      }
      pkg_ffi.calloc.free(pointer.ref.headers.keys);
    }
    if (pointer.ref.headers.values != ffi.nullptr) {
      for (var i = 0; i < pointer.ref.headers.count; ++i) {
        if (pointer.ref.headers.values[i] != ffi.nullptr) {
          pkg_ffi.calloc.free(pointer.ref.headers.values[i]);
        }
      }
      pkg_ffi.calloc.free(pointer.ref.headers.values);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Result of a single HttpClient request.
///
/// A response is valid whenever error is HttpErrorCode::None, including HTTP error statuses such as 404: status_code carries the server's answer. Any other error means the transfer did not complete; status_code is then 0 when no response arrived, and body holds whatever was received before the error.
class HttpResponse {
  /// Creates a [HttpResponse] value.
  const HttpResponse({
    required this.statusCode,
    required this.headers,
    required this.body,
    required this.contentLength,
    required this.bytesReceived,
    required this.error,
    required this.errorMessage,
  });

  /// HTTP status code (for example 200 or 206), or 0 when no response arrived.
  final int statusCode;

  /// Response header names (lower-case where the platform reports them) and values.
  final Map<String, String> headers;

  /// Response body; empty for HEAD requests.
  final Uint8List body;

  /// Content-Length or Content-Range total when known, otherwise -1.
  final int contentLength;

  /// Bytes of the body received so far.
  final int bytesReceived;

  /// Reason the request did not complete, or None on success.
  final HttpErrorCode error;

  /// Human-readable diagnostic for error; empty on success.
  final String? errorMessage;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HttpResponse &&
          other.statusCode == statusCode &&
          _mapEquals(other.headers, headers) &&
          _listEquals(other.body, body) &&
          other.contentLength == contentLength &&
          other.bytesReceived == bytesReceived &&
          other.error == error &&
          other.errorMessage == errorMessage);

  @override
  int get hashCode => Object.hash(
    statusCode,
    Object.hashAllUnordered(
      headers.entries.map((e) => Object.hash(e.key, e.value)),
    ),
    Object.hashAll(body),
    contentLength,
    bytesReceived,
    error,
    errorMessage,
  );

  @override
  String toString() =>
      'HttpResponse(statusCode: $statusCode, headers: $headers, body: $body, contentLength: $contentLength, bytesReceived: $bytesReceived, error: $error, errorMessage: $errorMessage)';

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  static bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (!b.containsKey(entry.key) || b[entry.key] != entry.value) {
        return false;
      }
    }
    return true;
  }

  /// Reads a [HttpResponse] from its native C form.
  factory HttpResponse.fromNative(c.native_http_response_t raw) => HttpResponse(
    statusCode: raw.status_code,
    headers: NativeFfi.readStringMap(raw.headers),
    body: NativeFfi.readBytes(raw.body),
    contentLength: raw.content_length,
    bytesReceived: raw.bytes_received,
    error: HttpErrorCode.fromValue(raw.errorAsInt),
    errorMessage: NativeFfi.fromCString(raw.error_message),
  );

  /// Allocates the C form; free it with [freeNative].
  ffi.Pointer<c.native_http_response_t> allocNative() {
    final pointer = pkg_ffi.calloc<c.native_http_response_t>();
    pointer.ref.status_code = statusCode;
    if (headers.isNotEmpty) {
      final headersKeys = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(headers.length);
      final headersValues = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(
        headers.length,
      );
      var headersIndex = 0;
      headers.forEach((key, value) {
        headersKeys[headersIndex] = key
            .toNativeUtf8(allocator: pkg_ffi.calloc)
            .cast<ffi.Char>();
        headersValues[headersIndex] = value
            .toNativeUtf8(allocator: pkg_ffi.calloc)
            .cast<ffi.Char>();
        headersIndex++;
      });
      pointer.ref.headers.keys = headersKeys;
      pointer.ref.headers.values = headersValues;
      pointer.ref.headers.count = headers.length;
    }
    pointer.ref.body.data = NativeFfi.allocBytesBuffer(body);
    pointer.ref.body.length = body.length;
    pointer.ref.content_length = contentLength;
    pointer.ref.bytes_received = bytesReceived;
    pointer.ref.errorAsInt = error.value;
    pointer.ref.error_message = errorMessage == null
        ? ffi.nullptr
        : errorMessage!.toNativeUtf8().cast<ffi.Char>();
    return pointer;
  }

  /// Frees a native C struct previously allocated by [allocNative].
  static void freeNative(ffi.Pointer<c.native_http_response_t> pointer) {
    if (pointer.ref.headers.keys != ffi.nullptr) {
      for (var i = 0; i < pointer.ref.headers.count; ++i) {
        if (pointer.ref.headers.keys[i] != ffi.nullptr) {
          pkg_ffi.calloc.free(pointer.ref.headers.keys[i]);
        }
      }
      pkg_ffi.calloc.free(pointer.ref.headers.keys);
    }
    if (pointer.ref.headers.values != ffi.nullptr) {
      for (var i = 0; i < pointer.ref.headers.count; ++i) {
        if (pointer.ref.headers.values[i] != ffi.nullptr) {
          pkg_ffi.calloc.free(pointer.ref.headers.values[i]);
        }
      }
      pkg_ffi.calloc.free(pointer.ref.headers.values);
    }
    if (pointer.ref.body.data != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.body.data);
    }
    if (pointer.ref.error_message != ffi.nullptr) {
      pkg_ffi.calloc.free(pointer.ref.error_message);
    }
    pkg_ffi.calloc.free(pointer);
  }
}

/// Base class of the events emitted by HttpClient.
sealed class HttpClientEvent {
  /// Creates a [HttpClientEvent].
  const HttpClientEvent();

  /// Identifier of the HttpClient that emitted the event.
  HttpClientId get clientId;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static HttpClientEvent? fromNative(c.native_http_client_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_http_client_event_type_t
            .NATIVE_HTTP_CLIENT_EVENT_TYPE_PROGRESS
            .value) {
      return HttpClientProgressEvent(
        clientId: raw.client_id,
        bytesReceived: raw.data.progress.bytes_received,
        contentLength: raw.data.progress.content_length,
      );
    }
    if (raw.typeAsInt ==
        c
            .native_http_client_event_type_t
            .NATIVE_HTTP_CLIENT_EVENT_TYPE_RESPONSE
            .value) {
      return HttpClientResponseEvent(
        clientId: raw.client_id,
        statusCode: raw.data.response.status_code,
        headers: NativeFfi.readStringMap(raw.data.response.headers),
        body: NativeFfi.readBytes(raw.data.response.body),
        contentLength: raw.data.response.content_length,
        bytesReceived: raw.data.response.bytes_received,
        error: HttpErrorCode.fromValue(raw.data.response.errorAsInt),
        errorMessage: NativeFfi.fromCString(raw.data.response.error_message),
        response: HttpResponse.fromNative(raw.data.response.response),
      );
    }
    return null;
  }
}

/// Emitted on the main thread while the response body is being received.
///
/// Only emitted when the body has a known or non-zero size; HEAD requests and empty bodies emit no progress event.
final class HttpClientProgressEvent extends HttpClientEvent {
  /// Creates a [HttpClientProgressEvent].
  const HttpClientProgressEvent({
    required this.clientId,
    required this.bytesReceived,
    required this.contentLength,
  });

  @override
  final HttpClientId clientId;

  /// Bytes of the body received so far.
  final int bytesReceived;

  /// Total body size when known (Content-Length or Content-Range total), otherwise -1.
  final int contentLength;
}

/// Emitted once on the main thread when the request finished, failed, timed out, or was cancelled. Exactly one is emitted per Start().
final class HttpClientResponseEvent extends HttpClientEvent {
  /// Creates a [HttpClientResponseEvent].
  const HttpClientResponseEvent({
    required this.clientId,
    required this.statusCode,
    required this.headers,
    required this.body,
    required this.contentLength,
    required this.bytesReceived,
    required this.error,
    required this.errorMessage,
    required this.response,
  });

  @override
  final HttpClientId clientId;

  /// HTTP status code, or 0 when no response arrived.
  final int statusCode;

  /// Response headers.
  final Map<String, String> headers;

  /// Response body; empty for HEAD requests.
  final Uint8List body;

  /// Total body size when known, otherwise -1.
  final int contentLength;

  /// Bytes of the body received.
  final int bytesReceived;

  /// Reason the request did not complete, or HttpErrorCode::None on success.
  final HttpErrorCode error;

  /// Human-readable diagnostic for error; empty on success.
  final String? errorMessage;

  /// The complete response, by value.
  final HttpResponse response;
}

/// Minimal HTTP client for downloading a resource with GET or HEAD.
///
/// An HttpClient runs one request at a time on a worker thread and reports progress and completion as events on the main thread. Cancel() aborts an in-flight request; the response event then carries HttpErrorCode::Cancelled. A Range request asks for a byte range through HttpRequestOptions. Redirects are followed by the platform backend (up to its own limit).
///
/// This is intentionally not a general-purpose HTTP stack: there is no request body, no streaming sink, no cookie jar and no cache. Use it for small downloads, connectivity probes and software update manifests.
///
/// Typical usage:
///
/// ```cpp
/// using namespace nativeapi;
/// HttpClient client;
/// client.AddListener<HttpClientProgressEvent>([](const HttpClientProgressEvent& e) {
///   UpdateProgressBar(e.GetBytesReceived(), e.GetContentLength());
/// });
/// client.AddListener<HttpClientResponseEvent>([](const HttpClientResponseEvent& e) {
///   if (e.GetError() != HttpErrorCode::None) return;
///   Save(e.GetBody());
/// });
/// HttpRequestOptions options;
/// options.timeout_ms = 10000;
/// client.Start("https://example.com/file.bin", options);
/// ```
///
/// **Note:** Not thread-safe: call Start(), Cancel() and the setters from the main thread; events are emitted on the main thread.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - NSURLSession on a worker thread.
/// - Windows: ✅ Fully supported - WinHTTP on a worker thread.
/// - Linux: ⚠️ Optional backend - libcurl when found by CMake (pkg-config `libcurl`); otherwise IsSupported() is false.
/// - Android: ❌ Not supported - use the host's HTTP stack; IsSupported() is false.
/// - iOS: ✅ Fully supported - NSURLSession on a worker thread.
/// - OpenHarmony: ❌ Not supported - use the host's HTTP stack; IsSupported() is false.
/// - WASI: ❌ Not supported - use fetch() from the host; IsSupported() is false.
class HttpClient extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  HttpClient.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_http_client_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  HttpClient.borrowed(super.nativeHandle) : super.borrowed();

  /// Creates a new `HttpClient`; returns null if the native side failed.
  static HttpClient? create() {
    final handle = c.native_http_client_create();
    if (handle == 0) return null;
    return HttpClient.fromHandle(handle);
  }

  /// Whether the platform has an HTTP backend.
  static bool isSupported() {
    return c.native_http_client_is_supported();
  }

  /// Identifier of this client.
  HttpClientId get id {
    return c.native_http_client_get_id(nativeHandle);
  }

  /// Starts a request on a worker thread.
  ///
  /// Events are emitted on the main thread. A client runs one request at a time: Start() while IsActive() is true returns false.
  ///
  /// - `url`: Absolute http: or https: URL.
  /// - `options`: Request settings.
  ///
  /// Returns: true if the request was started; false for an unsupported platform, an invalid URL, or a request already in flight.
  bool start(String url, HttpRequestOptions options) {
    final urlNative = url.toNativeUtf8().cast<ffi.Char>();
    final optionsPointer = options.allocNative();
    final result = c.native_http_client_start(
      nativeHandle,
      urlNative,
      optionsPointer.ref,
    );
    pkg_ffi.calloc.free(urlNative);
    HttpRequestOptions.freeNative(optionsPointer);
    return result;
  }

  /// Cancels an in-flight request.
  ///
  /// Safe to call when no request is running. The response event for the cancelled request carries HttpErrorCode::Cancelled.
  ///
  /// Cancellation is observed between the backend's blocking steps (connect, header read, each body chunk), so a request that is still connecting may finish with another error code instead.
  void cancel() {
    c.native_http_client_cancel(nativeHandle);
  }

  /// Whether a request is running and its response event is still pending.
  bool get isActive {
    return c.native_http_client_is_active(nativeHandle);
  }

  /// The URL of the current or last request; empty before Start().
  String? get url {
    final resultPointer = c.native_http_client_get_url(nativeHandle);
    return NativeFfi.consumeCString(resultPointer);
  }

  /// Registers [callback] for every `HttpClientEvent` this `HttpClient` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(HttpClientEvent) callback) {
    final callable =
        ffi.NativeCallable<
          ffi.Void Function(
            ffi.Pointer<ffi.Void>,
            ffi.Uint64,
            ffi.Pointer<ffi.Void>,
          )
        >.listener((
          ffi.Pointer<ffi.Void> event,
          int delivery,
          ffi.Pointer<ffi.Void> _,
        ) {
          unawaited(
            NativeCallbacks.deliverEvent(
              delivery,
              () => event == ffi.nullptr
                  ? null
                  : HttpClientEvent.fromNative(
                      event.cast<c.native_http_client_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_http_client_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_http_client_remove_listener(nativeHandle, listenerId);
}
