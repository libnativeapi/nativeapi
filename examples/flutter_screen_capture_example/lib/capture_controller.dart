import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:nativeapi/nativeapi.dart' as na;

import 'region_selector.dart';

class CaptureArtifact {
  const CaptureArtifact(this.path, {this.duration, this.width, this.height});
  final String path;
  final double? duration;
  final int? width;
  final int? height;
  bool get isVideo => duration != null;
  String get name => path.split(Platform.pathSeparator).last;
}

/// Owns native handles explicitly. UI changes never alter an in-flight request.
class CaptureController extends ChangeNotifier {
  final artifacts = <CaptureArtifact>[];
  final log = <String>[];
  List<na.Display> displays = [];
  na.Window? _window;
  na.CaptureSource? _source;
  na.Image? _image;
  na.ScreenRecorder? _recorder;
  int? _recordingListener, _closeListener, _quitListener;
  Timer? _timer;
  final _elapsed = Stopwatch();
  bool _disposed = false;
  bool ready = false;
  bool busy = false;
  bool captureSupported = false;
  bool recordingSupported = false;
  bool pickerSupported = false;
  String sourceLabel = 'No source selected';
  String outputDirectory = '';
  String status = 'Choose a display, this window, or the system picker.';
  String? error;
  Uint8List? preview;
  int imageWidth = 0, imageHeight = 0;
  na.ScreenRecordingState recordingState = na.ScreenRecordingState.idle;
  RegionSelectionSession? regionSession;
  (int x, int y, int width, int height)? lastRegionCrop;
  ({
    na.Rectangle bounds,
    na.TitleBarStyle titleBarStyle,
    bool hasShadow,
    bool isAlwaysOnTop,
    double viewWidth,
    double viewHeight,
  })?
  _savedWindowState;

  bool get hasSource => _source != null;
  bool get hasImage => _image != null;
  bool get selectingRegion => regionSession != null;
  bool get active => switch (recordingState) {
    na.ScreenRecordingState.starting ||
    na.ScreenRecordingState.recording ||
    na.ScreenRecordingState.stopping => true,
    _ => false,
  };
  bool get locked => busy || active || selectingRegion || !ready;
  double get elapsed => _elapsed.elapsedMilliseconds / 1000;

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  void _message(String message, {bool failure = false}) {
    status = message;
    error = failure ? message : null;
    log.insert(0, message);
    if (log.length > 30) log.removeLast();
    debugPrint('[capture] $message');
    _changed();
  }

  Future<void> initialize() async {
    try {
      final directory = await Directory.systemTemp.createTemp(
        'nativeapi-capture-',
      );
      if (_disposed) return;
      outputDirectory = directory.path;
      _window = na.WindowManager.instance.getCurrent();
      _window?.contentSize = const na.Size(width: 1120, height: 800);
      captureSupported = na.ScreenCapturer.isSupported();
      recordingSupported = na.ScreenRecorder.isSupported();
      pickerSupported = na.ScreenCapturer.isSourceSelectionSupported();
      displays = na.DisplayManager.instance.getAll();
      _closeListener = _window?.addListener((event) {
        if (event is na.WindowCloseRequestedEvent && (busy || active)) {
          event.request.cancel();
          _message(
            'Finish the current action, or stop / discard the recording before closing.',
          );
        }
      });
      _quitListener = na.Application.instance.addListener((event) {
        if (event is na.ApplicationQuitRequestedEvent && (busy || active)) {
          event.request.cancel();
          _message('Stop and save, or discard the recording before quitting.');
        }
      });
      ready = true;
      _changed();
    } catch (e) {
      _message('Initialization failed: $e', failure: true);
    }
  }

  void _replaceSource(na.CaptureSource? next) {
    if (next == null) {
      _message(
        'This source is unavailable. Select it again or try the system picker.',
        failure: true,
      );
      return;
    }
    _source?.dispose();
    _source = next;
    final name = next.name;
    sourceLabel = name == null || name.isEmpty
        ? 'Selected ${next.type.name} source'
        : name;
    _message('Source selected: $sourceLabel');
  }

