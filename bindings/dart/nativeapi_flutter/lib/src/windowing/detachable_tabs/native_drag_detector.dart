import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// Starts a native drag once the pointer moves, and then ends the pointer on
/// the Flutter side: the native session owns the rest of the gesture, and the
/// widget that saw the press may move to another window, which never sees
/// the release.
class NativeDragDetector extends StatefulWidget {
  const NativeDragDetector({
    super.key,
    required this.onDragStart,
    required this.child,
  });

  /// Called with the pointer position relative to the view. Returns whether a
  /// native drag started.
  final bool Function(Offset pointerInView) onDragStart;
  final Widget child;

  @override
  State<NativeDragDetector> createState() => _NativeDragDetectorState();
}

class _NativeDragDetectorState extends State<NativeDragDetector> {
  int? _pointer;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (event) => _pointer = event.pointer,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        dragStartBehavior: DragStartBehavior.down,
        onPanStart: (details) {
          final pointer = _pointer;
          if (widget.onDragStart(details.globalPosition) && pointer != null) {
            GestureBinding.instance.cancelPointer(pointer);
          }
        },
        child: widget.child,
      ),
    );
  }
}
