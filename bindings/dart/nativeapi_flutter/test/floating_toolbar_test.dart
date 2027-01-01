import 'dart:ui' show Color, Offset, Rect, Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:nativeapi/nativeapi.dart' as na;
import 'package:nativeapi_flutter/floating_toolbar.dart';

class _FakeWindow implements na.Window {
  _FakeWindow({
    required this.id,
    this.bounds = const na.Rectangle(x: 0, y: 0, width: 100, height: 50),
    this.setParentResult = true,
  });

  @override
  final int id;

  @override
  na.Rectangle bounds;

  bool setParentResult;

  final List<na.Window?> setParentCalls = [];
  final List<na.Point> positionCalls = [];
  int showInactiveCalls = 0;
  int hideCalls = 0;
  int startDraggingCalls = 0;
  int configureCalls = 0;

  @override
  bool setParentWindow(na.Window? parent) {
    setParentCalls.add(parent);
    return setParentResult;
  }

  @override
  set position(na.Point value) {
    positionCalls.add(value);
  }

  @override
  void showInactive() {
    showInactiveCalls++;
  }

  @override
  void hide() {
    hideCalls++;
  }

  @override
  void startDragging() {
    startDraggingCalls++;
  }

  @override
  set titleBarStyle(na.TitleBarStyle value) {
    configureCalls++;
  }

  @override
  set backgroundColor(na.Color value) {
    configureCalls++;
  }

  @override
  set hasShadow(bool value) {
    configureCalls++;
  }

  @override
  set isResizable(bool value) {
    configureCalls++;
  }

  @override
  set isMovable(bool value) {
    configureCalls++;
  }

  @override
  set isVisibleInTaskbar(bool value) {
    configureCalls++;
  }