  void selectDisplay(na.Display display) {
    if (locked) return;
    _replaceSource(na.CaptureSource.fromDisplay(display));
  }

  void selectThisWindow() {
    if (locked) return;
    _replaceSource(na.CaptureSource.fromWindow(_window));
  }

  void releaseSource() {
    if (locked) return;
    _source?.dispose();
    _source = null;
    sourceLabel = 'No source selected';
    _message('Source released. Any retained sharing session can now close.');
  }

  Future<void> selectSource() async {
    if (locked || !pickerSupported) return;
    busy = true;
    _message('Choose one screen or window in the system picker.');
    try {
      final result = Completer<(bool, na.CaptureSource?)>();
      na.ScreenCapturer.selectSource(
        na.CaptureSourceSelectionOptions(
          allowDisplays: true,
          allowWindows: true,
          parentWindow: _window,
        ),
        (success, source) => result.complete((success, source)),
      );
      final (success, source) = await result.future;
      if (_disposed) {
        source?.dispose();
        return;
      }
      if (!success) {
        source?.dispose();
        _message(
          'Source selection failed. Check system permission and try again.',
          failure: true,
        );
      } else if (source == null) {
        _message('Selection cancelled. The previous source is unchanged.');
      } else {
        _replaceSource(source);
      }
    } catch (e) {
      _message('Source selection failed: $e', failure: true);
    } finally {
      busy = false;
      _changed();
    }
  }

  Future<void> capture(na.ScreenCaptureOptions options) async {
    if (locked || _source == null) return;
    busy = true;
    _message('Capturing a new frame…');
    try {
      final result = Completer<(bool, na.Image?)>();
      na.ScreenCapturer.capture(
        _source,
        options,
        (success, image) => result.complete((success, image)),
      );
      final (success, image) = await result.future;
      if (_disposed) {
        image?.dispose();
        return;
      }
      if (!success || image == null) {
        image?.dispose();
        throw StateError(
          'No frame received. Check screen-recording permission, source availability and crop bounds.',
        );
      }
      try {
        final encoded = image.toBase64();
        if (encoded == null) {
          throw StateError('Cannot convert the captured image for preview.');
        }
        // Image.ToBase64 returns a data URI, including its MIME type.
        final bytes = encoded.startsWith('data:')
            ? UriData.parse(encoded).contentAsBytes()
            : base64Decode(encoded);
        imageWidth = image.size.width.toInt();
        imageHeight = image.size.height.toInt();
        _image?.dispose();
        _image = image;
        preview = bytes;
      } catch (_) {
        image.dispose();
        rethrow;
      }
      _message('Screenshot ready · $imageWidth × $imageHeight px');
    } catch (e) {
      _message('Screenshot failed: $e', failure: true);
    } finally {
      busy = false;
      _changed();
    }
  }

  Future<String> _newPath(String extension) async {
    if (outputDirectory.isEmpty || !await Directory(outputDirectory).exists()) {
      throw StateError('Choose an existing output folder.');
    }
    final path =
        '$outputDirectory${Platform.pathSeparator}capture-${DateTime.now().microsecondsSinceEpoch}.$extension';
    if (await FileSystemEntity.type(path) != FileSystemEntityType.notFound) {
      throw StateError(
        'The output already exists. Try again with a new filename.',
      );
    }
    return path;
  }

  Future<void> saveScreenshot() async {
    if (locked || _image == null) return;
    busy = true;
    _changed();
    try {
      final path = await _newPath('png');
      if (_disposed) return;
      if (!_image!.saveToFile(path)) {
        throw StateError('PNG write failed. Check folder permissions.');
      }
      artifacts.insert(
        0,
        CaptureArtifact(path, width: imageWidth, height: imageHeight),
      );
      _message('PNG saved: $path');
    } catch (e) {
      _message('Save failed: $e', failure: true);
    } finally {
      busy = false;
      _changed();
    }
  }

