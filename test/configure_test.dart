import 'dart:io';

import 'package:deeplink_x/catalog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xml/xml.dart';

import '../bin/configure.dart' as configure;

void main() {
  late Directory directory;
  late File plist;
  late File manifest;
  late List<String> arguments;
  setUp(() {
    directory = Directory.systemTemp.createTempSync('deeplink-x-configure-');
    plist = File('${directory.path}/Info.plist')..writeAsStringSync('<plist><dict><!-- keep --></dict></plist>');
    manifest = File('${directory.path}/AndroidManifest.xml')
      ..writeAsStringSync(
        '<manifest xmlns:a="http://schemas.android.com/apk/res/android"><queries><package a:name="com.whatsapp"/></queries></manifest>',
      );
    arguments = [
      '--apps',
      'whatsapp,naver_map',
      '--stores',
      'play_store,ios_app_store',
      '--ios-plist',
      plist.path,
      '--android-manifest',
      manifest.path,
    ];
  });
  tearDown(() {
    exitCode = 0;
    directory.deleteSync(recursive: true);
  });
  test('merges across namespace aliases, preserves comments and is idempotent', () {
    expect(providerCatalog.length, 49);
    configure.main(arguments);
    final first = plist.readAsStringSync();
    final second = manifest.readAsStringSync();
    expect(first, contains('<!-- keep -->'));
    expect(first, contains('itms-apps'));
    final doc = XmlDocument.parse(second);
    final packages = doc
        .findAllElements('package')
        .map((e) => e.getAttribute('name', namespaceUri: 'http://schemas.android.com/apk/res/android'));
    expect(packages.where((s) => s == 'com.whatsapp'), hasLength(1));
    expect(packages, contains('com.android.vending'));
    configure.main(arguments);
    expect(plist.readAsStringSync(), first);
    expect(manifest.readAsStringSync(), second);
  });
  test('dry run and invalid second file leave original plist intact', () {
    final original = plist.readAsStringSync();
    configure.main([...arguments, '--dry-run']);
    expect(plist.readAsStringSync(), original);
    manifest.writeAsStringSync('<malformed>');
    configure.main(arguments);
    expect(exitCode, 1);
    expect(plist.readAsStringSync(), original);
  });
  for (final count in [45, 46, 50, 51]) {
    test('reports the merged $count scheme boundary', () async {
      final values = List.generate(count - 1, (i) => '<string>old$i</string>').join();
      plist.writeAsStringSync(
        '<plist><dict><key>LSApplicationQueriesSchemes</key><array>$values</array></dict></plist>',
      );
      final original = plist.readAsStringSync();
      final result = await Process.run(
        Platform.environment['FLUTTER_ROOT'] == null
            ? 'dart'
            : '${Platform.environment['FLUTTER_ROOT']}/bin/cache/dart-sdk/bin/dart',
        [
          '--packages=.dart_tool/package_config.json',
          'bin/configure.dart',
          '--apps',
          'whatsapp',
          '--dry-run',
          '--ios-plist',
          plist.path,
          '--android-manifest',
          manifest.path,
        ],
      );
      expect(result.stdout, contains('Merged iOS schemes: $count / 50'));
      expect(result.stderr.toString().contains('Warning:'), count > 45 && count <= 50);
      expect(result.exitCode, count > 50 ? 1 : 0);
      expect(plist.readAsStringSync(), original);
    });
  }
  test('restricted VIEW query does not hide a missing general scheme query', () {
    manifest.writeAsStringSync(
      '<manifest xmlns:a="http://schemas.android.com/apk/res/android"><queries> '
      '<intent><action a:name="android.intent.action.VIEW"/><data a:scheme="https" a:host="one.example"/></intent> '
      '</queries></manifest>',
    );
    configure.main(arguments);
    final xml = XmlDocument.parse(manifest.readAsStringSync());
    expect(
      xml
          .findAllElements('data')
          .where(
            (e) => e.getAttribute('scheme', namespaceUri: 'http://schemas.android.com/apk/res/android') == 'https',
          ),
      hasLength(2),
    );
  });
  test('unknown provider and wrong group leave both files intact', () {
    final original = plist.readAsStringSync();
    for (final id in ['unknown_id', 'play_store']) {
      configure.main(['--apps', id, '--ios-plist', plist.path, '--android-manifest', manifest.path]);
      expect(exitCode, 1);
      expect(plist.readAsStringSync(), original);
      exitCode = 0;
    }
  });
  test('rejects more than 50 merged schemes before updating either file', () {
    plist.writeAsStringSync(
      '<plist><dict><key>LSApplicationQueriesSchemes</key><array>${List.generate(50, (i) => '<string>existing$i</string>').join()}</array></dict></plist>',
    );
    final original = manifest.readAsStringSync();
    configure.main(arguments);
    expect(exitCode, 1);
    expect(manifest.readAsStringSync(), original);
    expect(plist.readAsStringSync(), isNot(contains('whatsapp')));
  });
}
