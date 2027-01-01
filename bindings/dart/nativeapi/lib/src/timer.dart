// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

// ignore_for_file: unused_import, unnecessary_import

import 'dart:async' hide Timer;
import 'dart:ffi' as ffi;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

import 'shared_types.dart';
import 'callbacks.dart';
import 'support.dart';

/// Base class for events emitted by Timer.
sealed class TimerEvent {
  /// Creates a [TimerEvent].
  const TimerEvent();

  /// Returns the id of the Timer that emitted this event.
  TimerId get timerId;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static TimerEvent? fromNative(c.native_timer_event_t raw) {
    if (raw.typeAsInt ==
        c.native_timer_event_type_t.NATIVE_TIMER_EVENT_TYPE_TICK.value) {
      return TimerTickEvent(timerId: raw.timer_id);
    }
    return null;
  }
}

/// Emitted on the main thread each time a Timer fires.
final class TimerTickEvent extends TimerEvent {
  /// Creates a [TimerTickEvent].
  const TimerTickEvent({required this.timerId});

  @override
  final TimerId timerId;
}

/// Base class for events emitted by FrameClock.
sealed class FrameClockEvent {
  /// Creates a [FrameClockEvent].
  const FrameClockEvent();

  /// Returns the id of the FrameClock that emitted this event.
  FrameClockId get frameClockId;

  /// Returns the number of frames emitted since Start(), starting at 1.
  int get frameCount;

  /// Returns the seconds elapsed since the previous frame; the first frame reports 0.
  double get deltaSeconds;

  /// Reads the event out of its C form. Returns null for a variant this
  /// binding does not know about.
  static FrameClockEvent? fromNative(c.native_frame_clock_event_t raw) {
    if (raw.typeAsInt ==
        c
            .native_frame_clock_event_type_t
            .NATIVE_FRAME_CLOCK_EVENT_TYPE_TICK
            .value) {
      return FrameClockTickEvent(
        frameClockId: raw.frame_clock_id,
        frameCount: raw.frame_count,
        deltaSeconds: raw.delta_seconds,
      );
    }
    return null;
  }
}

/// Emitted on the main thread once per frame while a FrameClock is running.
final class FrameClockTickEvent extends FrameClockEvent {
  /// Creates a [FrameClockTickEvent].
  const FrameClockTickEvent({
    required this.frameClockId,
    required this.frameCount,
    required this.deltaSeconds,
  });

  @override
  final FrameClockId frameClockId;
  @override
  final int frameCount;
  @override
  final double deltaSeconds;
}

