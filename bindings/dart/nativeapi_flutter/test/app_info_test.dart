import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nativeapi/nativeapi.dart' as native;
import 'package:nativeapi_flutter/nativeapi_flutter.dart';
import 'package:nativeapi_flutter/src/app_info.dart'
    show readBundleVersion, splitRunnerVersion;
import 'package:path/path.dart' as path;

void main() {
  test('the Flutter singleton still implements the native interface', () {
    const native.AppInfo info = AppInfo.instance;
    expect(info, same(AppInfo.instance));
    expect(info, isNot(same(native.AppInfo.instance)));
  });

  group('Windows runner version', () {
    test('prefers the pub build suffix over the fixed numeric resource', () {
      expect(splitRunnerVersion('1.2.3+42', '0'), (
        version: '1.2.3',
        build: '42',
      ));
      expect(splitRunnerVersion('2.0.0-beta.1+ci.108', '0'), (
        version: '2.0.0-beta.1',
        build: 'ci.108',
      ));
    });

    test('keeps independent product and file versions without a suffix', () {
      expect(splitRunnerVersion('3.4.5.6', '97'), (
        version: '3.4.5.6',
        build: '97',
      ));
      expect(splitRunnerVersion('3.1.0', '0'), (version: '3.1.0', build: '0'));
      expect(splitRunnerVersion(null, null), (version: null, build: null));
    });
  });

  group('Linux runner bundle', () {
    late Directory dir;
    late String executable;
    late File asset;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('nativeapi_app_info_');
      executable = path.join(dir.path, 'runner');
      asset = File(
        path.join(dir.path, 'data', 'flutter_assets', 'version.json'),
      );
      asset.parent.createSync(recursive: true);
    });

    tearDown(() => dir.deleteSync(recursive: true));

    test('reads only the packaged version and build next to the runner', () {
      asset.writeAsStringSync(
        jsonEncode({
          'app_name': 'Not the display name',
          'package_name': 'not_the_identifier',
          'version': '2.0.0-beta.1',
          'build_number': '007',
        }),
      );
      expect(readBundleVersion(executable), (
        version: '2.0.0-beta.1',
        build: '007',
      ));
    });

    test('splits a combined version if there is no separate build field', () {
      asset.writeAsStringSync('{"version":"1.2.3+57"}');
      expect(readBundleVersion(executable), (version: '1.2.3', build: '57'));
    });

    test('allows a version without a build', () {
      asset.writeAsStringSync('{"version":"1.0.0"}');
      expect(readBundleVersion(executable), (version: '1.0.0', build: ''));
    });

    test(
      'missing, invalid or oversized metadata leaves native values alone',
      () {
        expect(readBundleVersion(executable), isNull);
        for (final value in [
          '{"version":"1.2.3","build_number":"54",',
          '[]',
          '{"version":1}',
          '{"version":"1.2.3","build_number":{}}',
          '{"version":""}',
          '{"version":"1.2.3","extra":"${'x' * 65536}"}',
        ]) {
          asset.writeAsStringSync(value);
          expect(readBundleVersion(executable), isNull);
        }
        asset.writeAsBytesSync([0xff]);
        expect(readBundleVersion(executable), isNull);
      },
    );
  });
}
