import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nativeapi_flutter/detachable_tabs.dart';

void main() {
  group('TabLayout', () {
    const layout = TabLayout(leadingInset: 78, trailingInset: 8);

    test('tabs share the strip, within their size limits', () {
      // 78 + 8 + 40 leaves 634 for tabs.
      expect(layout.tabExtent(760, 2), TabLayout.maxTabWidth);
      expect(layout.tabExtent(760, 4), closeTo(158.5, 1e-9));
      expect(layout.tabExtent(760, 20), TabLayout.minTabWidth);
    });

    test('a dragged tab takes the index it covers most', () {
      const extent = 100.0;
      expect(layout.indexForLeft(78, extent, 4), 0);
      expect(layout.indexForLeft(78 + 49, extent, 4), 0);
      expect(layout.indexForLeft(78 + 51, extent, 4), 1);
      expect(layout.indexForLeft(78 + 260, extent, 4), 3);
      expect(layout.indexForLeft(-500, extent, 4), 0);
      expect(layout.indexForLeft(5000, extent, 4), 3);
      expect(layout.indexForLeft(300, extent, 1), 0);
    });

    test('a dragged tab stays within the tabs', () {
      const extent = 100.0;
      expect(layout.clampLeft(0, extent, 3), 78);
      expect(layout.clampLeft(1000, extent, 3), 278);
      expect(layout.clampLeft(150, extent, 3), 150);
      expect(layout.clampLeft(150, extent, 1), 78);
    });
  });

  group('DetachableTab', () {
    test('stores arbitrary caller state and provides a unique GlobalKey', () {
      final first = DetachableTab<Map<String, Object>>(
        data: {'id': 1, 'title': 'Docs'},
      );
      final second = DetachableTab<Map<String, Object>>(
        data: {'id': 2, 'title': 'Settings'},
      );

      expect(first.data['title'], 'Docs');
      expect(second.data['id'], 2);
      expect(first.pageKey, isA<GlobalKey>());
      expect(first.pageKey, isNot(same(second.pageKey)));
      expect(first.pageKey.toString(), contains('DetachableTab'));
      expect(first.pageKey.toString(), isNot(contains('Docs')));
    });

    test('preserves an explicitly supplied GlobalKey', () {
      final key = GlobalKey(debugLabel: 'custom-tab');
      final tab = DetachableTab<String>(data: 'custom', pageKey: key);

      expect(tab.pageKey, same(key));
    });

    test('uses an explicit debugLabel when provided', () {
      final tab = DetachableTab<String>(
        data: 'secret-value',
        debugLabel: 'CustomTab',
      );

      expect(tab.pageKey.toString(), contains('CustomTab'));
      expect(tab.pageKey.toString(), isNot(contains('secret-value')));
    });
  });
}