  void copyScreenshot() {
    if (locked || _image == null) return;
    if (na.Clipboard.instance.writeImage(_image)) {
      _message('Copied $imageWidth × $imageHeight px image to clipboard.');
    } else {
      _message('Failed to copy image to clipboard.', failure: true);
    }
  }

  /// Debug helper: centers the window on display [index].
  void debugMoveWindowToDisplay(int index) {
    if (index < 0 || index >= displays.length || _window == null) return;
    final d = _displayBounds(displays[index]);
    final b = _window!.bounds;
    _window!.bounds = na.Rectangle(
      x: d.x + (d.width - b.width) / 2,
      y: d.y + (d.height - b.height) / 2,
      width: b.width,
      height: b.height,
    );
  }

  na.Rectangle _displayBounds(na.Display display) {
    final pos = display.position;
    final sz = display.size;
    return na.Rectangle(x: pos.x, y: pos.y, width: sz.width, height: sz.height);
  }

  na.Display? _pickDisplayForWindow() {
    if (displays.isEmpty) {
      displays = na.DisplayManager.instance.getAll();
    }
    if (displays.isEmpty) return null;
    final win = _window;
    if (win != null) {
      final b = win.bounds;
      final cx = b.x + b.width / 2;
      final cy = b.y + b.height / 2;
      for (final d in displays) {
        final db = _displayBounds(d);
        if (cx >= db.x &&
            cx <= db.x + db.width &&
            cy >= db.y &&
            cy <= db.y + db.height) {
          return d;
        }
      }
    }
    return displays.firstWhere(
      (d) => d.isPrimary,
      orElse: () => displays.first,
    );
  }

  static const _overlayChannel = MethodChannel(
    'screen_capture_example/overlay',
  );

  ui.Size _currentViewSize() {
    final dispatcher = WidgetsBinding.instance.platformDispatcher;
    final view = dispatcher.implicitView ?? dispatcher.views.first;
    return view.physicalSize / view.devicePixelRatio;
  }

  /// Waits until the Flutter view's logical size matches [width] × [height].
  /// Window metrics reach Dart asynchronously after a native resize.
  Future<void> _waitForViewSize(double width, double height) async {
    final dispatcher = WidgetsBinding.instance.platformDispatcher;
    final view = dispatcher.implicitView ?? dispatcher.views.first;
    final stopwatch = Stopwatch()..start();
    while (stopwatch.elapsedMilliseconds < 800) {
      final size = view.physicalSize / view.devicePixelRatio;
      if ((size.width - width).abs() <= 1 &&
          (size.height - height).abs() <= 1) {
        return;
      }
      await Future<void>.delayed(const Duration(milliseconds: 8));
    }
    debugPrint(
      '[capture] view size did not reach $width×$height in time: '
      '${view.physicalSize / view.devicePixelRatio}',
    );
  }

  Future<void> _restoreWindowFromOverlay({bool disposeSession = true}) async {
    final saved = _savedWindowState;
    _savedWindowState = null;
    final oldSession = regionSession;
    regionSession = null;
    if (disposeSession) {
      oldSession?.dispose();
    }
    if (Platform.isMacOS) {
      try {
        await _overlayChannel.invokeMethod<void>('exitOverlay');
        _changed();
        if (saved != null) {
          await _waitForViewSize(saved.viewWidth, saved.viewHeight);
        }
        await WidgetsBinding.instance.endOfFrame;
        await WidgetsBinding.instance.endOfFrame;
        await Future<void>.delayed(const Duration(milliseconds: 16));
        await _overlayChannel.invokeMethod<void>('revealWindow');
      } catch (_) {
        _window?.show();
        _window?.focus();
      }
      return;
    }
    if (saved != null && _window != null) {
      _window!.isAlwaysOnTop = saved.isAlwaysOnTop;
      _window!.hasShadow = saved.hasShadow;
      _window!.titleBarStyle = saved.titleBarStyle;
      _window!.bounds = saved.bounds;
      _window!.show();
      _window!.focus();
    }
  }

