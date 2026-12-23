// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import 'dart:async';
import 'dart:ffi' as ffi;
import 'dart:math' as math;

import 'package:cnativeapi/cnativeapi.dart' as c;

/// A callable the core holds. When the isolate group shuts down with it still
/// registered (a Flutter hot restart, for one), its native finalizer revokes
/// the token, so the core stops calling a function pointer that died with it.
final class _Registration implements ffi.Finalizable {
  _Registration(this.callable);

  final ffi.NativeCallable<Function> callable;
}

/// Owns every NativeCallable handed to the C API until the core releases it.
abstract final class NativeCallbacks {
  static final _callables = <int, _Registration>{};

  /// The core ignores a revoked token for good, so tokens are never reused,
  /// not even by the isolate that replaces this one: each starts from its own
  /// random prefix. Tokens stay within pointer width on 32-bit targets so
  /// `Pointer.fromAddress(token)` never truncates the prefix.
  static final bool _is64Bit = ffi.sizeOf<ffi.IntPtr>() >= 8;
  static final int _tokenPrefix = _is64Bit
      ? math.Random.secure().nextInt(0x7fffffff) + 1
      : math.Random.secure().nextInt(0x7fff) + 1;
  static var _nextToken = 0;

  static final _revoker = ffi.NativeFinalizer(
    ffi.Native.addressOf<
      ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
    >(c.native_user_data_revoke),
  );

  /// Keeps borrowed event handles valid across the callback's asynchronous work.
  /// Removal suppresses callbacks that have not begun, without closing their
  /// NativeCallable until every delivery has released its payload.
  static Future<void> deliverEvent<T>(
    int delivery,
    T? Function() convert,
    FutureOr<void> Function(T) callback,
  ) async {
    var accept = false;
    try {
      if (!c.native_event_delivery_is_active(delivery)) return;
      final value = convert();
      if (value == null) return;
      await callback(value);
      accept = true;
    } finally {
      c.native_event_delivery_complete(delivery, accept);
    }
  }

  /// The user_data to pass with [callable]: a token the release maps back to
  /// it. Null for a null callable, which has nothing to release.
  static ffi.Pointer<ffi.Void> userData(
    ffi.NativeCallable<Function>? callable,
  ) {
    if (callable == null) return ffi.nullptr;
    final token = _is64Bit
        ? ((_tokenPrefix << 32) | (++_nextToken & 0xffffffff))
        : ((_tokenPrefix << 16) |
              ((++_nextToken & 0xffff) == 0 ? 1 : (_nextToken & 0xffff)));
    final registration = _Registration(callable);
    _revoker.attach(
      registration,
      ffi.Pointer<ffi.Void>.fromAddress(token),
      detach: registration,
    );
    _callables[token] = registration;
    return ffi.Pointer<ffi.Void>.fromAddress(token);
  }

  /// The release function to pass with every callback. The core may call it
  /// from any thread, so it is a listener: the callable is closed on this
  /// isolate, after the native side has already let go of it.
  static ffi.Pointer<
    ffi.NativeFunction<ffi.Void Function(ffi.Pointer<ffi.Void>)>
  >
  get release => _release.nativeFunction;

  static final _release =
      ffi.NativeCallable<ffi.Void Function(ffi.Pointer<ffi.Void>)>.listener((
        ffi.Pointer<ffi.Void> userData,
      ) {
        final registration = _callables.remove(userData.address);
        if (registration == null) return;
        _revoker.detach(registration);
        registration.callable.close();
      })..keepIsolateAlive = false;
}
