import 'dart:ui' show Rect;

import 'package:flutter/foundation.dart' show ChangeNotifier, kIsWeb;
import 'package:nativeapi/nativeapi.dart' as na;

import '../../conversions.dart';
import 'floating_toolbar_config.dart';
import 'floating_toolbar_placement.dart';
import 'floating_toolbar_platform.dart'
    if (dart.library.js_interop) 'floating_toolbar_platform_web.dart';

/// Coordinates a secondary native window acting as a floating toolbar for a
/// parent window.
///
/// Handles toolbar window configuration, parent attachment/detachment,
/// repositioning on parent move/resize/restore events, work-area clamping,
/// show/hide toggling, and drag fallback on platforms where applications cannot
/// position top-level windows (such as Wayland).
///
/// Application shutdown and Flutter `WindowController` destruction remain the
/// responsibility of the caller.
class FloatingToolbarController extends ChangeNotifier {
  /// Creates a controller for a floating toolbar window.
  FloatingToolbarController({
    required na.Window? Function() parentWindow,
    required na.Window? Function() toolbarWindow,
    this.config = const FloatingToolbarConfig(),
    Rect? Function()? workAreaResolver,
    bool? canPlaceWindows,
    this.onWindowEvent,
  }) : _parentWindow = parentWindow,
       _toolbarWindow = toolbarWindow,
       _workAreaResolver = workAreaResolver,
       canPlaceWindows = canPlaceWindows ?? canPlaceFloatingToolbarWindows();

  final na.Window? Function() _parentWindow;
  final na.Window? Function() _toolbarWindow;
  final Rect? Function()? _workAreaResolver;

  /// Configuration applied to the toolbar window and its placement.
  final FloatingToolbarConfig config;

  /// Whether the current platform allows programmatic window placement.
  ///
  /// When `false` (for example on Wayland), [reposition] is a no-op and callers
  /// can wire a drag gesture to [startDragging] instead.
  final bool canPlaceWindows;

  /// Optional callback invoked for every [na.WindowEvent] received while
  /// listening.
  final void Function(na.WindowEvent event)? onWindowEvent;

  na.Window? _attachedToolbar;
  bool _attached = false;
  bool _visible = true;
  bool _disposed = false;
  int? _listenerId;

  /// Whether the toolbar window is currently attached to the parent window.
  bool get isAttached => _attached;

  /// Whether the toolbar window is currently shown.
  bool get isVisible => _visible;

  /// Whether [dispose] has been called.
  bool get isDisposed => _disposed;

  static Rect? _defaultWorkArea(Rect parentBounds) {
    if (kIsWeb) return null;
    final display =
        na.DisplayManager.instance.getDisplayContaining(
          parentBounds.center.toNative(),
        ) ??
        na.DisplayManager.instance.getPrimary();
    return display?.workArea.toRect();
  }

  /// Applies [config] to the toolbar window, starts listening for window
  /// events, and optionally attaches the toolbar to the parent window.
  ///
  /// Returns whether attachment succeeded (or `true` when [attach] is `false`).
  bool initialize({bool attach = true}) {
    if (_disposed) return false;
    configure();
    startListening();
    if (attach) {
      return this.attach();
    }
    return true;
  }

  /// Applies [config] to the toolbar window if it is available.
  void configure() {
    if (_disposed) return;
    final toolbar = _toolbarWindow();
    if (toolbar == null) return;
    configureFloatingToolbarWindow(toolbar, config);
  }

