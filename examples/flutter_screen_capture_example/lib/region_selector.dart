import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:dazzui_host/dazzui_host.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';

enum RegionAction { done, copy, save }

class RegionSelectionSession {
  RegionSelectionSession({
    required this.fullUiImage,
    required this.physicalWidth,
    required this.physicalHeight,
  });

  final ui.Image fullUiImage;
  final int physicalWidth;
  final int physicalHeight;
  bool _disposed = false;

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    fullUiImage.dispose();
  }
}

enum _DragMode { none, create, move, nw, n, ne, e, se, s, sw, w }

/// Full-window frozen-screen overlay for dragging, moving, and resizing a
/// rectangular screenshot region (like macOS Cmd+Shift+4 / Snipaste).
class RegionSelectionOverlay extends StatefulWidget {
  const RegionSelectionOverlay({
    super.key,
    required this.session,
    required this.onConfirm,
    required this.onCancel,
  });

  final RegionSelectionSession session;
  final void Function(Rect normalizedRect, RegionAction action) onConfirm;
  final VoidCallback onCancel;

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
                        _buildToolbar(_selection!),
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

  Widget _buildToolbar(Rect rect) {
    const toolbarWidth = 264.0;
    const toolbarHeight = 40.0;
    final spaceBelow = _viewportSize.height - rect.bottom;
    final top = spaceBelow >= toolbarHeight + 14
        ? rect.bottom + 8
        : (rect.top >= toolbarHeight + 14
              ? rect.top - toolbarHeight - 8
              : math.max(8.0, rect.bottom - toolbarHeight - 8));
    final left = (rect.right - toolbarWidth)
        .clamp(8.0, math.max(8.0, _viewportSize.width - toolbarWidth - 8))
        .toDouble();
    return Positioned(
      left: left,
      top: top,
      child: MouseRegion(
        cursor: SystemMouseCursors.basic,
        child: Container(
          height: toolbarHeight,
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
              _ToolbarButton(
                icon: FluentIcons.copy_24_regular,
                label: 'Copy',
                onTap: () => _confirm(RegionAction.copy),
              ),
              _ToolbarButton(
                icon: FluentIcons.save_24_regular,
                label: 'Save',
                onTap: () => _confirm(RegionAction.save),
              ),
              _ToolbarButton(
                icon: FluentIcons.checkmark_24_regular,
                label: 'Done',
                accent: true,
                onTap: () => _confirm(RegionAction.done),
              ),
              const SizedBox(width: 2),
              _ToolbarButton(
                icon: FluentIcons.dismiss_24_regular,
                onTap: widget.onCancel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.icon,
    required this.onTap,
    this.label,
    this.accent = false,
  });

  final IconData icon;
  final String? label;
  final bool accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: label != null ? 8 : 6,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: accent ? const Color(0xFF2563EB) : const Color(0x00000000),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: const Color(0xFFFFFFFF)),
            if (label != null) ...[
              const SizedBox(width: 4),
              Text(
                label!,
                style: const TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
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
    final handleFill = Paint()..color = Color(0xFFFFFFFF);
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
