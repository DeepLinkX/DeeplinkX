# Migrating from `flutter_update_checker`

Compared with [flutter_update_checker 1.1.0](https://pub.dev/packages/flutter_update_checker/versions/1.1.0) and its [example](https://pub.dev/packages/flutter_update_checker/versions/1.1.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** for external Android and iOS update destinations. **Unsupported** for release discovery, version comparison or update UI.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
if (await updateChecker.checkUpdate()) await updateChecker.update();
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

Call showListing only after your existing version check and user decision. Provide the store IDs explicitly. Do not equate launch success with the installation of a newer version. Subscriptions are a separate Play destination.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Retain your checker for update detection and store metadata. Only move the action behind the update button.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove flutter_update_checker`. Keep platform declarations needed by other providers.
