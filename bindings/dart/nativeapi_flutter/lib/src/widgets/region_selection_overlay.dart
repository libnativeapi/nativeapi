import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The action chosen when confirming a selected screenshot region.
enum RegionAction {
  /// Finish selection and return the cropped region.
  done,

  /// Finish selection and copy the cropped region to the clipboard.
  copy,

  /// Finish selection and save the cropped region to a file.
  save,
}

/// Holds the frozen full-display image and its physical pixel dimensions for a
/// [RegionSelectionOverlay] session.
///
/// The caller owns the session lifecycle and is responsible for calling
/// [dispose] once the overlay and any post-selection cropping have finished.
class RegionSelectionSession {
  /// Creates a [RegionSelectionSession] wrapping [fullUiImage] with its
  /// [physicalWidth] and [physicalHeight] in pixels.
  RegionSelectionSession({
    required this.fullUiImage,
    required this.physicalWidth,
    required this.physicalHeight,
  });

  /// The pre-decoded frozen frame displayed behind the selection scrim.
  final ui.Image fullUiImage;

  /// The physical pixel width of the captured display.
  final int physicalWidth;

  /// The physical pixel height of the captured display.
  final int physicalHeight;

  bool _disposed = false;

  /// Disposes [fullUiImage]. Safe to call more than once.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    fullUiImage.dispose();
  }
}

/// Builds the floating action toolbar shown near an active region selection.
typedef RegionSelectionToolbarBuilder =
    Widget Function(
      BuildContext context,
      void Function(RegionAction action) onConfirm,
      VoidCallback onCancel,
    );

enum _DragMode { none, create, move, nw, n, ne, e, se, s, sw, w }

/// Full-window frozen-screen overlay for dragging, moving, and resizing a
/// rectangular screenshot region (like macOS Cmd+Shift+4 / Snipaste).
class RegionSelectionOverlay extends StatefulWidget {
  /// Creates a [RegionSelectionOverlay] for [session].
  ///
  /// When [toolbarBuilder] is provided, it builds the floating toolbar shown
  /// after a region is selected. Otherwise a default text-only toolbar is
  /// rendered.
  const RegionSelectionOverlay({
    super.key,
    required this.session,
    required this.onConfirm,
    required this.onCancel,
    this.toolbarBuilder,
  });

  /// The frozen-screen session rendered by this overlay.
  final RegionSelectionSession session;

  /// Called with the normalized `[0, 1]` selection rectangle and chosen
  /// [RegionAction] when the user confirms the selection.
  final void Function(Rect normalizedRect, RegionAction action) onConfirm;

  /// Called when the user cancels selection (Escape, secondary click, or
  /// toolbar cancel).
  final VoidCallback onCancel;

  /// Optional builder for the floating action toolbar.
  final RegionSelectionToolbarBuilder? toolbarBuilder;

  @override
  State<RegionSelectionOverlay> createState() => _RegionSelectionOverlayState();
}

class _RegionSelectionOverlayState extends State<RegionSelectionOverlay> {
  final _focusNode = FocusNode();
  Rect? _selection;
  Offset? _cursor;
  _DragMode _dragMode = _DragMode.none;
  Offset _dragAnchor = Offset.zero;
  Rect _dragStartRect = Rect.zero;
  Size _viewportSize = Size.zero;

  static const double _handleHitRadius = 10;
  static const double _minSelectionSide = 6;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Rect _clampRect(Rect rect, Size bounds) {
    final left = rect.left.clamp(0.0, bounds.width);
    final top = rect.top.clamp(0.0, bounds.height);
    final right = rect.right.clamp(0.0, bounds.width);
    final bottom = rect.bottom.clamp(0.0, bounds.height);
    return Rect.fromLTRB(
      math.min(left, right),
      math.min(top, bottom),
      math.max(left, right),
      math.max(top, bottom),
    );
  }

  _DragMode _hitTest(Offset point) {
    final rect = _selection;
    if (rect == null) return _DragMode.create;
    final handles = <(_DragMode, Offset)>[
      (_DragMode.nw, rect.topLeft),
      (_DragMode.ne, rect.topRight),
      (_DragMode.se, rect.bottomRight),
      (_DragMode.sw, rect.bottomLeft),
      (_DragMode.n, Offset(rect.center.dx, rect.top)),
      (_DragMode.e, Offset(rect.right, rect.center.dy)),
      (_DragMode.s, Offset(rect.center.dx, rect.bottom)),
      (_DragMode.w, Offset(rect.left, rect.center.dy)),
    ];
    for (final (mode, pos) in handles) {
      if ((point - pos).distance <= _handleHitRadius) return mode;
    }
    if (rect.contains(point)) return _DragMode.move;
    return _DragMode.create;
  }

