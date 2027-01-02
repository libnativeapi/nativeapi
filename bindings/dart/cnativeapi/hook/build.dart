// Builds the nativeapi core, C ABI included, into the shared library that the
// `@Native` functions in lib/src/bindings_generated.dart resolve against,
// together with this package's own event loop shim (src/, bound in
// lib/src/event_loop.dart).
//
// The source lists mirror core/src/CMakeLists.txt; keep the two in step.

import 'dart:convert';
import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:logging/logging.dart';
import 'package:native_toolchain_c/native_toolchain_c.dart';

void main(List<String> args) async {
  await build(args, (input, output) async {
    if (!input.config.buildCodeAssets) {
      return;
    }
    final targetOS = input.config.code.targetOS;
    if (_skippedPlatforms(input).contains(targetOS.name)) {
      return;
    }
    final winui3 = _winui3Enabled(input) && targetOS == OS.windows;
    final core = _locateCore(input.packageRoot);
    final src = core.resolve('src/');

    final platformDir = switch (targetOS) {
      OS.android => 'android',
      OS.iOS => 'ios',
      OS.linux => 'linux',
      OS.macOS => 'macos',
      OS.windows => 'windows',
      _ => throw UnsupportedError('cnativeapi does not support $targetOS'),
    };
    final apple = targetOS == OS.iOS || targetOS == OS.macOS;
    final shim = input.packageRoot.resolve('src/');
    final shimSource = switch (targetOS) {
      OS.macOS => 'event_loop_macos.mm',
      OS.windows => 'event_loop_windows.cpp',
      OS.linux => 'event_loop_linux.cpp',
      _ => 'event_loop_other.cpp',
    };

    final manifestUri = src.resolve('modules.json');
    output.dependencies.add(manifestUri);
    final manifest = jsonDecode(
      File.fromUri(manifestUri).readAsStringSync(),
    ) as Map<String, dynamic>;
    final winui3Excluded = Set<String>.from(
      (manifest[winui3 ? 'winui3_replaced_sources' : 'winui3_sources'] as List)
          .cast<String>(),
    );

    final coreSources = [
      ..._list(src, '', '.cpp'),
      ..._list(src, 'foundation/', '.cpp'),
      ..._list(src, 'capi/', '.cpp'),
      ..._list(src, 'platform/$platformDir/', apple ? '.mm' : '.cpp').where((
        path,
      ) {
        final fileName = path.replaceAll('\\', '/').split('/').last;
        return !winui3Excluded.contains('platform/$platformDir/$fileName');
      }),
    ];

    final moduleFilter = _filterCoreModules(
      src,
      coreSources,
      manifest: manifest,
      platform: platformDir,
      includeModules: _moduleList(
        input,
        userDefineKey: 'include_modules',
        envKey: 'NATIVEAPI_INCLUDE_MODULES',
      ),
      excludeModules: _moduleList(
        input,
        userDefineKey: 'exclude_modules',
        envKey: 'NATIVEAPI_EXCLUDE_MODULES',
      ),
    );

    final sources = [
      ...moduleFilter.sources,
      shim.resolve(shimSource).toFilePath(),
    ];

    final flags = <String>[];
    final defines = <String, String?>{...moduleFilter.defines};
    final libraries = <String>[];
    final libraryDirectories = <String>[];
    var frameworks = <String>[];
    final platformLinks =
        ((manifest['platform_links'] as Map<String, dynamic>)[platformDir]
            as Map<String, dynamic>?) ??
        const <String, dynamic>{};
    List<String> linkList(String key) =>
        ((platformLinks[key] as List?)?.cast<String>() ?? const <String>[])
            .toList();

    _WinUI3Paths? winui3Paths;
    switch (targetOS) {
      case OS.macOS:
        flags.addAll(_objectiveCpp);
        flags.addAll(_sizeAndVisibilityFlags);
        flags.addAll(_appleLinkerStripFlags);
        for (final weak in linkList('weak_frameworks')) {
          flags.addAll(['-weak_framework', weak]);
        }
        frameworks = linkList('frameworks');
      case OS.iOS:
        flags.addAll(_objectiveCpp);
        flags.addAll(_sizeAndVisibilityFlags);
        flags.addAll(_appleLinkerStripFlags);
        for (final weak in linkList('weak_frameworks')) {
          flags.addAll(['-weak_framework', weak]);
        }
        frameworks = linkList('frameworks');
      case OS.linux:
        final backend = _linuxBackend(input);
        final linuxPackages = [
          backend == 'gtk4' ? 'gtk4' : 'gtk+-3.0',
          'gio-unix-2.0',
          'x11',
          'xi',
        ];
        flags.add(
          backend == 'gtk4'
              ? '-DNATIVEAPI_LINUX_GTK4'
              : '-DNATIVEAPI_LINUX_GTK3',
        );
        flags.addAll(_sizeAndVisibilityFlags);
        flags.addAll(_elfLinkerStripFlags);
        flags.addAll(await _pkgConfig(['--cflags', ...linuxPackages]));
        // Libraries go after the sources, where --as-needed keeps them.
        for (final flag in await _pkgConfig(['--libs', ...linuxPackages])) {
          if (flag.startsWith('-l')) {
            libraries.add(flag.substring(2));
          } else if (flag.startsWith('-L')) {
            libraryDirectories.add(flag.substring(2));
          } else {
            flags.add(flag);
          }
        }
        flags.add('-pthread');
      case OS.android:
        flags.addAll(_sizeAndVisibilityFlags);
        flags.addAll(_elfLinkerStripFlags);
        libraries.addAll(linkList('libs'));
      case OS.windows:
        flags.addAll(['/EHsc', '/utf-8']);
        libraries.addAll(linkList('libs'));
        if (winui3) {
          winui3Paths = await _prepareWinUI3(input, output, core);
          // Pass generated C++/WinRT and Windows App SDK include directories
          // via /I flags rather than CBuilder.includes so CBuilder does not
          // enumerate 1,500+ generated headers into HookOutput.dependencies.
          // RestoreWinUI3.ps1 (with pinned SHA-256 hashes) is tracked instead.
          flags.addAll([
            '/MP',
            '/bigobj',
            '/I${winui3Paths.projectionDir}',
            '/I${winui3Paths.includeDir}',
          ]);
          defines.addAll({'NATIVEAPI_ENABLE_WINUI3': null, 'NOMINMAX': null});
        }
    }

    if (targetOS == OS.linux || targetOS == OS.android) {
      // libstdc++ marks some template instantiations default-visible even
      // with -fvisibility=hidden. Keep the ELF export table to the C contract.
      final exportMap = input.packageRoot.resolve('hook/cnativeapi.exports');
      flags.add('-Wl,--version-script=${exportMap.toFilePath()}');
      output.dependencies.add(exportMap);
    }

    final builder = CBuilder.library(
      name: 'cnativeapi',
      assetName: 'cnativeapi.dart',
      sources: sources,
      includes: [src.toFilePath(), shim.toFilePath()],
      frameworks: frameworks,
      libraries: libraries,
      libraryDirectories: libraryDirectories,
      flags: flags,
      defines: defines,
      language: Language.cpp,
      // Under C++17, C++/WinRT's winrt/base.h includes <experimental/coroutine>,
      // which MSVC 14.52+ (VS 18) rejects with STL1011; C++20 selects standard
      // <coroutine>.
      std: winui3 ? 'c++20' : 'c++17',
      // MSVC's /Os is only a size preference, unlike Clang/GCC's -Os. Keep
      // the existing /O2 optimization on Windows.
      optimizationLevel: targetOS == OS.windows
          ? OptimizationLevel.o3
          : OptimizationLevel.oS,
      // Native assets package this one library; no Gradle CMake target supplies
      // libc++_shared.so. Keep the NDK runtime inside our Android library.
      cppLinkStdLib: targetOS == OS.android ? 'c++_static' : null,
    );
    await builder.run(
      input: input,
      output: output,
      logger: Logger('')
        ..level = Level.ALL
        ..onRecord.listen((record) => print(record.message)),
    );

    if (winui3Paths != null &&
        input.config.code.linkModePreference != LinkModePreference.static) {
      final stagedBootstrap = input.outputDirectory.resolve(
        'Microsoft.WindowsAppRuntime.Bootstrap.dll',
      );
      winui3Paths.bootstrapDll.copySync(File.fromUri(stagedBootstrap).path);
      output.assets.code.add(
        CodeAsset(
          package: input.packageName,
          name: 'Microsoft.WindowsAppRuntime.Bootstrap.dll',
          linkMode: DynamicLoadingBundled(),
          file: stagedBootstrap,
        ),
      );
    }
  });
}

