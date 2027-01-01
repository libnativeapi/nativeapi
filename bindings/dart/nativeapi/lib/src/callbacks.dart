// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import 'dart:async';
import 'dart:ffi' as ffi;
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;

/// Shared lifecycle base for every native handle-backed wrapper.
abstract class NativeHandle implements ffi.Finalizable {
  /// Adopts a handle returned by the C API and releases it when this
  /// object becomes unreachable.
  NativeHandle.fromHandle(this.nativeHandle, void Function(int) free)
    : _free = free {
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
  NativeHandle.borrowed(this.nativeHandle) : _free = null;

  /// The underlying handle-table entry.
  final int nativeHandle;
  final void Function(int)? _free;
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

  /// Releases the underlying native resource immediately rather than waiting
  /// for garbage collection. Safe to call more than once; a no-op on borrowed
  /// wrappers.
  void dispose() {
    final free = _free;
    if (free == null || _disposed) return;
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
    free(nativeHandle);
  }
}

/// Shared C ABI conversion helpers used by generated native modules.
abstract final class NativeFfi {
  static String? fromCString(ffi.Pointer<ffi.Char> ptr) =>
      ptr == ffi.nullptr ? null : ptr.cast<pkg_ffi.Utf8>().toDartString();

  static String? consumeCString(ffi.Pointer<ffi.Char> ptr) {
    if (ptr == ffi.nullptr) return null;
    final result = ptr.cast<pkg_ffi.Utf8>().toDartString();
    c.free_c_str(ptr);
    return result;
  }

  static Uint8List readBytes(c.native_bytes_t raw) {
    if (raw.data == ffi.nullptr || raw.length == 0) return Uint8List(0);
    return Uint8List.fromList(raw.data.asTypedList(raw.length));
  }

  static Uint8List readBytesView(c.native_bytes_view_t raw) {
    if (raw.data == ffi.nullptr || raw.length == 0) return Uint8List(0);
    return Uint8List.fromList(raw.data.asTypedList(raw.length));
  }

  static Uint8List consumeBytes(c.native_bytes_t raw) {
    try {
      return readBytes(raw);
    } finally {
      c.free_native_bytes(raw);
    }
  }

  static ffi.Pointer<ffi.Uint8> allocBytesBuffer(Uint8List bytes) {
    if (bytes.isEmpty) return ffi.nullptr;
    final ptr = pkg_ffi.calloc<ffi.Uint8>(bytes.length);
    ptr.asTypedList(bytes.length).setAll(0, bytes);
    return ptr;
  }

  static List<String> readStringList(c.native_string_list_t list) {
    if (list.items == ffi.nullptr) return <String>[];
    return [
      for (var i = 0; i < list.count; i++)
        list.items[i] == ffi.nullptr
            ? ''
            : list.items[i].cast<pkg_ffi.Utf8>().toDartString(),
    ];
  }

  static List<String> consumeStringList(c.native_string_list_t list) {
    final items = readStringList(list);
    final ptr = pkg_ffi.calloc<c.native_string_list_t>();
    ptr.ref = list;
    c.native_string_list_free(ptr);
    pkg_ffi.calloc.free(ptr);
    return items;
  }

  static Map<String, String> readStringMap(c.native_string_map_t raw) {
    final entries = <String, String>{};
    if (raw.keys != ffi.nullptr && raw.values != ffi.nullptr) {
      for (var i = 0; i < raw.count; i++) {
        final key = raw.keys[i];
        if (key == ffi.nullptr) continue;
        final value = raw.values[i];
        entries[key.cast<pkg_ffi.Utf8>().toDartString()] = value == ffi.nullptr
            ? ''
            : value.cast<pkg_ffi.Utf8>().toDartString();
      }
    }
    return entries;
  }

  static Map<String, String> consumeStringMap(c.native_string_map_t raw) {
    final entries = readStringMap(raw);
    final ptr = pkg_ffi.calloc<c.native_string_map_t>();
    ptr.ref = raw;
    c.native_string_map_free(ptr);
    pkg_ffi.calloc.free(ptr);
    return entries;
  }

  static T? retainOwned<T>(int handle, T Function(int) wrap) {
    final retained = handle == 0 ? 0 : c.native_handle_retain(handle);
    return retained == 0 ? null : wrap(retained);
  }

  static bool validUtf8String(String? value) {
    if (value == null) return true;
    final units = value.codeUnits;
    for (var i = 0; i < units.length; ++i) {
      final unit = units[i];
      if (unit == 0) return false;
      if (unit >= 0xd800 && unit <= 0xdbff) {
        if (++i == units.length || units[i] < 0xdc00 || units[i] > 0xdfff) {
          return false;
        }
      } else if (unit >= 0xdc00 && unit <= 0xdfff) {
        return false;
      }
    }
    return true;
  }

  static bool validClipboardText(String? value) => validUtf8String(value);
}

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