  MouseCursor _cursorForMode(_DragMode mode) => switch (mode) {
    _DragMode.nw || _DragMode.se => SystemMouseCursors.resizeUpLeftDownRight,
    _DragMode.ne || _DragMode.sw => SystemMouseCursors.resizeUpRightDownLeft,
    _DragMode.n || _DragMode.s => SystemMouseCursors.resizeUpDown,
    _DragMode.e || _DragMode.w => SystemMouseCursors.resizeLeftRight,
    _DragMode.move => SystemMouseCursors.move,
    _DragMode.create || _DragMode.none => SystemMouseCursors.precise,
  };

  void _onPanStart(DragStartDetails details) {
    final pos = details.localPosition;
    final mode = _hitTest(pos);
    setState(() {
      _cursor = pos;
      _dragMode = mode;
      _dragAnchor = pos;
      if (mode == _DragMode.create) {
        _selection = Rect.fromPoints(pos, pos);
        _dragStartRect = _selection!;
      } else {
        _dragStartRect = _selection!;
      }
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_dragMode == _DragMode.none || _viewportSize.isEmpty) return;
    final pos = Offset(
      details.localPosition.dx.clamp(0.0, _viewportSize.width),
      details.localPosition.dy.clamp(0.0, _viewportSize.height),
    );
    setState(() {
      _cursor = pos;
      if (_dragMode == _DragMode.create) {
        _selection = _clampRect(
          Rect.fromPoints(_dragAnchor, pos),
          _viewportSize,
        );
      } else if (_dragMode == _DragMode.move) {
        final delta = pos - _dragAnchor;
        var dx = delta.dx;
        var dy = delta.dy;
        if (_dragStartRect.left + dx < 0) dx = -_dragStartRect.left;
        if (_dragStartRect.top + dy < 0) dy = -_dragStartRect.top;
        if (_dragStartRect.right + dx > _viewportSize.width) {
          dx = _viewportSize.width - _dragStartRect.right;
        }
        if (_dragStartRect.bottom + dy > _viewportSize.height) {
          dy = _viewportSize.height - _dragStartRect.bottom;
        }
        _selection = _dragStartRect.shift(Offset(dx, dy));
      } else {
        var l = _dragStartRect.left;
        var t = _dragStartRect.top;
        var r = _dragStartRect.right;
        var b = _dragStartRect.bottom;
        switch (_dragMode) {
          case _DragMode.nw:
            l = pos.dx;
            t = pos.dy;
          case _DragMode.n:
            t = pos.dy;
          case _DragMode.ne:
            r = pos.dx;
            t = pos.dy;
          case _DragMode.e:
            r = pos.dx;
          case _DragMode.se:
            r = pos.dx;
            b = pos.dy;
          case _DragMode.s:
            b = pos.dy;
          case _DragMode.sw:
            l = pos.dx;
            b = pos.dy;
          case _DragMode.w:
            l = pos.dx;
          case _DragMode.none || _DragMode.create || _DragMode.move:
            break;
        }
        _selection = _clampRect(Rect.fromLTRB(l, t, r, b), _viewportSize);
      }
    });
  }

  void _onPanEnd(DragEndDetails _) {
    setState(() {
      if (_selection != null &&
          (_selection!.width < _minSelectionSide ||
              _selection!.height < _minSelectionSide)) {
        _selection = null;
      }
      _dragMode = _DragMode.none;
    });
  }

  void _confirm(RegionAction action) {
    final rect = _selection;
    if (rect == null || _viewportSize.isEmpty) return;
    if (rect.width < _minSelectionSide || rect.height < _minSelectionSide) {
      return;
    }
    final normalized = Rect.fromLTRB(
      (rect.left / _viewportSize.width).clamp(0.0, 1.0),
      (rect.top / _viewportSize.height).clamp(0.0, 1.0),
      (rect.right / _viewportSize.width).clamp(0.0, 1.0),
      (rect.bottom / _viewportSize.height).clamp(0.0, 1.0),
    );
    widget.onConfirm(normalized, action);
  }

  (int, int) _physicalSize(Rect rect) {
    if (_viewportSize.isEmpty) return (0, 0);
    final w = (rect.width / _viewportSize.width * widget.session.physicalWidth)
        .round()
        .clamp(1, widget.session.physicalWidth);
    final h =
        (rect.height / _viewportSize.height * widget.session.physicalHeight)
            .round()
            .clamp(1, widget.session.physicalHeight);
    return (w, h);
  }

  @override
  Widget build(BuildContext context) {
    final hoverMode = _dragMode != _DragMode.none
        ? _dragMode
        : (_cursor != null ? _hitTest(_cursor!) : _DragMode.create);
    final hasSelection =
        _selection != null &&
        _selection!.width >= _minSelectionSide &&
        _selection!.height >= _minSelectionSide;

    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (_, event) {
        if (event is! KeyDownEvent) return KeyEventResult.ignored;
        if (event.logicalKey == LogicalKeyboardKey.escape) {
          widget.onCancel();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.enter ||
            event.logicalKey == LogicalKeyboardKey.numpadEnter) {
          if (hasSelection) _confirm(RegionAction.done);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: ColoredBox(
        color: const Color(0xFF000000),
        child: LayoutBuilder(
          builder: (context, constraints) {
            _viewportSize = constraints.biggest;
            return Listener(
              onPointerDown: (event) {
                if (event.buttons == kSecondaryMouseButton) {
                  widget.onCancel();
                }
              },
              child: MouseRegion(
                cursor: _cursorForMode(hoverMode),
                onHover: (event) =>
                    setState(() => _cursor = event.localPosition),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onPanStart: _onPanStart,
                  onPanUpdate: _onPanUpdate,
                  onPanEnd: _onPanEnd,
                  onDoubleTap: hasSelection
                      ? () => _confirm(RegionAction.done)
                      : null,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      RawImage(
                        image: widget.session.fullUiImage,
                        fit: BoxFit.fill,
                        filterQuality: FilterQuality.medium,
                      ),
                      CustomPaint(
                        painter: _SelectionPainter(
                          selection: _selection,
                          cursor: _selection == null ? _cursor : null,
                        ),
                      ),
                      if (_selection == null) _buildHintBanner(),
                      if (hasSelection) _buildDimensionBadge(_selection!),
                      if (hasSelection && _dragMode == _DragMode.none)
                        _buildToolbar(context, _selection!),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHintBanner() => Positioned(
    top: 24,
    left: 0,
    right: 0,
    child: Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xCC18181B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0x33FFFFFF)),
        ),
        child: const Text(
          'Drag to select a region · Esc or Right-click to cancel',
          style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 13),
        ),
      ),
    ),
  );

  Widget _buildDimensionBadge(Rect rect) {
    final (w, h) = _physicalSize(rect);
    final top = rect.top >= 34 ? rect.top - 30 : rect.top + 8;
    final left = rect.left
        .clamp(8.0, math.max(8.0, _viewportSize.width - 140))
        .toDouble();
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xD918181B),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            '$w × $h px',
            style: const TextStyle(
              color: Color(0xFFFFFFFF),
              fontSize: 12,
              fontWeight: FontWeight.w500,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToolbar(BuildContext context, Rect rect) {
    final toolbar =
        widget.toolbarBuilder?.call(context, _confirm, widget.onCancel) ??
        _DefaultRegionToolbar(onConfirm: _confirm, onCancel: widget.onCancel);
    return Positioned.fill(
      child: CustomSingleChildLayout(
        delegate: _ToolbarLayoutDelegate(selection: rect),
        child: MouseRegion(cursor: SystemMouseCursors.basic, child: toolbar),
      ),
    );
  }
}

class _ToolbarLayoutDelegate extends SingleChildLayoutDelegate {
  const _ToolbarLayoutDelegate({required this.selection});

  final Rect selection;

  static const double _edgePadding = 8.0;
  static const double _selectionGap = 8.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints(
        maxWidth: math.max(0.0, constraints.maxWidth - _edgePadding * 2),
        maxHeight: math.max(0.0, constraints.maxHeight - _edgePadding * 2),
      );

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final minX = math.min(
      _edgePadding,
      math.max(0.0, size.width - childSize.width),
    );
    final maxX = math.max(minX, size.width - childSize.width - _edgePadding);
    final left = (selection.right - childSize.width)
        .clamp(minX, maxX)
        .toDouble();

    final spaceBelow = size.height - selection.bottom;
    final preferredTop =
        spaceBelow >= childSize.height + _selectionGap + _edgePadding
        ? selection.bottom + _selectionGap
        : (selection.top >= childSize.height + _selectionGap + _edgePadding
              ? selection.top - childSize.height - _selectionGap
              : selection.bottom - childSize.height - _selectionGap);

    final minY = math.min(
      _edgePadding,
      math.max(0.0, size.height - childSize.height),
    );
    final maxY = math.max(minY, size.height - childSize.height - _edgePadding);
    final top = preferredTop.clamp(minY, maxY).toDouble();

    return Offset(left, top);
  }

  @override
  bool shouldRelayout(_ToolbarLayoutDelegate oldDelegate) =>
      oldDelegate.selection != selection;
}

class _DefaultRegionToolbar extends StatelessWidget {
  const _DefaultRegionToolbar({
    required this.onConfirm,
    required this.onCancel,
  });

  final void Function(RegionAction action) onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) => Container(
    height: 40,
    padding: const EdgeInsets.symmetric(horizontal: 6),
    decoration: BoxDecoration(
      color: const Color(0xEB18181B),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: const Color(0x33FFFFFF)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x55000000),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _DefaultToolbarButton(
          label: 'Copy',
          onTap: () => onConfirm(RegionAction.copy),
        ),
        _DefaultToolbarButton(
          label: 'Save',
          onTap: () => onConfirm(RegionAction.save),
        ),
        _DefaultToolbarButton(
          label: 'Done',
          accent: true,
          onTap: () => onConfirm(RegionAction.done),
        ),
        const SizedBox(width: 2),
        _DefaultToolbarButton(label: '×', onTap: onCancel),
      ],
    ),
  );
}

