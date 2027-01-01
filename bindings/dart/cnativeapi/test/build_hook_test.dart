import 'dart:ffi' as ffi;
import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:test/test.dart';

import '../hook/build.dart' as hook;

/// Runs the build hook for [targetOS], with optional `user_defines`, and
/// returns the native libraries it built.
Future<List<CodeAsset>> build(
  OS targetOS, {
  Object? skipPlatforms,
  Object? winui3,
  void Function(BuildInput, BuildOutput)? inspect,
}) async {
  final defines = <String, Object?>{
    if (skipPlatforms != null) 'skip_platforms': skipPlatforms,
    if (winui3 != null) 'winui3': winui3,
  };
  late List<CodeAsset> libraries;
  await testCodeBuildHook(
    mainMethod: hook.main,
    targetOS: targetOS,
    userDefines: defines.isEmpty
        ? null
        : PackageUserDefines(
            workspacePubspec: PackageUserDefinesSource(
              defines: defines,
              basePath: Uri.file('/'),
            ),
          ),
    check: (input, output) {
      libraries = output.assets.code.toList();
      inspect?.call(input, output);
    },
  );
  return libraries;
}

void main() {
  group('skip_platforms', () {
    for (final os in [OS.android, OS.iOS, OS.linux, OS.macOS, OS.windows]) {
      test('builds nothing for ${os.name} when it lists it', () async {
        expect(await build(os, skipPlatforms: [os.name]), isEmpty);
      });
    }

    test('skips each of the platforms it lists', () async {
      final skip = ['android', 'ios'];
      expect(await build(OS.android, skipPlatforms: skip), isEmpty);
      expect(await build(OS.iOS, skipPlatforms: skip), isEmpty);
    });

    // Fuchsia has no sources, so the hook fails once it gets to building: a
    // way to see that it wasn't skipped, without compiling core.
    for (final skip in <Object?>[
      null,
      <String>[],
      ['android', 'ios'],
    ]) {
      test('goes on to build a platform $skip does not list', () async {
        await expectLater(
          build(OS.fuchsia, skipPlatforms: skip),
          throwsUnsupportedError,
        );
      });
    }

    for (final invalid in <Object>[
      'android',
      true,
      ['beos'],
      ['android', 'fuchsia'],
      ['iOS'],
      [1],
    ]) {
      test('rejects $invalid, naming the setting', () async {
        await expectLater(
          build(OS.android, skipPlatforms: invalid),
          throwsA(
            isFormatException.having(
              (e) => e.message,
              'message',
              contains('hooks.user_defines.cnativeapi.skip_platforms'),
            ),
          ),
        );
      });
    }
  });

  group('winui3', () {
    for (final flag in <bool>[false, true]) {
      test('accepts boolean $flag on non-Windows platforms', () async {
        await expectLater(
          build(OS.fuchsia, winui3: flag),
          throwsUnsupportedError,
        );
      });
    }

    for (final invalid in <Object>[
      'true',
      'false',
      1,
      [true],
      <String, Object>{},
    ]) {
      test('rejects non-boolean $invalid, naming the setting', () async {
        await expectLater(
          build(OS.fuchsia, winui3: invalid),
          throwsA(
            isFormatException.having(
              (e) => e.message,
              'message',
              contains('hooks.user_defines.cnativeapi.winui3'),
            ),
          ),
        );
      });
    }

    test(
      'compiles WinUI 3 backend and bundles Windows App Runtime bootstrap DLL',
      () async {
        await build(
          OS.windows,
          winui3: true,
          inspect: (input, output) {
            final assets = output.assets.code;
            expect(
              assets.map((a) => a.id),
              containsAll([
                'package:cnativeapi/cnativeapi.dart',
                'package:cnativeapi/Microsoft.WindowsAppRuntime.Bootstrap.dll',
              ]),
            );

            final mainAsset = assets.firstWhere(
              (a) => a.id == 'package:cnativeapi/cnativeapi.dart',
            );
            final bootstrapAsset = assets.firstWhere(
              (a) => a.id == 'package:cnativeapi/Microsoft.WindowsAppRuntime.Bootstrap.dll',
            );
            expect(File.fromUri(mainAsset.file!).existsSync(), isTrue);
            expect(File.fromUri(bootstrapAsset.file!).existsSync(), isTrue);
            expect(
              File.fromUri(bootstrapAsset.file!).lengthSync(),
              greaterThan(0),
            );

            final dylib = ffi.DynamicLibrary.open(mainAsset.file!.toFilePath());
            try {
              final isExtendedDialogSupported = dylib
                  .lookupFunction<ffi.Bool Function(), bool Function()>(
                    'native_message_dialog_is_extended_supported',
                  );
              final isNotificationSupported = dylib
                  .lookupFunction<ffi.Bool Function(), bool Function()>(
                    'native_notification_manager_is_supported',
                  );
              final isMenuBackendSupported = dylib
                  .lookupFunction<
                    ffi.Bool Function(ffi.UnsignedInt),
                    bool Function(int)
                  >('native_menu_is_backend_supported');
              final isViewBackendSupported = dylib
                  .lookupFunction<
                    ffi.Bool Function(ffi.UnsignedInt),
                    bool Function(int)
                  >('native_view_is_backend_supported');

              expect(isExtendedDialogSupported(), isTrue);
              expect(isNotificationSupported(), isTrue);
              expect(isMenuBackendSupported(1), isTrue);
              expect(isViewBackendSupported(1), isTrue);
            } finally {
              dylib.close();
            }
          },
        );
      },
      testOn: 'windows',
      timeout: const Timeout(Duration(minutes: 15)),
    );
  });
}
