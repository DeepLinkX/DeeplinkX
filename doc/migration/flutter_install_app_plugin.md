# Migrating from `flutter_install_app_plugin`

Compared with [flutter_install_app_plugin 0.8.0](https://pub.dev/packages/flutter_install_app_plugin/versions/0.8.0) and its [example](https://pub.dev/packages/flutter_install_app_plugin/versions/0.8.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** on Android and iOS for listing navigation. **Unsupported** for embedding the product page and reporting installation.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
FlutterInstallAppPlugin.installApp(app);
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them. Desktop systems need the corresponding store handler.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> showListing() => DeeplinkX().redirectToStore(
  storeActions: [
    PlayStore.openAppPage(packageName: 'com.example.shop'),
    IOSAppStore.openAppPage(appId: '123456789', appName: 'shop'),
  ],
);
```

Map `app.androidPackageName` to the Android package and stringify `app.iosAppId` for Apple. External listing handoff has a different lifecycle from a product sheet.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Retain this plugin if your UI depends on the in-app product sheet.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove flutter_install_app_plugin`. Keep platform declarations needed by other providers.
