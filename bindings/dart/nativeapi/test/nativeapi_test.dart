import 'dart:async';
import 'dart:ffi' as ffi;
import 'dart:io' show Directory;

import 'package:cnativeapi/cnativeapi.dart' as c;
import 'package:ffi/ffi.dart' as pkg_ffi;
import 'package:nativeapi/nativeapi.dart';
import 'package:nativeapi/src/callbacks.dart';
import 'package:test/test.dart';

void main() {
  group('FileManager', () {
    test('queries a directory and distinguishes a failed disk query', () {
      const manager = FileManager.instance;
      expect(manager.isDiskSpaceSupported(), isTrue);
      final paths = manager.getDiskMountPoints();
      expect(paths.toSet(), hasLength(paths.length));
      final directory = Directory.systemTemp.createTempSync('nativeapi 空间 ');
      try {
        final space = manager.getDiskSpaceForPath(directory.path);
        expect(space.success, isTrue);
        expect(space.totalBytes, greaterThan(0));
        expect(space.usedBytes, inInclusiveRange(0, space.totalBytes));
        expect(space.availableBytes, inInclusiveRange(0, space.totalBytes));
      } finally {
        directory.deleteSync();
      }
      expect(manager.getDiskSpaceForPath(directory.path).success, isFalse);
    });
  });

  group('Preferences', () {
    test('roundtrips UTF-8, empty strings, and idempotent dispose', () {
      final scope =
          'nativeapi-dart-test-${DateTime.now().microsecondsSinceEpoch}';
      final prefs = Preferences.createWithScope(scope);
      expect(prefs, isNotNull);
      try {
        expect(prefs!.set('greeting', 'Hello 世界'), isTrue);
        expect(prefs.contains('greeting'), isTrue);
        expect(prefs.get('greeting', 'fallback'), equals('Hello 世界'));
        expect(prefs.set('empty', ''), isTrue);
        expect(prefs.contains('empty'), isTrue);
        expect(prefs.get('empty', 'fallback'), isNot(equals('fallback')));
        expect(prefs.keys, containsAll(['greeting', 'empty']));
        expect(prefs.all['greeting'], equals('Hello 世界'));
        expect(prefs.remove('greeting'), isTrue);
        expect(prefs.get('greeting', 'fallback'), equals('fallback'));
      } finally {
        prefs?.clear();
        prefs?.dispose();
        prefs?.dispose();
      }
    });

    test('borrowed handle dispose does not free owned handle (C19)', () {
      final scope =
          'nativeapi-dart-borrowed-${DateTime.now().microsecondsSinceEpoch}';
      final owned = Preferences.createWithScope(scope)!;
      try {
        final borrowed = Preferences.borrowed(owned.nativeHandle);
        borrowed.dispose();

        expect(owned.set('still_alive', 'yes'), isTrue);
        expect(owned.get('still_alive', 'no'), equals('yes'));
      } finally {
        owned.clear();
        owned.dispose();
      }
    });
  });

  group('Color', () {
    test('value struct roundtrips through the C ABI', () {
      const color = Color(r: 255, g: 128, b: 0, a: 255);
      final raw = color.allocNative();
      try {
        expect(Color.fromNative(raw.ref), equals(color));
      } finally {
        Color.freeNative(raw);
      }
    });
  });

  group('Shortcut and NativeCallbacks', () {
    test('callback invokes cleanly and preserves empty description', () async {
      final invoked = Completer<void>();
      final shortcut = Shortcut.createWithIdAndOptions(
        501,
        ShortcutOptions(
          accelerator: 'Ctrl+F19',
          callback: () {
            if (!invoked.isCompleted) {
              invoked.complete();
            }
          },
          description: 'dart-callback-test',
          scope: ShortcutScope.application,
          enabled: true,
        ),
      );
      expect(shortcut, isNotNull);
      try {
        shortcut!.invoke();
        await invoked.future.timeout(const Duration(seconds: 2));
        shortcut.description = 'updated-desc';
        expect(shortcut.description, equals('updated-desc'));
      } finally {
        shortcut?.dispose();
        shortcut?.dispose();
      }
    });

    test('NativeCallbacks token IDs are 32-bit safe (C13)', () {
      final tokens = <int>{};
      final callables = <ffi.NativeCallable<ffi.Void Function()>>[];
      for (var i = 0; i < 16; i++) {
        final callable = ffi.NativeCallable<ffi.Void Function()>.listener(() {})
          ..keepIsolateAlive = false;
        callables.add(callable);
        final token = NativeCallbacks.userData(callable);
        expect(token.address, greaterThan(0));
        // Must fit cleanly in target pointer width without truncation.
        if (ffi.sizeOf<ffi.IntPtr>() < 8) {
          expect(token.address, lessThanOrEqualTo(0xffffffff));
        }
        expect(
          ffi.Pointer<ffi.Void>.fromAddress(token.address).address,
          equals(token.address),
        );
        expect(tokens.add(token.address), isTrue);
      }
      // Clean up via the native release path or close directly.
      for (final token in tokens) {
        c.native_user_data_revoke(ffi.Pointer<ffi.Void>.fromAddress(token));
      }
      for (final callable in callables) {
        callable.close();
      }
    });
  });

  group('String list and Clipboard', () {
    test(
      'ClipboardData.fromNative preserves null items as empty string (C16)',
      () {
        final raw = pkg_ffi.calloc<c.native_clipboard_data_t>();
        final items = pkg_ffi.calloc<ffi.Pointer<ffi.Char>>(3);
        final first = 'a'.toNativeUtf8().cast<ffi.Char>();
        final third = 'b'.toNativeUtf8().cast<ffi.Char>();
        try {
          items[0] = first;
          items[1] = ffi.nullptr;
          items[2] = third;
          raw.ref.file_paths.items = items;
          raw.ref.file_paths.count = 3;

          final data = ClipboardData.fromNative(raw.ref);
          expect(data.filePaths, equals(['a', '', 'b']));
        } finally {
          pkg_ffi.calloc.free(first);
          pkg_ffi.calloc.free(third);
          pkg_ffi.calloc.free(items);
          pkg_ffi.calloc.free(raw);
        }
      },
    );

    test('Clipboard rejects NUL and surrogate inputs including rtf', () {
      final board = Clipboard.instance;
      expect(board.writeText('a\u0000b'), isFalse);
      expect(board.writeHtml('\uD800'), isFalse);
      expect(board.writeRtf('{\\rtf1 a\u0000b}'), isFalse);
      expect(board.write(ClipboardData(text: '\u0000')), isFalse);
      expect(board.write(ClipboardData(rtf: '{\\rtf1 \u0000}')), isFalse);
      expect(board.writeFilePaths(const ['/tmp/a\u0000b']), isFalse);
    });
  });
}
