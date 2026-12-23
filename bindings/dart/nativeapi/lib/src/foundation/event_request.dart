// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import '../shared_types.dart';
import '../callbacks.dart';

/// One deferred vote on a cancellable event request.
///
/// Obtain a decision with EventRequest::Defer() during an event callback, keep it while awaiting a user response, then call Accept() or Cancel(). A decision can be resolved once, from any thread. Destroying an unresolved decision cancels the request; it never silently approves an unanswered confirmation. One cancellation wins over every other listener's acceptance.
class EventDecision extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  EventDecision.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_event_decision_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  EventDecision.borrowed(super.nativeHandle) : super.borrowed();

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
class EventRequest extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  EventRequest.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_event_request_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  EventRequest.borrowed(super.nativeHandle) : super.borrowed();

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
