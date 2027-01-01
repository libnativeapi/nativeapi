import 'dart:io' show Platform;

/// Returns whether the current desktop environment allows applications to
/// programmatically position top-level windows.
///
/// On Linux under Wayland (without `GDK_BACKEND=x11`), applications can neither
/// place top-level windows nor read their coordinates, so floating toolbars
/// fall back to user-initiated dragging.
bool canPlaceFloatingToolbarWindows({
  bool? isLinux,
  Map<String, String>? environment,
}) {
  final linux = isLinux ?? Platform.isLinux;
  if (!linux) return true;
  final env = environment ?? Platform.environment;
  return !(env.containsKey('WAYLAND_DISPLAY') && env['GDK_BACKEND'] != 'x11');
}