/// A main-loop timer that emits TimerTickEvent on the main thread.
///
/// Timer is the Layer 1 primitive every binding previously hand-rolled (SetTimer, CFRunLoopTimer, g_timeout_add): one-shot and repeating callbacks scheduled on the platform's main loop, so no second event loop or per-binding thread is needed. The tick is delivered as an event on the main thread; the Timer itself owns no thread on desktop platforms.
///
/// A Timer that has listeners starts its native source on Start(). Stop() cancels it; Start() on a stopped timer restarts it. A one-shot timer (IsRepeating() false) stops itself after the first tick and must be restarted with Start() to fire again.
///
/// Typical usage:
///
/// ```cpp
/// using namespace nativeapi;
/// Timer timer;
/// timer.SetInterval(500);
/// timer.AddListener<TimerTickEvent>([](const TimerTickEvent& event) { OnTick(event); });
/// timer.Start();   // TimerTickEvent every 500 ms until Stop()
/// ```
///
/// **Note:** Not thread-safe: construct the Timer, call Start()/Stop() and destroy it on the main thread; events are emitted on the main thread.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - NSTimer on the main run loop (common modes).
/// - Windows: ✅ Fully supported - SetTimer on the main thread's message queue; resolution is the system timer granularity (about 15.6 ms) unless the host raised it, so intervals below that are rounded up.
/// - Linux: ✅ Fully supported - g_timeout_add_full on the default main context.
/// - Android: ⚠️ Worker thread - A worker thread sleeps between ticks and posts each one to the main Looper; needs an initialized host (otherwise IsSupported() is false and Start() returns false).
/// - iOS: ✅ Fully supported - NSTimer on the main run loop.
/// - OpenHarmony: ⚠️ Worker thread - Posted through the initialized UI host; without one IsSupported() is false and Start() returns false.
class Timer extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  Timer.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_timer_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  Timer.borrowed(super.nativeHandle) : super.borrowed();

  /// Constructs a repeating 1000 ms timer that is not running.
  ///
  /// Returns `null` if the native side failed.
  static Timer? create() {
    final handle = c.native_timer_create();
    if (handle == 0) return null;
    return Timer.fromHandle(handle);
  }

  /// Checks whether timers can be scheduled on this platform.
  ///
  /// Returns: true when Start() can schedule a native or main-thread timer source; false on platforms without a main loop (plain WASI) and on Android / OpenHarmony before the host is initialized.
  static bool isSupported() {
    return c.native_timer_is_supported();
  }

  /// Returns the id of this timer, unique for the lifetime of the process.
  TimerId get id {
    return c.native_timer_get_id(nativeHandle);
  }

  /// Sets the interval between ticks in milliseconds (at least 1.0).
  set interval(double value) {
    c.native_timer_set_interval(nativeHandle, value);
  }

  /// Returns the interval between ticks in milliseconds. Default 1000.
  double get interval {
    return c.native_timer_get_interval(nativeHandle);
  }

  /// Sets whether the timer repeats after its first tick.
  ///
  /// - `isRepeating`: true to tick until Stop(); false to tick once per Start().
  ///
  /// Returns: false if the timer is running; the value is then left unchanged.
  bool setRepeating(bool isRepeating) {
    return c.native_timer_set_repeating(nativeHandle, isRepeating);
  }

  /// Checks if the timer repeats after its first tick. Default true.
  bool get isRepeating {
    return c.native_timer_is_repeating(nativeHandle);
  }

  /// Starts (or restarts) the timer.
  ///
  /// Returns: false if timers are unsupported on this platform or the native source could not be scheduled; the timer is then not running.
  bool start() {
    return c.native_timer_start(nativeHandle);
  }

  /// Stops the timer. Returns false unless it was running.
  bool stop() {
    return c.native_timer_stop(nativeHandle);
  }

  /// Checks if the timer is running and will emit further ticks.
  bool get isActive {
    return c.native_timer_is_active(nativeHandle);
  }

  /// Registers [callback] for every `TimerEvent` this `Timer` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(TimerEvent) callback) {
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
                  : TimerEvent.fromNative(
                      event.cast<c.native_timer_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_timer_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_timer_remove_listener(nativeHandle, listenerId);
}

/// A per-frame callback clock that emits FrameClockTickEvent on the main thread.
///
/// FrameClock drives animations and render loops from the platform's main loop at a fixed frame rate, or at the display refresh rate where the platform can report it (SetFrameRate(0)). Each tick carries the frame count and the seconds elapsed since the previous frame, so callers do not need their own clock. It is a Timer in frame terms: no thread of its own on desktop platforms, events on the main thread, lazy start on the first tick.
///
/// Typical usage:
///
/// ```cpp
/// using namespace nativeapi;
/// FrameClock clock;
/// clock.SetFrameRate(0);  // display refresh rate where available
/// clock.AddListener<FrameClockTickEvent>([](const FrameClockTickEvent& e) {
///   Advance(e.GetDeltaSeconds());
/// });
/// clock.Start();
/// ```
///
/// **Note:** Not thread-safe: construct the FrameClock, call Start()/Stop() and destroy it on the main thread; events are emitted on the main thread.
///
/// **Note:** Platform availability:
/// - macOS: ✅ Fully supported - NSTimer; frame rate 0 reads the main display's refresh rate (60 when unknown). Ticks arrive during live resize and scrolling because the timer is scheduled in common run loop modes.
/// - Windows: ✅ Fully supported - SetTimer; frame rate 0 reads the current display mode's refresh rate. The system timer granularity (about 15.6 ms) caps the achievable rate near 60 fps.
/// - Linux: ✅ Fully supported - g_timeout_add_full; frame rate 0 falls back to 60.
/// - Android: ⚠️ Worker thread - Posted to the main Looper through an initialized host; frame rate 0 falls back to 60.
/// - iOS: ✅ Fully supported - NSTimer; frame rate 0 falls back to 60.
/// - OpenHarmony: ⚠️ Worker thread - Posted through the initialized UI host; frame rate 0 falls back to 60.
class FrameClock extends NativeHandle {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  FrameClock.fromHandle(int nativeHandle)
    : super.fromHandle(nativeHandle, c.native_frame_clock_free);

