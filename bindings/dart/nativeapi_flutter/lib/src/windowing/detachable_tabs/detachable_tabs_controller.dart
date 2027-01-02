// ignore_for_file: invalid_use_of_internal_member, implementation_imports

import 'package:flutter/scheduler.dart';
import 'package:flutter/src/widgets/_window.dart' as fw;
import 'package:flutter/widgets.dart';
import 'package:nativeapi/nativeapi.dart' as na;

import '../../conversions.dart';
import '../flutter_window.dart'
    if (dart.library.js_interop) '../flutter_window_web.dart';
import '../window_geometry.dart';
import 'detachable_tab.dart';
import 'tab_layout.dart';

enum _DragMode {
  /// Pressed on a tab, not moved far enough yet.
  pending,

  /// The tab moves along the strip of [_TabDrag.window].
  inStrip,

  /// [_TabDrag.window] holds only the dragged tab and follows the cursor.
  window,

  /// The window itself is being moved by its strip background.
  moveWindow,
}

class _TabDrag<T> {
  _TabDrag({
    required this.tab,
    required this.window,
    required this.grab,
    required this.press,
    required this.mode,
  });

  final DetachableTab<T>? tab;
  DetachableTabWindow<T> window;

  /// Where the tab was grabbed, relative to its top-left corner.
  final Offset grab;

  /// Screen position of the press.
  final Offset press;
  _DragMode mode;

  /// Left edge of the dragged tab relative to the strip, while [inStrip].
  double left = 0;
}

/// Chrome-style tab dragging on top of nativeapi's `WindowDragSession`.
///
/// Everything after the press is driven by the native session's cursor
/// position, including reordering within a strip: once a tab has been merged
/// into another window, that window never saw the press, so Flutter has no
/// pointer to report there.
///
/// - In a strip, the tab follows the cursor horizontally and the others make
///   room for it.
/// - Moving [TabLayout.detachMargin] above or below the strip tears the tab
///   off into a new window of the same size, with the tab still under the
///   cursor. A window's only tab takes the whole window along instead.
/// - A torn-off window dragged over another window's strip merges into it at
///   the cursor, and the drag carries on inside that strip.
class DetachableTabsController<T> extends ChangeNotifier {
  DetachableTabsController({
    required this.onLastWindowClosed,
    this.tabFactory,
    TabLayout? layout,
    this.defaultWindowSize = const Size(760, 520),
    this.windowConstraints = const BoxConstraints(
      minWidth: 420,
      minHeight: 280,
    ),
    this.windowTitle = '',
    this.popOutDistance = 8,
    this.onWindowOpened,
  }) : layout = layout ?? TabLayout.platform() {
    _session?.addListener(_handleDragEvent);
  }

  /// Called once the last window has been destroyed.
  final VoidCallback onLastWindowClosed;

  /// Optional factory used by [createTab] and single-argument [addTab].
  final DetachableTab<T> Function()? tabFactory;

  /// Optional hook called after a new [DetachableTabWindow] is opened.
  final void Function(DetachableTabWindow<T> window)? onWindowOpened;

  final TabLayout layout;
  final List<DetachableTabWindow<T>> windows = [];
  final Size defaultWindowSize;
  final BoxConstraints windowConstraints;
  final String windowTitle;
  final double popOutDistance;

  final na.WindowDragSession? _session = na.WindowDragSession.create();
  _TabDrag<T>? _drag;

  // ---------------------------------------------------------------------------
  // Tabs and windows

  /// Creates a new tab using [tabFactory].
  DetachableTab<T> createTab() {
    final factory = tabFactory;
    if (factory == null) {
      throw StateError(
        'DetachableTabsController.createTab() requires a tabFactory.',
      );
    }
    return factory();
  }

  DetachableTabWindow<T> openWindow(
    List<DetachableTab<T>> tabs, {
    Size? size,
    BoxConstraints? constraints,
    String? title,
  }) {
    if (tabs.isEmpty) {
      throw ArgumentError.value(tabs, 'tabs', 'Must contain at least one tab');
    }
    final ownedTabs = List<DetachableTab<T>>.of(tabs);
    late final DetachableTabWindow<T> window;
    final controller = fw.WindowController(
      size: size ?? defaultWindowSize,
      constraints: constraints ?? windowConstraints,
      title: title ?? windowTitle,
      delegate: _WindowDelegate(() => closeWindow(window)),
    );
    window = DetachableTabWindow<T>(
      controller: controller,
      tabs: ownedTabs,
      activeTab: ownedTabs.first,
    );
    final native = nativeWindowOf(controller);
    // Put the tab strip where the title bar would be; either way the content owns
    // that area, so the strip moves the window itself (`beginWindowDrag`).
    // On macOS the traffic lights stay and the strip leaves room for them, which
    // is a title bar the content has taken in; elsewhere the strip carries its own
    // close button and the title bar goes away with its buttons.
    if (native != null) {
      if (native.setContentUnderTitleBar(true)) {
        // macOS still moves the window for any press in the title bar band
        // (the top 28 pt), tabs included, before Flutter sees it. The strip
        // moves the window itself, so take that away from the system; with
        // TitleBarStyle.hidden core already does.
        native.isMovable = false;
      } else {
        native.titleBarStyle = na.TitleBarStyle.hidden;
      }
      // Either way the frame is kept, so the content just grew into the title
      // bar area; give it back the requested size.
      native.contentSize = (size ?? defaultWindowSize).toNative();
    }
    window.nativeWindow = native;
    windows.add(window);
    onWindowOpened?.call(window);
    notifyListeners();
    return window;
  }

