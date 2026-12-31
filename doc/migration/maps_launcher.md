# Migrating from `maps_launcher`

Compared with [maps_launcher 3.0.0+1](https://pub.dev/packages/maps_launcher/versions/3.0.0+1) and its [example](https://pub.dev/packages/maps_launcher/versions/3.0.0+1/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** on Android and iOS for map searches because a provider list changes default-app selection. **Unsupported** for guaranteeing an identical system chooser on every desktop.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await MapsLauncher.launchQuery('Museum');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Follow [platform setup](../getting-started.md) with only the providers you use. Check Android manifest visibility and iOS query schemes on a clean install.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> findMuseum() => DeeplinkX().launchMapSearchAction(actions: [
  AppleMaps.search(query: 'Museum'),
  GoogleMaps.search(query: 'Museum'),
]);
```

Pass the original query as plain text. Provider order expresses a preference. For a coordinate, use a map view action with a Coordinate instead of encoding a search string. Check [Apple Maps](../apps/apple_maps.md) and [Google Maps](../apps/google_maps.md) for platform behavior and options.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep the original if platform-driven map selection or an exact existing browser URL is essential.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove maps_launcher`. Keep platform declarations needed by other providers.