  /// Hides the window, captures the full display as a frozen backdrop, and
  /// opens a borderless full-display region selection overlay without flashing.
  Future<void> startRegionScreenshot({bool includeCursor = false}) async {
    if (locked || !captureSupported) return;
    final display = _pickDisplayForWindow();
    if (display == null) {
      _message('No display available for region screenshot.', failure: true);
      return;
    }
    busy = true;
    _message('Preparing region screenshot…');

    final win = _window;
    if (win != null) {
      _savedWindowState = (
        bounds: win.bounds,
        titleBarStyle: win.titleBarStyle,
        hasShadow: win.hasShadow,
        isAlwaysOnTop: win.isAlwaysOnTop,
        viewWidth: _currentViewSize().width,
        viewHeight: _currentViewSize().height,
      );
      if (Platform.isMacOS) {
        // Window::Hide() uses orderOut, which plays AppKit's fade-and-shrink.
        await _overlayChannel.invokeMethod<void>('hideForCapture');
      } else {
        win.hide();
      }
    }

    na.CaptureSource? tempSource;
    try {
      // Brief pause so the compositor removes our window before capturing.
      await Future<void>.delayed(const Duration(milliseconds: 80));
      if (_disposed) return;

      tempSource = na.CaptureSource.fromDisplay(display);
      if (tempSource == null) {
        throw StateError('Cannot create capture source for display.');
      }
      final result = Completer<(bool, na.Image?)>();
      na.ScreenCapturer.capture(
        tempSource,
        na.ScreenCaptureOptions(
          includeCursor: includeCursor,
          cropEnabled: false,
          crop: const na.Rectangle(x: 0, y: 0, width: 0, height: 0),
        ),
        (success, image) => result.complete((success, image)),
      );
      final (success, fullImage) = await result.future;
      if (_disposed) {
        fullImage?.dispose();
        return;
      }
      if (!success || fullImage == null) {
        fullImage?.dispose();
        throw StateError(
          'Failed to capture display. Check screen-recording permission.',
        );
      }

      late final Uint8List fullBytes;
      late final int physW;
      late final int physH;
      try {
        final encoded = fullImage.toBase64();
        if (encoded == null) {
          throw StateError('Cannot decode full display image.');
        }
        fullBytes = encoded.startsWith('data:')
            ? UriData.parse(encoded).contentAsBytes()
            : base64Decode(encoded);
        physW = fullImage.size.width.toInt();
        physH = fullImage.size.height.toInt();
      } finally {
        fullImage.dispose();
      }

      // Pre-decode the PNG into a GPU-ready ui.Image before revealing the
      // overlay so the very first visible frame already has pixels (no flash).
      final codec = await ui.instantiateImageCodec(fullBytes);
      final frame = await codec.getNextFrame();
      codec.dispose();
      if (_disposed) {
        frame.image.dispose();
        return;
      }

      regionSession = RegionSelectionSession(
        fullUiImage: frame.image,
        physicalWidth: physW,
        physicalHeight: physH,
      );
      busy = false;
      final bounds = _displayBounds(display);

      if (Platform.isMacOS) {
        // Resize off-screen at alpha 0 and wait until the Flutter view really
        // reports the full-display size. Only then build the overlay and let
        // it render, so no frame at the old window size is ever revealed.
        await _overlayChannel.invokeMethod<void>('prepareOverlay', {
          'x': bounds.x,
          'y': bounds.y,
          'width': bounds.width,
          'height': bounds.height,
        });
        await _waitForViewSize(bounds.width, bounds.height);
        if (_disposed || regionSession == null) return;
        _changed();
        await WidgetsBinding.instance.endOfFrame;
        await WidgetsBinding.instance.endOfFrame;
        // One more vsync so the raster thread has presented the frame.
        await Future<void>.delayed(const Duration(milliseconds: 16));
        if (_disposed || regionSession == null) return;
        await _overlayChannel.invokeMethod<void>('revealOverlay');
      } else {
        _changed();
        await WidgetsBinding.instance.endOfFrame;
        if (_disposed || regionSession == null) return;
        if (win != null) {
          win.titleBarStyle = na.TitleBarStyle.hidden;
          win.hasShadow = false;
          win.isAlwaysOnTop = true;
          win.bounds = bounds;
          win.show();
          win.focus();
        }
      }
    } catch (e) {
      await _restoreWindowFromOverlay();
      busy = false;
      _message('Region screenshot failed: $e', failure: true);
    } finally {
      tempSource?.dispose();
    }
  }

