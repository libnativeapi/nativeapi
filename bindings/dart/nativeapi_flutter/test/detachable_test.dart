// ignore_for_file: invalid_use_of_internal_member, implementation_imports

import 'package:flutter/src/foundation/_features.dart' show isWindowingEnabled;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nativeapi_flutter/detachable.dart';

void main() {
  isWindowingEnabled = false;

  test('detachable entrypoint exports core types and windowing helpers', () {
    final item = DetachableItem(
      id: 'panel',
      title: 'Panel',
      builder: (_) => const SizedBox.shrink(),
    );

    expect(item.id, 'panel');
    expect(item.title, 'Panel');
    expect(item.minimumFloatingSize, const Size(240, 200));
    expect(item.contentKey, isA<GlobalKey>());

    // Verify public types and windowing.dart re-exports are visible.
    expect(DetachController, isNotNull);
    expect(HostWindow, isNotNull);
    expect(FloatingWindow, isNotNull);
    expect(DetachScope, isNotNull);
    expect(DetachableWindows, isNotNull);
    expect(DockSlot, isNotNull);
    expect(DetachHandle, isNotNull);
    expect(nativeWindowOf, isA<Function>());
  });
}