/// Compiles every source as Objective-C++ under ARC. The flags come after the
/// `-x c++` that [Language.cpp] adds, so they win.
const _objectiveCpp = [
  '-x',
  'objective-c++',
  '-fobjc-arc',
  '-DOBJC_OLD_DISPATCH_PROTOTYPES=0',
];

/// Hide internal C++ symbols so only FFI_PLUGIN_EXPORT / CNATIVEAPI_EXPORT /
/// host-bridge entry points are exported, and place functions/data in separate
/// sections so the linker can dead-strip unused code.
const _sizeAndVisibilityFlags = [
  '-fvisibility=hidden',
  '-fvisibility-inlines-hidden',
  '-ffunction-sections',
  '-fdata-sections',
];

const _elfLinkerStripFlags = [
  '-Wl,--gc-sections',
  '-Wl,--exclude-libs,ALL',
  '-Wl,--strip-all',
];

const _appleLinkerStripFlags = ['-Wl,-dead_strip', '-Wl,-x'];

/// The Linux GTK backend to link against: `gtk3` (default, matching Flutter's
/// Linux embedder) or `gtk4`. Configured via
/// `hooks.user_defines.cnativeapi.linux_backend` or `NATIVEAPI_LINUX_BACKEND`.
List<String> _moduleList(
  BuildInput input, {
  required String userDefineKey,
  required String envKey,
}) {
  final defined = input.userDefines[userDefineKey];
  final rawItems = <String>[];
  if (defined is List) {
    for (final entry in defined) {
      rawItems.add(entry.toString());
    }
  } else if (defined != null) {
    rawItems.addAll(defined.toString().split(RegExp(r'[,;]')));
  } else {
    final envVal = Platform.environment[envKey];
    if (envVal != null && envVal.isNotEmpty) {
      rawItems.addAll(envVal.split(RegExp(r'[,;]')));
    }
  }
  final seen = <String>{};
  final result = <String>[];
  for (final item in rawItems) {
    final trimmed = item.trim();
    if (trimmed.isNotEmpty && seen.add(trimmed)) {
      result.add(trimmed);
    }
  }
  return result;
}