  void cancelRegionSelection() {
    if (regionSession == null) return;
    unawaited(
      _restoreWindowFromOverlay().then((_) {
        _message('Region screenshot cancelled.');
      }),
    );
  }

  Future<void> completeRegionSelection(
    ui.Rect normalizedRect,
    RegionAction action,
  ) async {
    final session = regionSession;
    if (session == null) return;
    busy = true;
    await _restoreWindowFromOverlay(disposeSession: false);
    _changed();

    try {
      final x = (normalizedRect.left * session.physicalWidth).round().clamp(
        0,
        session.physicalWidth - 1,
      );
      final y = (normalizedRect.top * session.physicalHeight).round().clamp(
        0,
        session.physicalHeight - 1,
      );
      final right = (normalizedRect.right * session.physicalWidth)
          .round()
          .clamp(x + 1, session.physicalWidth);
      final bottom = (normalizedRect.bottom * session.physicalHeight)
          .round()
          .clamp(y + 1, session.physicalHeight);
      final width = right - x;
      final height = bottom - y;

      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      canvas.drawImageRect(
        session.fullUiImage,
        ui.Rect.fromLTWH(
          x.toDouble(),
          y.toDouble(),
          width.toDouble(),
          height.toDouble(),
        ),
        ui.Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
        ui.Paint(),
      );
      final picture = recorder.endRecording();
      final croppedUiImage = await picture.toImage(width, height);
      final byteData = await croppedUiImage.toByteData(
        format: ui.ImageByteFormat.png,
      );
      croppedUiImage.dispose();
      picture.dispose();

      if (byteData == null) {
        throw StateError('Failed to encode cropped PNG.');
      }
      final croppedBytes = byteData.buffer.asUint8List();
      final nativeImage = na.Image.fromBase64(base64Encode(croppedBytes));
      if (nativeImage == null) {
        throw StateError('Failed to construct native Image from cropped PNG.');
      }

      if (_disposed) {
        nativeImage.dispose();
        return;
      }

      _image?.dispose();
      _image = nativeImage;
      preview = croppedBytes;
      imageWidth = width;
      imageHeight = height;
      lastRegionCrop = (x, y, width, height);

      if (action == RegionAction.copy) {
        final copied = na.Clipboard.instance.writeImage(nativeImage);
        _message(
          copied
              ? 'Copied region ($width × $height px) to clipboard.'
              : 'Region captured ($width × $height px), but clipboard write failed.',
          failure: !copied,
        );
      } else if (action == RegionAction.save) {
        final path = await _newPath('png');
        if (_disposed) return;
        if (!nativeImage.saveToFile(path)) {
          throw StateError('PNG write failed. Check folder permissions.');
        }
        artifacts.insert(
          0,
          CaptureArtifact(path, width: width, height: height),
        );
        _message('Region PNG saved ($width × $height px): $path');
      } else {
        _message('Region screenshot ready · $width × $height px');
      }
    } catch (e) {
      _message('Region crop failed: $e', failure: true);
    } finally {
      session.dispose();
      busy = false;
      _changed();
    }
  }

  Future<void> chooseOutputDirectory() async {
    if (locked) return;
    busy = true;
    _changed();
    try {
      final path = await getDirectoryPath(confirmButtonText: 'Use this folder');
      if (_disposed) return;
      if (path != null) {
        outputDirectory = path;
        _message('Output folder: $path');
      }
    } catch (e) {
      _message('Cannot select a folder: $e', failure: true);
    } finally {
      busy = false;
      _changed();
    }
  }