  /// Adds [tab] (or a new tab from [tabFactory] if omitted) to [window] and
  /// activates it.
  DetachableTab<T> addTab(
    DetachableTabWindow<T> window, [
    DetachableTab<T>? tab,
  ]) {
    final resolved = tab ?? createTab();
    window.tabs.add(resolved);
    window.activeTab = resolved;
    notifyListeners();
    return resolved;
  }

  void activate(DetachableTabWindow<T> window, DetachableTab<T> tab) {
    if (window.activeTab == tab) return;
    window.activeTab = tab;
    notifyListeners();
  }

  void closeTab(DetachableTabWindow<T> window, DetachableTab<T> tab) {
    if (_drag?.tab == tab) return;
    _removeTab(window, tab);
    if (window.tabs.isEmpty) {
      closeWindow(window);
    } else {
      notifyListeners();
    }
  }

  void closeWindow(DetachableTabWindow<T> window) {
    if (!windows.remove(window)) return;
    if (_drag?.window == window) {
      _drag = null;
      _session?.cancel();
    }
    window.nativeWindow?.hide();
    notifyListeners();
    // The window can only go once the frame without its view has been built.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      window.controller.destroy();
      if (windows.isEmpty) onLastWindowClosed();
    });
    SchedulerBinding.instance.scheduleFrame();
  }

  void _removeTab(DetachableTabWindow<T> window, DetachableTab<T> tab) {
    final index = window.tabs.indexOf(tab);
    if (index < 0) return;
    window.tabs.removeAt(index);
    if (window.activeTab == tab && window.tabs.isNotEmpty) {
      window.activeTab = window.tabs[index.clamp(0, window.tabs.length - 1)];
    }
  }

  // ---------------------------------------------------------------------------
  // Queries for the strip

  /// Left edge of [tab] while it is being dragged along [window]'s strip, or
  /// null if it sits in its slot.
  double? draggedLeft(DetachableTabWindow<T> window, DetachableTab<T> tab) {
    final drag = _drag;
    if (drag == null || drag.tab != tab || drag.window != window) return null;
    return drag.mode == _DragMode.inStrip ? drag.left : null;
  }

  bool isDragging(DetachableTab<T> tab) => _drag?.tab == tab;

  // ---------------------------------------------------------------------------
  // Starting drags

  /// Pointer went down on [tab] and started to move. [grab] is relative to the
  /// tab, [pointerInView] to the window's view.
  bool beginTabDrag(
    DetachableTabWindow<T> window,
    DetachableTab<T> tab,
    Offset grab,
    Offset pointerInView,
  ) {
    final session = _session;
    final native = window.nativeWindow;
    if (session == null || native == null || _drag != null) return false;
    if (!session.start(null, Offset.zero.toNative())) return false;
    activate(window, tab);
    _drag = _TabDrag<T>(
      tab: tab,
      window: window,
      grab: grab,
      press: native.contentBounds.toRect().topLeft + pointerInView,
      mode: _DragMode.pending,
    );
    return true;
  }

  /// Pointer went down on the strip background: move the window.
  bool beginWindowDrag(DetachableTabWindow<T> window, Offset pointerInView) {
    final session = _session;
    final native = window.nativeWindow;
    if (session == null || native == null || _drag != null) return false;
    if (!session.start(
      native,
      (native.contentInset + pointerInView).toNative(),
    )) {
      return false;
    }
    _drag = _TabDrag<T>(
      tab: null,
      window: window,
      grab: Offset.zero,
      press: Offset.zero,
      mode: _DragMode.moveWindow,
    );
    return true;
  }

  // ---------------------------------------------------------------------------
  // Drag state machine

  void _handleDragEvent(na.WindowDragEvent event) {
    final drag = _drag;
    if (drag == null) return;
    switch (event) {
      case na.WindowDragMovedEvent(:final cursorPosition):
        _handleMove(drag, cursorPosition.toOffset());
      case na.WindowDragEndedEvent():
        _drag = null;
        if (drag.mode == _DragMode.window) {
          drag.window.nativeWindow?.focus();
        }
        notifyListeners();
      case na.WindowDragCancelledEvent():
        _drag = null;
        notifyListeners();
    }
  }

  void _handleMove(_TabDrag<T> drag, Offset cursor) {
    switch (drag.mode) {
      case _DragMode.moveWindow:
        return;
      case _DragMode.pending:
        if ((cursor - drag.press).distance < popOutDistance) return;
        drag.mode = _DragMode.inStrip;
        _moveInStrip(drag, cursor);
      case _DragMode.inStrip:
        _moveInStrip(drag, cursor);
      case _DragMode.window:
        final target = _windowWithStripAt(cursor, excluding: drag.window);
        if (target != null) _mergeInto(drag, target, cursor);
    }
  }

  void _moveInStrip(_TabDrag<T> drag, Offset cursor) {
    final window = drag.window;
    final strip = _stripRect(window);
    if (strip == null) return;
    if (cursor.dy < strip.top - TabLayout.detachMargin ||
        cursor.dy > strip.bottom + TabLayout.detachMargin) {
      _tearOff(drag);
      return;
    }
    _placeInStrip(drag, window, strip, cursor);
    notifyListeners();
  }

  /// Positions the dragged tab under the cursor in [window]'s strip and moves
  /// it to the index it now covers.
  void _placeInStrip(
    _TabDrag<T> drag,
    DetachableTabWindow<T> window,
    Rect strip,
    Offset cursor,
  ) {
    final tab = drag.tab!;
    final count = window.tabs.length;
    final extent = layout.tabExtent(strip.width, count);
    drag.left = layout.clampLeft(
      cursor.dx - strip.left - drag.grab.dx,
      extent,
      count,
    );
    final index = layout.indexForLeft(drag.left, extent, count);
    final current = window.tabs.indexOf(tab);
    if (index != current) {
      window.tabs
        ..removeAt(current)
        ..insert(index, tab);
    }
  }

  void _tearOff(_TabDrag<T> drag) {
    final source = drag.window;
    final tab = drag.tab!;
    final session = _session!;

    if (source.tabs.length == 1) {
      // Nothing would be left behind: carry the whole window instead.
      final native = source.nativeWindow;
      if (native == null ||
          !session.start(native, _anchorFor(native, drag).toNative())) {
        _drag = null;
        session.cancel();
        notifyListeners();
        return;
      }
      drag.mode = _DragMode.window;
      notifyListeners();
      return;
    }

    final size = source.nativeWindow?.contentSize.toSize() ?? defaultWindowSize;
    _removeTab(source, tab);
    final torn = openWindow([tab], size: size);
    final native = torn.nativeWindow;
    if (native == null ||
        !session.start(native, _anchorFor(native, drag).toNative())) {
      // Could not follow the cursor: leave the new window where it is.
      _drag = null;
      session.cancel();
      notifyListeners();
      return;
    }
    native.focus();
    drag
      ..window = torn
      ..mode = _DragMode.window;
    notifyListeners();
  }

  /// The frame point that keeps the grabbed point of a window's first tab
  /// under the cursor.
  Offset _anchorFor(na.Window native, _TabDrag<T> drag) =>
      native.contentInset +
      Offset(
        layout.leadingInset + drag.grab.dx,
        TabLayout.tabTop + drag.grab.dy,
      );

  void _mergeInto(
    _TabDrag<T> drag,
    DetachableTabWindow<T> target,
    Offset cursor,
  ) {
    final strip = _stripRect(target);
    if (strip == null) return;
    final dragged = drag.window;
    final tab = drag.tab!;

    // Stop moving the dragged window before it goes away; the gesture goes on
    // as a drag along the target's strip.
    _session!.start(null, Offset.zero.toNative());
    drag
      ..window = target
      ..mode = _DragMode.inStrip;
    _removeTab(dragged, tab);
    closeWindow(dragged);

    target.tabs.add(tab);
    target.activeTab = tab;
    _placeInStrip(drag, target, strip, cursor);
    target.nativeWindow?.focus();
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Hit testing

  /// The window whose tab strip is under [cursor] and not covered by another
  /// window, looking through [excluding].
  DetachableTabWindow<T>? _windowWithStripAt(
    Offset cursor, {
    required DetachableTabWindow<T> excluding,
  }) {
    final excludedId = excluding.nativeWindow?.id ?? 0;
    final hit = na.WindowManager.instance.getWindowAtPoint(
      cursor.toNative(),
      excludedId,
    );
    if (hit == null) return null;
    final hitId = hit.id;
    for (final window in windows) {
      if (window == excluding || window.nativeWindow?.id != hitId) continue;
      final strip = _stripRect(window);
      return strip != null && strip.contains(cursor) ? window : null;
    }
    return null;
  }

  /// A window's tab strip in screen coordinates.
  Rect? _stripRect(DetachableTabWindow<T> window) {
    final native = window.nativeWindow;
    final box = window.stripKey.currentContext?.findRenderObject();
    if (native == null || box is! RenderBox || !box.hasSize) return null;
    return (native.contentBounds.toRect().topLeft +
            box.localToGlobal(Offset.zero)) &
        box.size;
  }

  @override
  void dispose() {
    _session?.cancel();
    _session?.dispose();
    for (final window in windows) {
      window.controller.destroy();
    }
    super.dispose();
  }
}

class _WindowDelegate with fw.WindowControllerDelegate {
  _WindowDelegate(this._onCloseRequested);

  final VoidCallback _onCloseRequested;

  @override
  void onWindowCloseRequested(fw.WindowController controller) {
    _onCloseRequested();
  }
}