class _DefaultToolbarButton extends StatelessWidget {
  const _DefaultToolbarButton({
    required this.label,
    required this.onTap,
    this.accent = false,
  });

  final String label;
  final bool accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: accent ? const Color(0xFF2563EB) : const Color(0x00000000),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Color(0xFFFFFFFF),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}

class _SelectionPainter extends CustomPainter {
  const _SelectionPainter({this.selection, this.cursor});

  final Rect? selection;
  final Offset? cursor;

  @override
  void paint(Canvas canvas, Size size) {
    final full = Offset.zero & size;
    final scrimPaint = Paint()..color = const Color(0x73000000);

    if (selection == null) {
      canvas.drawRect(full, scrimPaint);
      if (cursor != null) {
        final guide = Paint()
          ..color = const Color(0x99FFFFFF)
          ..strokeWidth = 1;
        canvas.drawLine(
          Offset(0, cursor!.dy),
          Offset(size.width, cursor!.dy),
          guide,
        );
        canvas.drawLine(
          Offset(cursor!.dx, 0),
          Offset(cursor!.dx, size.height),
          guide,
        );
      }
      return;
    }

    final rect = selection!;
    final cutout = Path()
      ..addRect(full)
      ..addRect(rect)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(cutout, scrimPaint);

    // Crisp outer border
    canvas.drawRect(
      rect,
      Paint()
        ..color = const Color(0xFF3B82F6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // 8 resize handles
    final handleFill = Paint()..color = const Color(0xFFFFFFFF);
    final handleStroke = Paint()
      ..color = const Color(0xFF2563EB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final points = [
      rect.topLeft,
      rect.topRight,
      rect.bottomRight,
      rect.bottomLeft,
      Offset(rect.center.dx, rect.top),
      Offset(rect.right, rect.center.dy),
      Offset(rect.center.dx, rect.bottom),
      Offset(rect.left, rect.center.dy),
    ];
    for (final p in points) {
      canvas.drawCircle(p, 4.0, handleFill);
      canvas.drawCircle(p, 4.0, handleStroke);
    }
  }

  @override
  bool shouldRepaint(_SelectionPainter oldDelegate) =>
      oldDelegate.selection != selection || oldDelegate.cursor != cursor;
}