  Future<void> start(na.ScreenRecordingOptions options) async {
    if (locked || _source == null || !recordingSupported) return;
    busy = true;
    _changed();
    try {
      final path = await _newPath('mp4');
      if (_disposed) return;
      final recorder = na.ScreenRecorder.create();
      if (recorder == null) throw StateError('Cannot create a recorder.');
      _recorder = recorder;
      _recordingListener = recorder.addListener((event) {
        if (_disposed || !identical(_recorder, recorder)) return;
        if (event is na.ScreenRecordingStartedEvent) {
          // Queued Started must not turn an already-cancelled session back on.
          recordingState = recorder.state;
          if (recordingState == na.ScreenRecordingState.recording) {
            _elapsed.start();
            _timer = Timer.periodic(
              const Duration(milliseconds: 200),
              (_) => _changed(),
            );
            _message('Recording · MP4 / H.264 · no audio');
          }
        } else if (event is na.ScreenRecordingCompletedEvent) {
          recordingState = na.ScreenRecordingState.completed;
          final saved = event.filePath;
          if (saved != null) {
            artifacts.insert(
              0,
              CaptureArtifact(saved, duration: event.duration),
            );
          }
          _message(
            'Recording saved · ${event.duration.toStringAsFixed(1)} s · $saved',
          );
          _releaseRecorder();
        } else if (event is na.ScreenRecordingCancelledEvent) {
          recordingState = na.ScreenRecordingState.cancelled;
          _message('Recording discarded. No video file was saved.');
          _releaseRecorder();
        } else if (event is na.ScreenRecordingFailedEvent) {
          recordingState = na.ScreenRecordingState.failed;
          _message(
            'Recording failed: ${event.message ?? 'Unknown native failure'}',
            failure: true,
          );
          _releaseRecorder();
        }
        _changed();
      });
      if (_recordingListener == 0) {
        throw StateError('Cannot subscribe to recording events.');
      }
      _elapsed.reset();
      recordingState = na.ScreenRecordingState.starting;
      if (!recorder.start(_source, path, options)) {
        recordingState = na.ScreenRecordingState.idle;
        throw StateError(
          'Start rejected. Check the source, options and output path.',
        );
      }
      _message('Starting… waiting for permission and the first encoded frame.');
    } catch (e) {
      _releaseRecorder();
      recordingState = na.ScreenRecordingState.failed;
      _message('Cannot start recording: $e', failure: true);
    } finally {
      busy = false;
      _changed();
    }
  }

  void stop() {
    if (_recorder?.stop() != true) return;
    recordingState = na.ScreenRecordingState.stopping;
    _elapsed.stop();
    _message('Saving… waiting for the MP4 to be finalized.');
  }

  void cancel() {
    if (_recorder?.cancel() != true) return;
    recordingState = na.ScreenRecordingState.stopping;
    _elapsed.stop();
    _message('Discarding… waiting for temporary output cleanup.');
  }

  void openPath(String path, {bool directory = false}) {
    final uri = directory ? Uri.directory(path) : Uri.file(path);
    final result = na.UrlOpener.instance.open(uri.toString());
    if (!result.success) {
      _message('Cannot open $path: ${result.errorMessage}', failure: true);
    }
  }

  void reportInvalidOptions(String message) => _message(message, failure: true);

  void _releaseRecorder() {
    _timer?.cancel();
    _timer = null;
    _elapsed.stop();
    if (_recordingListener != null) {
      _recorder?.removeListener(_recordingListener!);
    }
    _recordingListener = null;
    _recorder?.dispose();
    _recorder = null;
  }

  @override
  void dispose() {
    _disposed = true;
    // Ordinary close is vetoed while active; forced teardown discards output.
    _releaseRecorder();
    if (_closeListener != null) _window?.removeListener(_closeListener!);
    if (_quitListener != null) {
      na.Application.instance.removeListener(_quitListener!);
    }
    _image?.dispose();
    regionSession?.dispose();
    _source?.dispose();
    for (final display in displays) {
      display.dispose();
    }
    _window?.dispose();
    super.dispose();
  }
}
