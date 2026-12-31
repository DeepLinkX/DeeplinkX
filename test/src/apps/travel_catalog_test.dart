import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> checkOpen(App app) async {
  final entry = providerCatalog[(app as CatalogProvider).providerId]!;
  expect(entry.platforms, unorderedEquals(app.supportedPlatforms.map((p) => p.name)));
  for (final host in PlatformType.values) {
    final failed = DeeplinkX(
      launcherUtil: FakeLauncher(
        host,
        installed: (_) => false,
        openApp: (_) => false,
        openNativeUrl: (_, _) => false,
        openUrl: (_) => false,
      ),
    );
    expect((await failed.launchApp(app, fallback: DeeplinkFallback.none)).succeeded, isFalse);
    final dl = DeeplinkX(launcherUtil: FakeLauncher(host));
    expect(
      (await dl.launchApp(app, fallback: DeeplinkFallback.none)).succeeded,
      app.supportedPlatforms.contains(host),
      reason: '${entry.name} $host',
    );
    expect(dl.webLink(app), Uri.parse(entry.website));
    expect((await dl.launchApp(app)).succeeded, isTrue);
  }
}

void main() {
  test('ArcGisNavigator opens separately from content', () async {
    final app = ArcGisNavigator.open();
    expect(app.providerId, 'arc_gis_navigator');
    expect(app.website, Uri.parse('https://navigator.arcgis.app/'));
    expect(app.androidPackageName, providerCatalog['arc_gis_navigator']!.androidPackage);
    expect(app.customScheme, providerCatalog['arc_gis_navigator']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['arc_gis_navigator']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '980973560');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.esri.navigator');
    await checkOpen(app);
  });
  test('FieldMaps opens separately from content', () async {
    final app = FieldMaps.open();
    expect(app.providerId, 'field_maps');
    expect(app.website, Uri.parse('https://fieldmaps.arcgis.app/'));
    expect(app.androidPackageName, providerCatalog['field_maps']!.androidPackage);
    expect(app.customScheme, providerCatalog['field_maps']!.customScheme);
    expect(app.macosBundleIdentifier, providerCatalog['field_maps']!.macosBundleIdentifier);
    expect(app.storeActions, hasLength(2));
    expect(app.storeActions.whereType<IOSAppStoreOpenAppPageAction>().single.appId, '1515671684');
    expect(app.storeActions.whereType<PlayStoreOpenAppPageAction>().single.packageName, 'com.esri.fieldmaps');
    await checkOpen(app);
  });
}