  @override
  set contentSize(na.Size value) {
    configureCalls++;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('computeFloatingToolbarPosition', () {
    test('centers toolbar above parent with default gap', () {
      final position = computeFloatingToolbarPosition(
        parentBounds: const Rect.fromLTWH(200, 150, 720, 520),
        toolbarSize: const Size(380, 64),
      );

      expect(position, const Offset(370, 76));
    });

    test('respects custom gap', () {
      final position = computeFloatingToolbarPosition(
        parentBounds: const Rect.fromLTWH(100, 200, 400, 300),
        toolbarSize: const Size(200, 50),
        gap: 24,
      );

      expect(position, const Offset(200, 126));
    });

    test('clamps to work area when parent is near screen edges', () {
      const workArea = Rect.fromLTWH(0, 25, 1440, 875);

      // Too high (above top of workArea)
      final topClamped = computeFloatingToolbarPosition(
        parentBounds: const Rect.fromLTWH(400, 40, 600, 400),
        toolbarSize: const Size(380, 64),
        gap: 10,
        clampBounds: workArea,
      );
      expect(topClamped, const Offset(510, 25));

      // Too far left
      final leftClamped = computeFloatingToolbarPosition(
        parentBounds: const Rect.fromLTWH(-100, 300, 200, 400),
        toolbarSize: const Size(380, 64),
        gap: 10,
        clampBounds: workArea,
      );
      expect(leftClamped, const Offset(0, 226));

      // Too far right
      final rightClamped = computeFloatingToolbarPosition(
        parentBounds: const Rect.fromLTWH(1300, 300, 200, 400),
        toolbarSize: const Size(380, 64),
        gap: 10,
        clampBounds: workArea,
      );
      expect(rightClamped, const Offset(1060, 226));
    });

    test('aligns to leading edge when toolbar exceeds clamp bounds', () {
      final position = computeFloatingToolbarPosition(
        parentBounds: const Rect.fromLTWH(50, 50, 100, 100),
        toolbarSize: const Size(400, 120),
        clampBounds: const Rect.fromLTWH(10, 20, 200, 80),
      );

      expect(position, const Offset(10, 20));
    });
  });

  group('canPlaceFloatingToolbarWindows', () {
    test('returns true on non-Linux platforms regardless of environment', () {
      expect(
        canPlaceFloatingToolbarWindows(
          isLinux: false,
          environment: const {'WAYLAND_DISPLAY': 'wayland-0'},
        ),
        isTrue,
      );
    });

    test('returns false on Linux Wayland without X11 backend override', () {
      expect(
        canPlaceFloatingToolbarWindows(
          isLinux: true,
          environment: const {'WAYLAND_DISPLAY': 'wayland-0'},
        ),
        isFalse,
      );
    });

    test('returns true on Linux when GDK_BACKEND is x11', () {
      expect(
        canPlaceFloatingToolbarWindows(
          isLinux: true,
          environment: const {
            'WAYLAND_DISPLAY': 'wayland-0',
            'GDK_BACKEND': 'x11',
          },
        ),
        isTrue,
      );
    });

    test('returns true on Linux X11 without WAYLAND_DISPLAY', () {
      expect(
        canPlaceFloatingToolbarWindows(
          isLinux: true,
          environment: const {'DISPLAY': ':0'},
        ),
        isTrue,
      );
    });
  });

  group('FloatingToolbarConfig', () {
    test('provides frameless transparent defaults', () {
      const config = FloatingToolbarConfig();

      expect(config.contentSize, isNull);
      expect(config.gap, 10);
      expect(config.clampToWorkArea, isTrue);
      expect(config.titleBarStyle, na.TitleBarStyle.hidden);
      expect(config.backgroundColor, const Color(0x00000000));
      expect(config.hasShadow, isFalse);
      expect(config.isResizable, isFalse);
      expect(config.isMovable, isFalse);
      expect(config.isVisibleInTaskbar, isFalse);
    });
  });

  group('FloatingToolbarController', () {
    test('handles null native windows safely without throwing', () {
      final controller = FloatingToolbarController(
        parentWindow: () => null,
        toolbarWindow: () => null,
        canPlaceWindows: false,
      );

      expect(controller.isAttached, isFalse);
      expect(controller.isVisible, isTrue);
      expect(controller.canPlaceWindows, isFalse);

      expect(controller.attach(), isFalse);
      controller.configure();
      controller.reposition();
      controller.hide();
      controller.show();
      controller.startDragging();
      controller.detach();
      controller.dispose();

      expect(controller.isDisposed, isTrue);
    });

    test('attach rejects absent or identical parent and toolbar', () {
      final parent = _FakeWindow(id: 1);
      final toolbar = _FakeWindow(id: 2);
      final sameIdAsParent = _FakeWindow(id: 1);

      final missingParent = FloatingToolbarController(
        parentWindow: () => null,
        toolbarWindow: () => toolbar,
        canPlaceWindows: false,
      );
      expect(missingParent.attach(), isFalse);
      expect(missingParent.isAttached, isFalse);
      expect(toolbar.setParentCalls, isEmpty);
      missingParent.dispose();
      expect(toolbar.setParentCalls, isEmpty);

      final missingToolbar = FloatingToolbarController(
        parentWindow: () => parent,
        toolbarWindow: () => null,
        canPlaceWindows: false,
      );
      expect(missingToolbar.attach(), isFalse);
      expect(missingToolbar.isAttached, isFalse);
      missingToolbar.dispose();

      final identicalObject = FloatingToolbarController(
        parentWindow: () => parent,
        toolbarWindow: () => parent,
        canPlaceWindows: false,
      );
      expect(identicalObject.attach(), isFalse);
      expect(identicalObject.isAttached, isFalse);
      expect(parent.setParentCalls, isEmpty);
      identicalObject.dispose();
      expect(parent.setParentCalls, isEmpty);

      final sameId = FloatingToolbarController(
        parentWindow: () => parent,
        toolbarWindow: () => sameIdAsParent,
        canPlaceWindows: false,
      );
      expect(sameId.attach(), isFalse);
      expect(sameId.isAttached, isFalse);
      expect(sameIdAsParent.setParentCalls, isEmpty);
      sameId.dispose();
      expect(sameIdAsParent.setParentCalls, isEmpty);
    });

    test(
      'dispose never calls setParentWindow if never successfully attached',
      () {
        final parent = _FakeWindow(id: 1);
        final toolbar = _FakeWindow(id: 2, setParentResult: false);

        final neverAttached = FloatingToolbarController(
          parentWindow: () => parent,
          toolbarWindow: () => toolbar,
          canPlaceWindows: false,
        );
        neverAttached.dispose();
        expect(toolbar.setParentCalls, isEmpty);

        final failedAttach = FloatingToolbarController(
          parentWindow: () => parent,
          toolbarWindow: () => toolbar,
          canPlaceWindows: false,
        );
        expect(failedAttach.attach(), isFalse);
        expect(failedAttach.isAttached, isFalse);
        expect(toolbar.setParentCalls, [parent]);
        failedAttach.dispose();
        expect(toolbar.setParentCalls, [parent]);
      },
    );

    test(
      'dispose detaches only owned toolbar when resolver changes',
      () {
        final parent = _FakeWindow(id: 1);
        final ownedToolbar = _FakeWindow(id: 2);
        final otherToolbar = _FakeWindow(id: 3);
        na.Window? currentToolbar = ownedToolbar;

        final controller = FloatingToolbarController(
          parentWindow: () => parent,
          toolbarWindow: () => currentToolbar,
          canPlaceWindows: false,
        );

        expect(controller.attach(), isTrue);
        expect(controller.isAttached, isTrue);
        expect(ownedToolbar.setParentCalls, [parent]);

        currentToolbar = otherToolbar;
        controller.dispose();

        expect(ownedToolbar.setParentCalls, [parent, null]);
        expect(otherToolbar.setParentCalls, isEmpty);
      },
    );

    test('preserves custom workAreaResolver when repositioning', () {
      final parent = _FakeWindow(
        id: 1,
        bounds: const na.Rectangle(x: 400, y: 40, width: 600, height: 400),
      );
      final toolbar = _FakeWindow(
        id: 2,
        bounds: const na.Rectangle(x: 0, y: 0, width: 380, height: 64),
      );
      var resolverCalls = 0;

      final controller = FloatingToolbarController(
        parentWindow: () => parent,
        toolbarWindow: () => toolbar,
        workAreaResolver: () {
          resolverCalls++;
          return const Rect.fromLTWH(0, 25, 1440, 875);
        },
        canPlaceWindows: true,
      );

      controller.reposition();
      expect(resolverCalls, 1);
      expect(toolbar.positionCalls.length, 1);
      expect(toolbar.positionCalls.single.x, 510);
      expect(toolbar.positionCalls.single.y, 25);

      controller.dispose();
    });

    test('avoids window calls after dispose', () {
      final parent = _FakeWindow(id: 1);
      final toolbar = _FakeWindow(id: 2);
      var parentReads = 0;
      var toolbarReads = 0;

      final controller = FloatingToolbarController(
        parentWindow: () {
          parentReads++;
          return parent;
        },
        toolbarWindow: () {
          toolbarReads++;
          return toolbar;
        },
        workAreaResolver: () => const Rect.fromLTWH(0, 0, 1920, 1080),
        canPlaceWindows: true,
      );

      controller.dispose();
      expect(controller.isDisposed, isTrue);

      expect(controller.initialize(), isFalse);
      controller.configure();
      expect(controller.attach(), isFalse);
      controller.detach();
      controller.reposition();
      controller.setVisible(true);
      controller.show();
      controller.hide();
      controller.startDragging();
      controller.startListening();
      controller.stopListening();
      controller.dispose();

      expect(parentReads, 0);
      expect(toolbarReads, 0);
      expect(toolbar.setParentCalls, isEmpty);
      expect(toolbar.positionCalls, isEmpty);
      expect(toolbar.showInactiveCalls, 0);
      expect(toolbar.hideCalls, 0);
      expect(toolbar.startDraggingCalls, 0);
      expect(toolbar.configureCalls, 0);
    });
  });
}
