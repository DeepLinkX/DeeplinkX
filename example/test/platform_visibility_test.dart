import 'dart:io';

import 'package:deeplink_x/catalog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xml/xml.dart';

const _android = 'http://schemas.android.com/apk/res/android';

void main() {
  final providers = providerCatalog.values;

  test('Android queries target exactly the catalog packages and VIEW schemes', () {
    final manifest = XmlDocument.parse(File('android/app/src/main/AndroidManifest.xml').readAsStringSync());
    final queries = manifest.rootElement.findElements('queries').single;
    final packages = queries.findElements('package').map((e) => e.getAttribute('name', namespaceUri: _android));
    expect(packages, unorderedEquals(providers.map((p) => p.androidPackage).nonNulls.toSet()));
    expect(manifest.toXmlString(), isNot(contains('android.permission.QUERY_ALL_PACKAGES')));

    final schemes = queries.findElements('intent').map((intent) {
      final action = intent.findElements('action').single;
      expect(action.getAttribute('name', namespaceUri: _android), 'android.intent.action.VIEW');
      final data = intent.findElements('data').single;
      expect(data.attributes, hasLength(1));
      return data.getAttribute('scheme', namespaceUri: _android);
    });
    expect(schemes, unorderedEquals({'https', ...providers.expand((p) => p.intentSchemes)}));
  });

  test('iOS profiles match the catalog and share only store queries', () {
    final runner = File('ios/Runner/Info.plist').readAsStringSync();
    Set<String> schemesFor(ProviderCategory category) =>
        providers.where((p) => p.category == category).map((p) => p.iosScheme).nonNulls.toSet();
    final stores = schemesFor(ProviderCategory.store);

    Set<String> readProfile(String name) {
      final source = File('ios/profiles/$name.plist').readAsStringSync();
      if (name == 'social') {
        expect(source, runner);
      }
      final dict = XmlDocument.parse(source).rootElement.findElements('dict').single;
      final fields = dict.childElements.toList();
      final key = fields.singleWhere((e) => e.name.local == 'key' && e.innerText == 'LSApplicationQueriesSchemes');
      final array = fields[fields.indexOf(key) + 1];
      expect(array.name.local, 'array');
      expect(array.childElements, hasLength(lessThanOrEqualTo(25)), reason: name);
      final schemes = <String>{};
      for (final element in array.childElements) {
        expect(element.name.local, 'string');
        expect(schemes.add(element.innerText.toLowerCase()), isTrue, reason: '$name duplicates ${element.innerText}');
      }
      expect(schemes, containsAll(stores), reason: name);
      return schemes.difference(stores);
    }

    expect(readProfile('social'), schemesFor(ProviderCategory.social));
    expect(readProfile('mail'), isEmpty);
    final maps = readProfile('maps');
    final extra = readProfile('maps-extra');
    expect(maps.intersection(extra), isEmpty);
    expect(maps.union(extra), schemesFor(ProviderCategory.navigation));
  });
}
