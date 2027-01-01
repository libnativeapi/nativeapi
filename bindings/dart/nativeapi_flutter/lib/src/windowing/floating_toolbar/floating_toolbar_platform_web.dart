/// Always `false` on the web, where there are no native desktop windows to
/// position.
bool canPlaceFloatingToolbarWindows({
  bool? isLinux,
  Map<String, String>? environment,
}) => false;
