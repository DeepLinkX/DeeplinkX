import 'dart:io';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:deeplink_x_example/catalog/stores_providers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the Galaxy rating control targets the chosen package separately', () {
    final store = providerSpecs.singleWhere((s) => s.id == 'galaxy_store');
    final rating = store.actions.singleWhere((a) => a.apiLabel == 'GalaxyStore.rateApp(packageName)');
    final action = (rating.runner as AppActionRunner).build(
      const ActionValues({'packageName': 'org.example.app'}),
    ) as ProviderDestination;
    expect(action.nativeLinks[PlatformType.android], Uri.parse('samsungapps://AppRating/org.example.app'));
    expect(action, isNot(isA<StoreOpenAppPageAction>()));
  });
  test('gallery defaults construct every typed action with the selected identity', () {
    expect(providerSpecs.map((s) => s.id), unorderedEquals(providerAssets.keys));
    for (final spec in providerSpecs) {
      final entry = providerCatalog[spec.id]!;
      expect(spec.name, entry.name);
      expect(spec.assetName, providerAssets[spec.id]);
      expect(File(spec.assetName).lengthSync(), greaterThan(100));
      expect(spec.actions.length, entry.actions.length);
      for (final action in spec.actions.skip(1)) {
        final values = ActionValues({for (final f in action.fields) f.key: f.defaultValue});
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
