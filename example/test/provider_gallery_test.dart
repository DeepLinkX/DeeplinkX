import 'dart:io';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:deeplink_x_example/catalog/stores_providers.dart';
import 'package:deeplink_x_example/widgets/icon_box.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Epic Games Store uses the official mark for the active background', (tester) async {
    final asset = providerAssets['epic_games_store']!;
    for (final brightness in Brightness.values) {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: brightness),
          themeAnimationDuration: Duration.zero,
          home: AssetLogo(assetName: asset, size: 32),
        ),
      );
      await tester.pumpAndSettle();
      final image = tester.widget<Image>(find.byType(Image));
      final expected = brightness == Brightness.dark ? 'assets/epic_games_store_dark.png' : asset;
      expect((image.image as AssetImage).assetName, expected);
      expect(File(expected).existsSync(), isTrue);
    }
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
