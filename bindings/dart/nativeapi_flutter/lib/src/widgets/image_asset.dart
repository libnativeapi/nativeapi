import 'dart:io';

import 'package:path/path.dart' as path;

import 'package:nativeapi/nativeapi.dart' show Image;

/// Loading an [Image] from a Flutter asset.
///
/// Hand-written rather than generated: the C++ API only knows about files and
/// base64, and where Flutter puts a bundled asset on disk is a Flutter fact
/// with no counterpart in the header.
extension ImageAsset on Image {
  /// Loads a bundled Flutter asset by its `pubspec.yaml` key [name].
  ///
  /// Resolves the asset path inside the platform app bundle (on macOS under
  /// `App.framework/Resources/flutter_assets`, and under `data/flutter_assets`
  /// next to the executable on Windows and Linux) and delegates to
  /// [Image.fromFile].
  ///
  /// Returns `null` if the asset file does not exist or cannot be decoded. The
  /// returned [Image] owns its native handle and is released automatically on
  /// garbage collection or immediately via [Image.dispose].
  ///
  /// ```dart
  /// final appIcon = ImageAsset.fromAsset('assets/icons/app_icon.png');
  /// if (appIcon != null) {
  ///   trayIcon.icon = appIcon;
  /// }
  /// ```
  ///
  /// The asset has to be declared in `pubspec.yaml`:
  /// ```yaml
  /// flutter:
  ///   assets:
  ///     - assets/icons/
  /// ```
  static Image? fromAsset(String name) {
    final executablePath = Platform.resolvedExecutable;

    // Where most platforms put the bundle.
    var assetPath = path.joinAll([
      path.dirname(executablePath),
      'data/flutter_assets',
      name,
    ]);

    // macOS keeps them inside the app bundle's framework resources instead.
    if (Platform.isMacOS) {
      assetPath = path.join(
        path.dirname(path.dirname(executablePath)),
        'Frameworks',
        'App.framework',
        'Resources',
        'flutter_assets',
        name,
      );
    }

    return Image.fromFile(assetPath);
  }
}
