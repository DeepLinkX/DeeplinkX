# Migrating from `install_plugin_v3`

Compared with [install_plugin_v3 3.1.3](https://pub.dev/packages/install_plugin_v3/versions/3.1.3) and its [example](https://pub.dev/packages/install_plugin_v3/versions/3.1.3/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** for outbound iOS App Store navigation. **Unsupported** for Android APK installation, progress or arbitrary installers.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await InstallPlugin.install(url);
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them. Desktop systems need the corresponding store handler.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> showListing() => DeeplinkX().redirectToStore(
  storeActions: [
    IOSAppStore.openAppPage(appId: '123456789', appName: 'shop'),
  ],
);
```

For an App Store URL use its numeric listing ID and matching name. Do not pass an APK file, path or URL as a listing ID. Use PlayStore.openAppPage with an Android package ID when your distribution model supports Play.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep install_plugin_v3 for package installation. Replace only the user action that opens a known store product.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove install_plugin_v3`. Keep platform declarations needed by other providers.