  /// Wraps a handle owned elsewhere; releasing it stays the owner's job.
  FrameClock.borrowed(super.nativeHandle) : super.borrowed();

  /// Constructs a stopped frame clock targeting the display refresh rate.
  ///
  /// Returns `null` if the native side failed.
  static FrameClock? create() {
    final handle = c.native_frame_clock_create();
    if (handle == 0) return null;
    return FrameClock.fromHandle(handle);
  }

  /// Checks whether a frame clock can run on this platform.
  ///
  /// Returns: true when Start() can schedule frames; see Timer::IsSupported().
  static bool isSupported() {
    return c.native_frame_clock_is_supported();
  }

  /// Returns the id of this frame clock, unique for the lifetime of the process.
  FrameClockId get id {
    return c.native_frame_clock_get_id(nativeHandle);
  }

  /// Sets the target frame rate in frames per second.
  ///
  /// - `frameRate`: Frames per second in the range 1.0 to 1000.0, or 0 to follow the display refresh rate where the platform reports it (60 otherwise).
  ///
  /// Returns: false if the clock is running or the value is out of range.
  bool setFrameRate(double frameRate) {
    return c.native_frame_clock_set_frame_rate(nativeHandle, frameRate);
  }

  /// Returns the configured frame rate in frames per second; 0 means display rate.
  double get frameRate {
    return c.native_frame_clock_get_frame_rate(nativeHandle);
  }

  /// Returns the frame interval the clock is actually using, in milliseconds.
  double get interval {
    return c.native_frame_clock_get_interval(nativeHandle);
  }

  /// Starts (or restarts) the clock; the frame count restarts at 1.
  ///
  /// Returns: false if unsupported or the source could not be scheduled.
  bool start() {
    return c.native_frame_clock_start(nativeHandle);
  }

  /// Stops the clock. Returns false unless it was running.
  bool stop() {
    return c.native_frame_clock_stop(nativeHandle);
  }

  /// Checks if the clock is running and will emit further frames.
  bool get isActive {
    return c.native_frame_clock_is_active(nativeHandle);
  }

  /// Registers [callback] for every `FrameClockEvent` this `FrameClock` emits.
  ///
  /// Delivered on the registering isolate, including events from native UI threads.
  /// The callback may return a Future; borrowed handles stay valid until it completes.
  /// Events queued before removal are skipped if their callback has not started.
  ListenerId addListener(FutureOr<void> Function(FrameClockEvent) callback) {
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
                  : FrameClockEvent.fromNative(
                      event.cast<c.native_frame_clock_event_t>().ref,
                    ),
              callback,
            ),
          );
        });
    return c.native_frame_clock_add_listener_async(
      nativeHandle,
      callable.nativeFunction.cast(),
      NativeCallbacks.userData(callable),
      NativeCallbacks.release,
    );
  }

  /// Unregisters a listener. Returns false if unknown.
  bool removeListener(ListenerId listenerId) =>
      c.native_frame_clock_remove_listener(nativeHandle, listenerId);
}
