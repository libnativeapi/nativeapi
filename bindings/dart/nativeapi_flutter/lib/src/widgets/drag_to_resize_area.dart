import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:nativeapi/nativeapi.dart' as nativeapi show Size;
import 'package:nativeapi/nativeapi.dart'
    hide
        Brightness,
        Color,
        Display,
        EdgeInsets,
        Image,
        ModifierKey,
        ShortcutManager,
        Size,
        TextField,
        View;

/// Adds native resize handles over the edges and corners of [child].
///
/// The child determines the size of the area. The center and disabled handles
/// allow pointer events to reach the child. Native platform support determines
/// whether resizing is available. Double-tapping the top or bottom edge toggles
/// vertical maximization where supported (Windows). On Flutter Web, [child] is
/// returned unchanged without native resize handles.
class DragToResizeArea extends StatelessWidget {
  /// Creates a [DragToResizeArea] overlaying native resize handles around
  /// [child].
  ///
  /// [resizeEdgeSize] must be finite and non-negative. Pass [window] explicitly
  /// in multi-window apps so resize gestures always target the right window.
  const DragToResizeArea({
    super.key,
    required this.child,
    this.window,
    this.resizeEdgeSize = 8,
    this.resizeEdgeColor = const Color(0x00000000),
    this.resizeEdgeMargin = EdgeInsets.zero,
    this.enableResizeEdges,
  }) : assert(resizeEdgeSize >= 0 && resizeEdgeSize < double.infinity);

  /// The window content wrapped by the resize handles.
  final Widget child;

  /// The target window. When omitted, resolves [WindowManager.getCurrent] on
  /// each interaction.
  final Window? window;

  /// Thickness of the handles, in logical pixels.
  final double resizeEdgeSize;

  /// Optional visible color for the handles, useful for debugging.
  final Color resizeEdgeColor;

  /// Insets between the child's bounds and the resize handles.
  final EdgeInsets resizeEdgeMargin;

  /// Enabled edges and corners. Null enables all; an empty list disables all.
  final List<ResizeEdge>? enableResizeEdges;

  static const _edges = <ResizeEdge>[
    ResizeEdge.topLeft,
    ResizeEdge.top,
    ResizeEdge.topRight,
    ResizeEdge.left,
    ResizeEdge.right,
    ResizeEdge.bottomLeft,
    ResizeEdge.bottom,
    ResizeEdge.bottomRight,
  ];

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return child;
    }
    return Stack(
      children: [
        child,
        Positioned.fill(
          child: Padding(
            padding: resizeEdgeMargin,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;
                if (!w.isFinite || !h.isFinite) {
                  return const SizedBox.shrink();
                }
                final areaSize = nativeapi.Size(width: w, height: h);
                final regions = <ResizeEdge, Rect>{
                  for (final edge in _edges)
                    if (enableResizeEdges?.contains(edge) ?? true)
                      edge: _handleRect(areaSize, edge),
                };
                return Stack(
                  children: [
                    for (final entry in regions.entries)
                      Positioned.fromRect(
                        rect: entry.value,
                        child: MouseRegion(
                          cursor: _cursorFor(entry.key),
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            // A mouse-only strip: otherwise every handle is
                            // an unnamed accessibility node with scroll
                            // actions, read as an empty item.
                            excludeFromSemantics: true,
                            onDoubleTap:
                                entry.key == ResizeEdge.top ||
                                    entry.key == ResizeEdge.bottom
                                ? () {
                                    final target =
                                        window ??
                                        WindowManager.instance.getCurrent();
                                    if (target == null) return;
                                    target.setMaximizedVertically(
                                      !target.isMaximizedVertically,
                                    );
                                  }
                                : null,
                            onPanStart: (_) {
                              (window ?? WindowManager.instance.getCurrent())
                                  ?.startResizing(entry.key);
                            },
                            child: ColoredBox(color: resizeEdgeColor),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Rect _handleRect(nativeapi.Size areaSize, ResizeEdge edge) {
    final bounds = WindowDragSession.getResizeHandleBounds(
      areaSize,
      resizeEdgeSize,
      edge,
    );
    return Rect.fromLTWH(bounds.x, bounds.y, bounds.width, bounds.height);
  }

  MouseCursor _cursorFor(ResizeEdge edge) => switch (edge) {
    ResizeEdge.top => SystemMouseCursors.resizeUp,
    ResizeEdge.bottom => SystemMouseCursors.resizeDown,
    ResizeEdge.left => SystemMouseCursors.resizeLeft,
    ResizeEdge.right => SystemMouseCursors.resizeRight,
    ResizeEdge.topLeft => SystemMouseCursors.resizeUpLeft,
    ResizeEdge.topRight => SystemMouseCursors.resizeUpRight,
    ResizeEdge.bottomLeft => SystemMouseCursors.resizeDownLeft,
    ResizeEdge.bottomRight => SystemMouseCursors.resizeDownRight,
  };
}