String _sourceStem(String rel) {
  final fileName = rel.split('/').last;
  final dot = fileName.lastIndexOf('.');
  final base = dot >= 0 ? fileName.substring(0, dot) : fileName;
  if (rel.startsWith('capi/') && base.endsWith('_c')) {
    return base.substring(0, base.length - 2);
  }
  if (rel.startsWith('platform/')) {
    final parts = rel.split('/');
    if (parts.length >= 3) {
      final suffix = '_${parts[1]}';
      if (base.endsWith(suffix)) {
        final stem = base.substring(0, base.length - suffix.length);
        return stem.endsWith('_winui3')
            ? stem.substring(0, stem.length - '_winui3'.length)
            : stem;
      }
    }
  }
  return base;
}

String _upperMacroToken(String name) =>
    name.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9_]'), '_');

({List<String> sources, Map<String, String?> defines}) _filterCoreModules(
  Uri srcRootUri,
  List<String> coreSources, {
  required Map<String, dynamic> manifest,
  required String platform,
  required List<String> includeModules,
  required List<String> excludeModules,
}) {
  if (includeModules.isEmpty && excludeModules.isEmpty) {
    return (sources: coreSources, defines: const {});
  }

  final srcRootPath = Directory.fromUri(srcRootUri).resolveSymbolicLinksSync();
  final srcRootNorm = srcRootPath.replaceAll('\\', '/');
  final srcRootPrefix = srcRootNorm.endsWith('/')
      ? srcRootNorm
      : '$srcRootNorm/';

  String? toRel(String absPath) {
    final norm = File(absPath).resolveSymbolicLinksSync().replaceAll('\\', '/');
    if (!norm.startsWith(srcRootPrefix)) return null;
    return norm.substring(srcRootPrefix.length);
  }

  final baseSources = Set<String>.from(
    (manifest['base_sources'] as List).cast<String>(),
  );
  final allowedStems = <String>{};
  if (includeModules.isNotEmpty) {
    final baseModules =
        (manifest['base_modules'] as Map<String, dynamic>)[platform] as List?;
    if (baseModules != null) {
      allowedStems.addAll(baseModules.cast<String>());
    }
    final closures =
        ((manifest['module_closures'] as Map<String, dynamic>)[platform]
            as Map<String, dynamic>?) ??
        const <String, dynamic>{};
    for (final mod in includeModules) {
      allowedStems.add(mod);
      final deps = closures[mod] as List?;
      if (deps != null) allowedStems.addAll(deps.cast<String>());
    }
  }

  final defines = <String, String?>{};
  final excludeSet = excludeModules.toSet();
  for (final mod in excludeModules) {
    defines['NATIVEAPI_EXCLUDE_${_upperMacroToken(mod)}'] = '1';
  }

  final foundationStems = <String>{};
  for (final abs in coreSources) {
    final rel = toRel(abs);
    if (rel != null && rel.startsWith('foundation/')) {
      foundationStems.add(_sourceStem(rel));
    }
  }

  final filteredSources = <String>[];
  final includedStems = <String>{};
  final allStems = <String>{};
  for (final abs in coreSources) {
    final rel = toRel(abs);
    if (rel == null) continue;
    final stem = _sourceStem(rel);
    allStems.add(stem);
    if (excludeSet.contains(stem)) continue;
    if (includeModules.isEmpty ||
        rel.startsWith('foundation/') ||
        baseSources.contains(rel) ||
        (rel.startsWith('capi/') && foundationStems.contains(stem)) ||
        allowedStems.contains(stem)) {
      filteredSources.add(abs);
      includedStems.add(stem);
    }
  }
  if (includeModules.isNotEmpty) {
    for (final stem in allStems) {
      if (!includedStems.contains(stem)) {
        defines['NATIVEAPI_EXCLUDE_${_upperMacroToken(stem)}'] = '1';
      }
    }
  }
  return (sources: filteredSources, defines: defines);
}

