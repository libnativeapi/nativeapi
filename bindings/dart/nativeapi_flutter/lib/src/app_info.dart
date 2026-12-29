import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:nativeapi/nativeapi.dart' as native;
import 'package:path/path.dart' as path;

/// Application metadata for a Flutter runner.
///
/// On Windows and Linux the version and build number reflect the packaged
/// Flutter build. The name and identifier always come from the native platform.
/// Import `package:nativeapi/nativeapi.dart` with a prefix for the raw values.
class AppInfo implements native.AppInfo {
  const AppInfo._();

  /// Shared metadata for the running application.
  static const instance = AppInfo._();

  static const _native = native.AppInfo.instance;
  static final _version = _loadVersion();

  static AppVersion _loadVersion() {
    final raw = (
      version: _native.getVersion(),
      build: _native.getBuildNumber(),
    );
    if (!kIsWeb && Platform.isLinux) {
      return readBundleVersion(Platform.resolvedExecutable) ?? raw;
    }
    if (!kIsWeb && Platform.isWindows) {
      return splitRunnerVersion(raw.version, raw.build);
    }
    return raw;
  }

  @override
  String? getName() => _native.getName();

  @override
  String? getIdentifier() => _native.getIdentifier();

  /// The version including any prerelease suffix, e.g. 1.2.3-beta.1.
  @override
  String? getVersion() => _version.version;

  /// The build identifier, e.g. 42 for a build of 1.2.3+42.
  @override
  String? getBuildNumber() => _version.build;
}

typedef AppVersion = ({String? version, String? build});

// Runner.rc embeds the full pub version. A numeric Windows resource may
// truncate or lose a non-numeric build identifier, so prefer the suffix.
AppVersion splitRunnerVersion(String? version, String? build) {
  final separator = version?.indexOf('+') ?? -1;
  if (version != null && separator > 0 && separator < version.length - 1) {
    return (
      version: version.substring(0, separator).trim(),
      build: version.substring(separator + 1).trim(),
    );
  }
  return (version: version, build: build);
}

// Linux runners ship the effective build metadata alongside the executable.
// Keep the synchronous API and read this small file once per isolate.
AppVersion? readBundleVersion(String executable) {
  final file = File(
    path.join(
      path.dirname(executable),
      'data',
      'flutter_assets',
      'version.json',
    ),
  );
  try {
    final stat = file.statSync();
    if (stat.type != FileSystemEntityType.file || stat.size > 64 * 1024) {
      return null;
    }
    final json = jsonDecode(file.readAsStringSync());
    if (json is! Map<String, dynamic>) return null;
    final version = json['version'];
    final build = json['build_number'];
    if (version is! String ||
        version.trim().isEmpty ||
        (build != null && build is! String)) {
      return null;
    }
    if (build == null || build == '') return splitRunnerVersion(version, '');
    return (version: version, build: build as String);
  } on FileSystemException {
    return null;
  } on FormatException {
    return null;
  }
}
