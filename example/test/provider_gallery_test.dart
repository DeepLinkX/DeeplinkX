import 'dart:io';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:deeplink_x_example/catalog/travel_providers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('gallery defaults construct every typed action with the selected identity', () {
    expect(providerSpecs.map((s) => s.id), unorderedEquals(providerAssets.keys));
    for (final spec in providerSpecs) {
      final entry = providerCatalog[spec.id]!;
      expect(spec.name, entry.name);
      expect(spec.assetName, providerAssets[spec.id]);
      expect(File(spec.assetName).lengthSync(), greaterThan(100));
      expect(spec.actions.length, entry.actions.length);
      for (final action in spec.actions.skip(1)) {
        final values = ActionValues({
          for (final f in action.fields) f.key: f.key == 'confirmed' ? 'YES' : f.defaultValue,
        });
        final unconfirmed = ActionValues({for (final f in action.fields) f.key: f.defaultValue});
        expect(() => (action.runner as AppActionRunner).build(unconfirmed), throwsArgumentError);
        final target = (action.runner as AppActionRunner).build(values);
        expect((target as CatalogProvider).providerId, spec.id, reason: action.apiLabel);
      }
    }
  });
  test('platform configuration matches the public entries', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    for (final spec in providerSpecs) {
      final entry = providerCatalog[spec.id]!;
      if (entry.androidPackage case final pkg?) {
        expect('android:name="$pkg"'.allMatches(manifest), hasLength(1), reason: spec.id);
      }
      if (entry.iosScheme case final scheme?) {
        expect('<string>$scheme</string>'.allMatches(plist), hasLength(1), reason: spec.id);
      }
    }
  });
}