String _linuxBackend(BuildInput input) {
  final defined = input.userDefines['linux_backend'];
  final raw =
      (defined ?? Platform.environment['NATIVEAPI_LINUX_BACKEND'] ?? 'gtk3')
          .toString()
          .toLowerCase();
  if (raw == 'gtk3' || raw == 'gtk4') {
    return raw;
  }
  throw FormatException(
    'hooks.user_defines.cnativeapi.linux_backend must be "gtk3" or "gtk4"; got $raw',
  );
}

/// Whether to build the optional Windows WinUI 3 backend (`false` by default),
/// from `hooks.user_defines.cnativeapi.winui3` in the app's pubspec.
bool _winui3Enabled(BuildInput input) {
  final value = input.userDefines['winui3'];
  if (value == null) {
    return false;
  }
  if (value is bool) {
    return value;
  }
  throw FormatException(
    'hooks.user_defines.cnativeapi.winui3 must be a boolean; got $value',
  );
}

final class _WinUI3Paths {
  const _WinUI3Paths({
    required this.includeDir,
    required this.projectionDir,
    required this.bootstrapDll,
  });

  final String includeDir;
  final String projectionDir;
  final File bootstrapDll;
}

/// Restores the pinned Windows App SDK 1.6, C++/WinRT and WebView2 NuGet
/// packages into [BuildInput.outputDirectoryShared] and generates the C++/WinRT
/// projection headers (matching `core/cmake/WinUI3.cmake`).
Future<_WinUI3Paths> _prepareWinUI3(
  BuildInput input,
  BuildOutputBuilder output,
  Uri core,
) async {
  final arch = switch (input.config.code.targetArchitecture) {
    Architecture.x64 => 'x64',
    Architecture.arm64 => 'arm64',
    Architecture.ia32 => 'x86',
    final other => throw UnsupportedError(
      'WinUI 3 backend does not support target architecture $other',
    ),
  };

  final restoreScript = core.resolve('cmake/RestoreWinUI3.ps1');
  final restoreScriptFile = File.fromUri(restoreScript);
  if (!restoreScriptFile.existsSync()) {
    throw StateError(
      'WinUI 3 restore script not found at ${restoreScriptFile.path}',
    );
  }
  output.dependencies.add(restoreScript);
  final scriptSignature = restoreScriptFile.readAsStringSync();

  // Keep directory names short inside outputDirectoryShared so deep C++/WinRT
  // header names stay well below Windows MAX_PATH.
  final packagesDir = input.outputDirectoryShared.resolve('w3pkg/');
  final projectionDir = input.outputDirectoryShared.resolve('w3proj/');
  final stampFile = File.fromUri(
    input.outputDirectoryShared.resolve('w3.stamp'),
  );
  final includeDir = packagesDir.resolve('winappsdk/include/');
  final versionHeader = File.fromUri(
    includeDir.resolve('WindowsAppSDK-VersionInfo.h'),
  );
  final cppwinrtExe = File.fromUri(
    packagesDir.resolve('cppwinrt/bin/cppwinrt.exe'),
  );
  final webview2Winmd = File.fromUri(
    packagesDir.resolve('webview2/lib/Microsoft.Web.WebView2.Core.winmd'),
  );
  final projectionBaseHeader = File.fromUri(
    projectionDir.resolve('winrt/base.h'),
  );
  final bootstrapDll = File.fromUri(
    packagesDir.resolve(
      'winappsdk/runtimes/win-$arch/native/Microsoft.WindowsAppRuntime.Bootstrap.dll',
    ),
  );

  final upToDate =
      stampFile.existsSync() &&
      stampFile.readAsStringSync() == scriptSignature &&
      versionHeader.existsSync() &&
      cppwinrtExe.existsSync() &&
      webview2Winmd.existsSync() &&
      projectionBaseHeader.existsSync() &&
      bootstrapDll.existsSync();

  if (!upToDate) {
    final shell = await _findPowerShell();
    final restore = await Process.run(
      shell,
      [
        '-NoProfile',
        '-NonInteractive',
        '-ExecutionPolicy',
        'Bypass',
        '-Command',
        r"$env:PSModulePath = Join-Path $PSHOME 'Modules'; "
            r'Import-Module Microsoft.PowerShell.Utility, Microsoft.PowerShell.Archive; '
            r"$ProgressPreference = 'SilentlyContinue'; "
            r'& $env:NATIVEAPI_RESTORE_SCRIPT '
            r'-Destination $env:NATIVEAPI_RESTORE_DEST',
      ],
      environment: {
        // Clear any inherited PSModulePath from a different PowerShell edition
        // (e.g. pwsh 7 -> powershell 5.1 on CI) so built-in modules load cleanly.
        'PSModulePath': '',
        'NATIVEAPI_RESTORE_SCRIPT': restoreScriptFile.path,
        'NATIVEAPI_RESTORE_DEST': _stripTrailingSlash(packagesDir.toFilePath()),
      },
    );
    if (restore.exitCode != 0) {
      throw StateError(
        'RestoreWinUI3.ps1 failed (exit ${restore.exitCode}):\n'
        '${restore.stdout}\n${restore.stderr}',
      );
    }

    if (!versionHeader.existsSync() ||
        !RegExp(r'WINDOWSAPPSDK_RELEASE_MAJORMINOR[ \t]+0x00010006')
            .hasMatch(versionHeader.readAsStringSync())) {
      throw StateError(
        'The WinUI 3 backend currently supports Windows App SDK 1.6 packages',
      );
    }

    Directory.fromUri(projectionDir).createSync(recursive: true);
    final projection = await Process.run(cppwinrtExe.path, [
      '-input',
      'sdk',
      '-input',
      _stripTrailingSlash(
        packagesDir.resolve('winappsdk/lib/uap10.0/').toFilePath(),
      ),
      '-input',
      _stripTrailingSlash(
        packagesDir.resolve('winappsdk/lib/uap10.0.17763/').toFilePath(),
      ),
      '-input',
      webview2Winmd.path,
      '-output',
      _stripTrailingSlash(projectionDir.toFilePath()),
    ]);
    if (projection.exitCode != 0) {
      throw StateError(
        'cppwinrt.exe failed (exit ${projection.exitCode}):\n'
        '${projection.stdout}\n${projection.stderr}',
      );
    }
    stampFile.writeAsStringSync(scriptSignature);
  }

  if (!bootstrapDll.existsSync()) {
    throw StateError(
      'Microsoft.WindowsAppRuntime.Bootstrap.dll not found at '
      '${bootstrapDll.path}',
    );
  }

  return _WinUI3Paths(
    includeDir: _stripTrailingSlash(includeDir.toFilePath()),
    projectionDir: _stripTrailingSlash(projectionDir.toFilePath()),
    bootstrapDll: bootstrapDll,
  );
}

