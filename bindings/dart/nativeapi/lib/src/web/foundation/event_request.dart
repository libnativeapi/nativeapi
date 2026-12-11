// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import '../unsupported.dart';

/// One deferred vote on a cancellable event request.
///
/// Obtain a decision with EventRequest::Defer() during an event callback, keep it while awaiting a user response, then call Accept() or Cancel(). A decision can be resolved once, from any thread. Destroying an unresolved decision cancels the request; it never silently approves an unanswered confirmation. One cancellation wins over every other listener's acceptance.
class EventDecision {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  EventDecision.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  EventDecision.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Accept this vote; false if the decision or request already ended.
  bool accept() => unsupported();

  /// Cancel this vote; false if the decision or request already ended.
  bool cancel() => unsupported();

  /// Whether this vote still awaits a response on a pending request.
  bool get isPending => unsupported();
}

/// Shared decision state for one cancellable event.
///
/// Events carry a shared request rather than copying a cancellation flag. Every listener observes the same live state, including across language bindings. Call Cancel() during the callback to veto the action. For asynchronous work, call Defer() before returning and resolve the returned EventDecision later. A listener that does neither accepts the action when its callback ends.
///
/// The action is allowed only after event delivery and every deferred vote end without cancellation. A single veto cancels it. No method blocks waiting for another listener, and all methods are thread-safe. Native continuations are responsible for returning to their platform's UI thread.
///
/// Required system requests may be non-cancellable: IsCancelable() is false, Cancel() fails and Defer() returns nullptr. Such requests cannot be delayed by a listener. Completed or invalidated requests safely reject late replies. Requests are created by the event's producer, never by consumers.
class EventRequest {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  EventRequest.fromHandle(this.nativeHandle);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  EventRequest.borrowed(this.nativeHandle);

  /// The underlying handle-table entry.
  final int nativeHandle;

  /// Releases the handle now instead of at collection.
  void dispose() => unsupported();

  /// Whether the producer permits cancellation or deferred replies.
  bool get isCancelable => unsupported();

  /// Whether any listener has vetoed this request.
  bool get isCancelled => unsupported();

  /// Whether event delivery or a deferred vote is still outstanding.
  bool get isPending => unsupported();

  /// Veto a pending request; false if required, cancelled or ended.
  bool cancel() => unsupported();

  /// Keep the request pending beyond the current callback.
  ///
  /// Keep the returned object until explicitly accepting or cancelling it. Dropping the last reference before responding cancels the request.
  ///
  /// Returns: An owned decision, or nullptr if required, cancelled or ended, or if allocation fails (which cancels the request).
  EventDecision? defer() => unsupported();
}
