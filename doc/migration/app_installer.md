# Migrating from `app_installer`

Compared with [app_installer 1.3.1](https://pub.dev/packages/app_installer/versions/1.3.1) and its [example](https://pub.dev/packages/app_installer/versions/1.3.1/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for Android, iOS and Mac listing actions. **Unsupported** for local installation.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
AppInstaller.goStore(androidAppId, iOSAppId, macOSAppId: macOSAppId);
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them. Desktop systems need the corresponding store handler.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> showListing() => DeeplinkX().redirectToStore(
  storeActions: [
    PlayStore.openAppPage(packageName: 'com.example.shop'),
    IOSAppStore.openAppPage(appId: '123456789', appName: 'shop'),
    MacAppStore.openAppPage(appId: '123456789', appName: 'shop'),
  ],
);
```

Pass your Android application ID, numeric Apple IDs as strings and matching listing names. Supply distinct Mac metadata when necessary. Use `rateApp` only when the intended action is to review.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Retain the installer for APK handling and installation status callbacks.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove app_installer`. Keep platform declarations needed by other providers.
