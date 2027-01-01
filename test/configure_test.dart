import 'dart:io';

import 'package:deeplink_x/catalog.dart';
import 'package:deeplink_x/src/configure.dart' as cli;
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
  for (final (sdk, count, limit) in [
    (null, 25, 25),
    (null, 26, 25),
    (14, 26, 25),
    (15, 50, 50),
    (26, 45, 50),
    (26, 46, 50),
    (26, 50, 50),
    (26, 51, 50),
    (27, 20, 25),
    (27, 21, 25),
    (27, 25, 25),
    (27, 26, 25),
    (28, 26, 25),
  ]) {
    final options = [
      if (sdk != null) ...['--ios-sdk-major', sdk.toString()],
    ];
    test('reports the merged $count scheme boundary for SDK $sdk', () async {
      final values = List.generate(count - 1, (i) => '<string>old$i</string>').join();
      plist.writeAsStringSync(
        '<plist><dict><key>LSApplicationQueriesSchemes</key><array>$values</array></dict></plist>',
      );
      final original = plist.readAsStringSync();
      configure.main([
        ...options,
        '--apps',
        'whatsapp',
        '--dry-run',
        '--ios-plist',
        plist.path,
        '--android-manifest',
        manifest.path,
      ]);
      expect(exitCode, count > limit ? 1 : 0);
      final result = await Process.run(
        Platform.environment['FLUTTER_ROOT'] == null
            ? 'dart'
            : '${Platform.environment['FLUTTER_ROOT']}/bin/cache/dart-sdk/bin/dart',
        [
          '--packages=.dart_tool/package_config.json',
          'bin/configure.dart',
          ...options,
          '--apps',
          'whatsapp',
          '--dry-run',
          '--ios-plist',
          plist.path,
          '--android-manifest',
          manifest.path,
        ],
      );
      expect(result.stdout, contains('Merged iOS schemes: $count / $limit'));
      expect(result.stderr.toString().contains('Warning:'), count > limit - 5 && count <= limit);
      expect(result.exitCode, count > limit ? 1 : 0);
      expect(plist.readAsStringSync(), original);
    });
  }

  test('counts existing scheme identities once without deleting client entries', () {
    final values = List.generate(21, (i) => '<string>old$i</string>').join();
    plist.writeAsStringSync(
      '<plist><dict><key>LSApplicationQueriesSchemes</key><array>$values<string>WHATSAPP</string><string>whatsapp</string></array></dict></plist>',
    );
    configure.main([...arguments, '--apps', 'whatsapp,naver_map', '--stores', 'ios_app_store']);
    expect(exitCode, 0);
    final entries = XmlDocument.parse(plist.readAsStringSync()).findAllElements('string').map((e) => e.innerText);
    expect(entries, hasLength(25));
    expect(entries, containsAll(['WHATSAPP', 'whatsapp', 'nmap', 'itms-apps']));
  });

  test('refuses a 26th plist entry even if caller duplicates reduce the unique count', () {
    final values = List.generate(22, (i) => '<string>old$i</string>').join();
    final content =
        '<plist><dict><key>LSApplicationQueriesSchemes</key><array>$values'
        '<string>WHATSAPP</string><string>whatsapp</string></array></dict></plist>';
    plist.writeAsStringSync(content);
    final before = manifest.readAsStringSync();
    configure.main(arguments);
    expect(exitCode, 1);
    expect(plist.readAsStringSync(), content);
    expect(manifest.readAsStringSync(), before);
  });

  test('invalid SDK cannot partially write files', () {
    configure.main([...arguments, '--ios-sdk-major', 'invalid']);
    expect(exitCode, 1);
    expect(plist.readAsStringSync(), contains('<!-- keep -->'));
  });
  test('rejects a real merge over budget without writing Android queries', () {
    final before = manifest.readAsStringSync();
    final values = List.generate(25, (i) => '<string>old$i</string>').join();
    final content = '<plist><dict><key>LSApplicationQueriesSchemes</key><array>$values</array></dict></plist>';
    plist.writeAsStringSync(content);
    configure.main([...arguments, '--ios-sdk-major', '27']);
    expect(exitCode, 1);
    expect(plist.readAsStringSync(), content);
    expect(manifest.readAsStringSync(), before);
  });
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

  test('help, positional arguments and empty selections leave both files alone', () {
    configure.main(['--help']);
    expect(exitCode, 0);
    configure.main([...arguments, 'extra']);
    expect(exitCode, 1);
    exitCode = 0;
    configure.main([]);
    expect(exitCode, 1);
  });

  test('rejects ambiguous plist structures before any writes', () {
    final original = manifest.readAsStringSync();
    for (final data in [
      '<plist><array/></plist>',
      '<plist><dict/><dict/></plist>',
      '<plist>oops<dict/></plist>',
      '<plist><dict><![CDATA[oops]]></dict></plist>',
      '<plist><dict><key>LSApplicationQueriesSchemes</key><array>oops</array></dict></plist>',
      '<plist><dict><key>Dangling</key></dict></plist>',
      '<plist><dict><key>A</key><true/><key>A</key><false/></dict></plist>',
      '<plist><dict><key>LSApplicationQueriesSchemes</key><string>oops</string></dict></plist>',
      '<plist><dict><key>LSApplicationQueriesSchemes</key><array><integer>1</integer></array></dict></plist>',
      '<plist><dict><key>LSApplicationQueriesSchemes</key><array><string/></array></dict></plist>',
    ]) {
      exitCode = 0;
      plist.writeAsStringSync(data);
      configure.main(arguments);
      expect(exitCode, 1, reason: data);
      expect(plist.readAsStringSync(), data);
      expect(manifest.readAsStringSync(), original);
    }
  });

  test('merges an existing array and respects scoped Android namespaces', () {
    plist.writeAsStringSync(
      '<plist><dict><key>A</key><true/><key>LSApplicationQueriesSchemes</key><array><string>old</string></array></dict></plist>',
    );
    const uri = 'http://schemas.android.com/apk/res/android';
    for (final xml in [
      '<manifest/>',
      '<manifest xmlns:android="$uri"><queries xmlns:android="urn:other" /></manifest>',
      '<manifest><queries xmlns:alt="$uri" /></manifest>',
    ]) {
      manifest.writeAsStringSync(xml);
      configure.main(arguments);
      expect(exitCode, 0);
      expect(plist.readAsStringSync(), contains('<string>old</string>'));
      final updated = manifest.readAsStringSync();
      final doc = XmlDocument.parse(updated);
      expect(
        doc.findAllElements('package').map((e) => e.getAttribute('name', namespaceUri: uri)),
        contains('com.whatsapp'),
      );
      configure.main(arguments);
      expect(manifest.readAsStringSync(), updated);
    }
    manifest.writeAsStringSync('<wrong/>');
    configure.main(arguments);
    expect(exitCode, 1);
  });

  test('a failed second rename restores the first file and removes temporary files', () {
    final ios = plist.readAsBytesSync();
    final android = manifest.readAsBytesSync();
    var writes = 0;
    cli.configure(
      arguments,
      replaceFile: (staged, target) {
        if (++writes == 2) {
          throw const FileSystemException('Second file unavailable');
        }
        staged.renameSync(target.path);
      },
    );
    expect(exitCode, 1);
    expect(writes, 2);
    expect(plist.readAsBytesSync(), ios);
    expect(manifest.readAsBytesSync(), android);
    expect(directory.listSync(), hasLength(2));
  });

  test('a blocked rollback leaves the original available for recovery', () {
    final ios = plist.readAsBytesSync();
    final android = manifest.readAsBytesSync();
    cli.configure(
      arguments,
      replaceFile: (staged, target) {
        if (target.path == manifest.resolveSymbolicLinksSync()) {
          plist.deleteSync();
          Directory(plist.path).createSync();
          throw const FileSystemException('Second file unavailable');
        }
        staged.renameSync(target.path);
      },
    );
    expect(exitCode, 1);
    final backup = directory
        .listSync(recursive: true)
        .whereType<File>()
        .singleWhere(
          (file) => file.uri.pathSegments.last == 'original',
        );
    expect(backup.readAsBytesSync(), ios);
    expect(manifest.readAsBytesSync(), android);
  });
}