  /// Attaches the toolbar window to the parent window and repositions it.
  ///
  /// Returns `true` if the native parent attachment succeeded. Returns `false`
  /// without calling `setParentWindow` if either window is absent or both
  /// resolve to the same window.
  bool attach() {
    if (_disposed) return false;
    final parent = _parentWindow();
    final toolbar = _toolbarWindow();
    if (parent == null ||
        toolbar == null ||
        identical(parent, toolbar) ||
        parent.id == toolbar.id) {
      return false;
    }
    final previousToolbar = _attachedToolbar;
    final ok = toolbar.setParentWindow(parent);
    if (ok) {
      if (previousToolbar != null &&
          !identical(previousToolbar, toolbar) &&
          previousToolbar.id != toolbar.id) {
        previousToolbar.setParentWindow(null);
      }
      _attachedToolbar = toolbar;
      reposition();
      if (!_attached) {
        _attached = true;
        notifyListeners();
      }
    }
    return ok;
  }

  /// Detaches the toolbar window from the parent window so it no longer
  /// follows.
  void detach() {
    if (_disposed) return;
    final toolbar = _attachedToolbar;
    _attachedToolbar = null;
    toolbar?.setParentWindow(null);
    if (_attached) {
      _attached = false;
      notifyListeners();
    }
  }

  /// Repositions the toolbar window centered above the parent window.
  ///
  /// No-ops if [canPlaceWindows] is `false` or either native window is
  /// unavailable.
  void reposition() {
    if (_disposed || !canPlaceWindows) return;
    final parent = _parentWindow();
    final toolbar = _toolbarWindow();
    if (parent == null || toolbar == null) return;
    final parentBounds = parent.bounds.toRect();
    final clampBounds = config.clampToWorkArea
        ? (_workAreaResolver != null
              ? _workAreaResolver()
              : _defaultWorkArea(parentBounds))
        : null;
    final position = computeFloatingToolbarPosition(
      parentBounds: parentBounds,
      toolbarSize: toolbar.bounds.toRect().size,
      gap: config.gap,
      clampBounds: clampBounds,
    );
    toolbar.position = position.toNative();
  }

  /// Shows or hides the toolbar window.
  ///
  /// Showing repositions the toolbar first when [isAttached] is `true` and
  /// reveals it without stealing focus (`showInactive`).
  void setVisible(bool visible) {
    if (_disposed) return;
    final toolbar = _toolbarWindow();
    if (toolbar == null) return;
    if (visible) {
      if (_attached) reposition();
      toolbar.showInactive();
    } else {
      toolbar.hide();
    }
    if (_visible != visible) {
      _visible = visible;
      notifyListeners();
    }
  }

  /// Shows the toolbar window without stealing focus.
  void show() => setVisible(true);

  /// Hides the toolbar window.
  void hide() => setVisible(false);

  /// Starts a native window drag on the toolbar window.
  ///
  /// Intended as a fallback when [canPlaceWindows] is `false`.
  void startDragging() {
    if (_disposed) return;
    _toolbarWindow()?.startDragging();
  }

  /// Starts listening to [na.WindowManager] events to keep the toolbar aligned
  /// with its parent.
  void startListening() {
    if (_disposed || _listenerId != null || kIsWeb) return;
    final id = na.WindowManager.instance.addListener(_handleWindowEvent);
    if (id != 0) {
      _listenerId = id;
    }
  }

  /// Stops listening to [na.WindowManager] events.
  void stopListening() {
    if (_disposed) return;
    _stopListening();
  }

  void _stopListening() {
    final listenerId = _listenerId;
    if (listenerId == null || kIsWeb) return;
    _listenerId = null;
    na.WindowManager.instance.removeListener(listenerId);
  }

  void _handleWindowEvent(na.WindowEvent event) {
    if (_disposed) return;
    final parentId = _parentWindow()?.id;
    switch (event) {
      case na.WindowMovedEvent() ||
          na.WindowResizedEvent() ||
          na.WindowRestoredEvent():
        if (event.windowId == parentId && _attached && _visible) {
          reposition();
        }
      default:
        break;
    }
    onWindowEvent?.call(event);
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _stopListening();
    final toolbar = _attachedToolbar;
    _attachedToolbar = null;
    _attached = false;
    toolbar?.setParentWindow(null);
    super.dispose();
  }
}
