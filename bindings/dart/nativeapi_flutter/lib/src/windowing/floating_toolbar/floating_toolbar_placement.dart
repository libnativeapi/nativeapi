import 'dart:math' as math;
import 'dart:ui' show Offset, Rect, Size;

/// Computes the top-left position for a floating toolbar centered above
/// [parentBounds] with a vertical [gap].
///
/// When [clampBounds] is provided (typically the display work area), the
/// resulting position is clamped so the toolbar stays within [clampBounds].
/// If the toolbar is larger than [clampBounds] along an axis, it aligns to the
/// leading edge of [clampBounds] on that axis.
Offset computeFloatingToolbarPosition({
  required Rect parentBounds,
  required Size toolbarSize,
  double gap = 10,
  Rect? clampBounds,
}) {
  var dx = parentBounds.left + (parentBounds.width - toolbarSize.width) / 2;
  var dy = parentBounds.top - toolbarSize.height - gap;

  if (clampBounds != null) {
    final maxX = math.max(
      clampBounds.left,
      clampBounds.right - toolbarSize.width,
    );
    final maxY = math.max(
      clampBounds.top,
      clampBounds.bottom - toolbarSize.height,
    );
    dx = dx.clamp(clampBounds.left, maxX).toDouble();
    dy = dy.clamp(clampBounds.top, maxY).toDouble();
  }

  return Offset(dx, dy);
}
