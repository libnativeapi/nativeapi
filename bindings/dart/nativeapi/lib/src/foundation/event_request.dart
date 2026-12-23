// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// One deferred vote on a cancellable event request.
///
/// Obtain a decision with EventRequest::Defer() during an event callback, keep it while awaiting a user response, then call Accept() or Cancel(). A decision can be resolved once, from any thread. Destroying an unresolved decision cancels the request; it never silently approves an unanswered confirmation. One cancellation wins over every other listener's acceptance.
class EventDecision implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  EventDecision.fromHandle(this.nativeHandle) : _owned = true {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  EventDecision.borrowed(this.nativeHandle) : _owned = false;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final bool _owned;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize_box),
  );

  /// Releases the handle now instead of at collection.
  void dispose() {
    if (!_owned || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    c.native_event_decision_free(nativeHandle);
  }

  /// Accept this vote; false if the decision or request already ended.
  bool accept() {
    return c.native_event_decision_accept(nativeHandle);
  }

  /// Cancel this vote; false if the decision or request already ended.
  bool cancel() {
    return c.native_event_decision_cancel(nativeHandle);
  }

  /// Whether this vote still awaits a response on a pending request.
  bool get isPending {
    return c.native_event_decision_is_pending(nativeHandle);
  }
}

/// Shared decision state for one cancellable event.
///
/// Events carry a shared request rather than copying a cancellation flag. Every listener observes the same live state, including across language bindings. Call Cancel() during the callback to veto the action. For asynchronous work, call Defer() before returning and resolve the returned EventDecision later. A listener that does neither accepts the action when its callback ends.
///
/// The action is allowed only after event delivery and every deferred vote end without cancellation. A single veto cancels it. No method blocks waiting for another listener, and all methods are thread-safe. Native continuations are responsible for returning to their platform's UI thread.
///
/// Required system requests may be non-cancellable: IsCancelable() is false, Cancel() fails and Defer() returns nullptr. Such requests cannot be delayed by a listener. Completed or invalidated requests safely reject late replies. Requests are created by the event's producer, never by consumers.
class EventRequest implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  EventRequest.fromHandle(this.nativeHandle) : _owned = true {
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.attach(
        this,
        ffi.Pointer<ffi.Void>.fromAddress(nativeHandle),
        detach: this,
      );
    } else {
      final box = c.native_handle_box(nativeHandle);
      if (box != ffi.nullptr) {
        _finalizerBox = box;
        _boxedFinalizer.attach(this, box, detach: this);
      }
    }
  }

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  EventRequest.borrowed(this.nativeHandle) : _owned = false;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final bool _owned;
  bool _disposed = false;
  ffi.Pointer<ffi.Void>? _finalizerBox;

  static final _finalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize),
  );

  static final _boxedFinalizer = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_handle_finalize_box),
  );

  /// Releases the handle now instead of at collection.
  void dispose() {
    if (!_owned || _disposed) return;
    _disposed = true;
    if (ffi.sizeOf<ffi.IntPtr>() >= 8) {
      _finalizer.detach(this);
    } else {
      _boxedFinalizer.detach(this);
      final box = _finalizerBox;
      _finalizerBox = null;
      if (box != null && box != ffi.nullptr) {
        c.native_handle_box_free(box);
      }
    }
    c.native_event_request_free(nativeHandle);
  }

  /// Whether the producer permits cancellation or deferred replies.
  bool get isCancelable {
    return c.native_event_request_is_cancelable(nativeHandle);
  }

  /// Whether any listener has vetoed this request.
  bool get isCancelled {
    return c.native_event_request_is_cancelled(nativeHandle);
  }

  /// Whether event delivery or a deferred vote is still outstanding.
  bool get isPending {
    return c.native_event_request_is_pending(nativeHandle);
  }

  /// Veto a pending request; false if required, cancelled or ended.
  bool cancel() {
    return c.native_event_request_cancel(nativeHandle);
  }

  /// Keep the request pending beyond the current callback.
  ///
  /// Keep the returned object until explicitly accepting or cancelling it. Dropping the last reference before responding cancels the request.
  ///
  /// Returns: An owned decision, or nullptr if required, cancelled or ended, or if allocation fails (which cancels the request).
  EventDecision? defer() {
    final handle = c.native_event_request_defer(nativeHandle);
    if (handle == 0) return null;
    return EventDecision.fromHandle(handle);
  }
}
