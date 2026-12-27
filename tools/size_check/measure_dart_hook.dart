// Invokes bindings/dart/cnativeapi/hook/build.dart via testCodeBuildHook with
// configurable include/exclude module filters and backend variants, then copies
// the resulting shared library + collects intermediate object file metrics
// before the temporary hook directory is cleaned up.
//
// Run with cwd = <workspace>/bindings/dart/cnativeapi:
//   dart run ../../tools/size_check/measure_dart_hook.dart \
//     --out-dir <path> \
//     [--include-modules a,b] \
//     [--exclude-modules c,d] \
//     [--linux-backend gtk3|gtk4] \
//     [--winui3]

import 'dart:convert';
import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';

import '../../bindings/dart/cnativeapi/hook/build.dart' as cnativeapi_hook;

List<String> _parseCsv(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const [];
  return raw
      .split(RegExp(r'[,;]'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();
}

Future<void> main(List<String> args) async {
  String? outDirPath;
  String? includeRaw;
  String? excludeRaw;
  String? linuxBackend;
  bool winui3 = false;

  for (var i = 0; i < args.length; i++) {
    switch (args[i]) {
      case '--out-dir':
        outDirPath = args[++i];
      case '--include-modules':
        includeRaw = args[++i];
      case '--exclude-modules':
        excludeRaw = args[++i];
      case '--linux-backend':
        linuxBackend = args[++i];
      case '--winui3':
        winui3 = true;
      default:
        stderr.writeln('Unknown argument: ${args[i]}');
        exit(2);
    }
  }

  if (outDirPath == null || outDirPath.isEmpty) {
    stderr.writeln('Missing required --out-dir');
    exit(2);
  }

  final outDir = Directory(outDirPath)..createSync(recursive: true);
  final artifactsDir = Directory.fromUri(outDir.uri.resolve('artifacts/'))
    ..createSync(recursive: true);

  final includeList = _parseCsv(includeRaw);
  final excludeList = _parseCsv(excludeRaw);

  final defines = <String, Object?>{};
  if (includeList.isNotEmpty) {
    defines['include_modules'] = includeList;
  }
  if (excludeList.isNotEmpty) {
    defines['exclude_modules'] = excludeList;
  }
  if (linuxBackend != null && linuxBackend.isNotEmpty) {
    defines['linux_backend'] = linuxBackend;
  }
  if (winui3) {
    defines['winui3'] = true;
  }

  final targetOS = OS.current;
  final stopwatch = Stopwatch()..start();

  String? mainAssetName;
  String? mainCopiedPath;
  final extraAssets = <Map<String, Object?>>[];
  final objectFiles = <Map<String, Object?>>[];

  await testCodeBuildHook(
    mainMethod: cnativeapi_hook.main,
    targetOS: targetOS,
    userDefines: defines.isEmpty
        ? null
        : PackageUserDefines(
            workspacePubspec: PackageUserDefinesSource(
              defines: defines,
              basePath: Directory.current.uri,
            ),
          ),
    check: (input, output) {
      // 1. Copy produced code assets out before temp dir is deleted.
      for (final asset in output.assets.code) {
        final srcFile = asset.file != null ? File.fromUri(asset.file!) : null;
        if (srcFile == null || !srcFile.existsSync()) continue;
        final fileName = srcFile.uri.pathSegments.last;
        final dstFile = File.fromUri(artifactsDir.uri.resolve(fileName));
        srcFile.copySync(dstFile.path);

        if (asset.id == 'package:cnativeapi/cnativeapi.dart') {
          mainAssetName = fileName;
          mainCopiedPath = dstFile.path;
        } else {
          extraAssets.add({
            'id': asset.id,
            'file': fileName,
            'path': dstFile.path,
            'raw_bytes': dstFile.lengthSync(),
          });
        }
      }

      // 2. Collect compiled intermediate object files (.o / .obj) in hook output dirs.
      final seenObjPaths = <String>{};
      for (final dirUri in [input.outputDirectory, input.outputDirectoryShared]) {
        final dir = Directory.fromUri(dirUri);
        if (!dir.existsSync()) continue;
        final rootNorm = dir.path.replaceAll('\\', '/');
        for (final entity in dir.listSync(recursive: true)) {
          if (entity is! File) continue;
          final p = entity.path.replaceAll('\\', '/');
          if ((p.endsWith('.o') || p.endsWith('.obj')) && seenObjPaths.add(p)) {
            final rel = p.startsWith(rootNorm)
                ? p.substring(rootNorm.length).replaceFirst(RegExp(r'^/+'), '')
                : entity.uri.pathSegments.last;
            objectFiles.add({
              'rel_path': rel,
              'name': entity.uri.pathSegments.last,
              'bytes': entity.lengthSync(),
            });
          }
        }
      }
    },
  );

  stopwatch.stop();

  if (mainCopiedPath == null) {
    stderr.writeln('cnativeapi build hook did not produce package:cnativeapi/cnativeapi.dart');
    exit(1);
  }

  final result = {
    'target_os': targetOS.name,
    'main_asset_file': mainAssetName,
    'main_asset_path': mainCopiedPath,
    'extra_assets': extraAssets,
    'object_files': objectFiles,
    'duration_sec': double.parse(
      (stopwatch.elapsedMilliseconds / 1000.0).toStringAsFixed(1),
    ),
  };

  final resultFile = File.fromUri(outDir.uri.resolve('hook_result.json'));
  resultFile.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert(result),
  );
}