String _stripTrailingSlash(String path) =>
    path.replaceFirst(RegExp(r'[\\/]+$'), '');

Future<String> _findPowerShell() async {
  try {
    final probe = await Process.run(
      'pwsh.exe',
      ['-NoProfile', '-NonInteractive', '-Command', 'exit 0'],
      environment: const {'PSModulePath': ''},
    );
    if (probe.exitCode == 0) {
      return 'pwsh.exe';
    }
  } on ProcessException {
    // Fall back to Windows PowerShell 5.1 built into Windows.
  }
  return 'powershell.exe';
}

/// The platforms the app builds without the native library, from
/// `hooks.user_defines.cnativeapi.skip_platforms` in its pubspec.
Set<String> _skippedPlatforms(BuildInput input) {
  final value = input.userDefines['skip_platforms'];
  if (value == null) {
    return const {};
  }
  final known = [
    for (final os in [OS.android, OS.iOS, OS.linux, OS.macOS, OS.windows])
      os.name,
  ];
  if (value is! List || !value.every(known.contains)) {
    throw FormatException(
      'hooks.user_defines.cnativeapi.skip_platforms must be a list of '
      '${known.join(', ')}; got $value',
    );
  }
  return value.cast<String>().toSet();
}

/// The core sources: a published package carries a copy in cxx_impl/ (vendored
/// by the release workflow); inside the workspace repository the package
/// builds the checkout's core/ directly.
Uri _locateCore(Uri packageRoot) {
  for (final candidate in [
    packageRoot.resolve('cxx_impl/'),
    packageRoot.resolve('../../../core/'),
  ]) {
    if (File.fromUri(candidate.resolve('src/CMakeLists.txt')).existsSync()) {
      return candidate;
    }
  }
  throw StateError(
    'nativeapi core sources not found next to ${packageRoot.toFilePath()}; '
    'run `git submodule update --init core` in the repository',
  );
}

/// The files directly in [dir] (relative to [src]) ending in [extension],
/// sorted so the build is reproducible.
List<String> _list(Uri src, String dir, String extension) {
  final directory = Directory.fromUri(src.resolve(dir));
  return [
    for (final entity in directory.listSync())
      if (entity is File && entity.path.endsWith(extension)) entity.path,
  ]..sort();
}

Future<List<String>> _pkgConfig(List<String> args) async {
  final result = await Process.run('pkg-config', args);
  if (result.exitCode != 0) {
    throw StateError(
      'pkg-config ${args.join(' ')} failed; install the GTK, X11 and Xi '
      'development packages.\n${result.stderr}',
    );
  }
  return (result.stdout as String)
      .split(RegExp(r'\s+'))
      .where((flag) => flag.isNotEmpty)
      .toList();
}
