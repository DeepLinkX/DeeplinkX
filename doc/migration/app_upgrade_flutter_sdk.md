# Migrating from `app_upgrade_flutter_sdk`

Compared with [app_upgrade_flutter_sdk 3.0.0](https://pub.dev/packages/app_upgrade_flutter_sdk/versions/3.0.0) and its [example](https://pub.dev/packages/app_upgrade_flutter_sdk/versions/3.0.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** for Android store selection. **Unsupported** for remote policies, Amazon in this example, blocking prompts and iOS update enforcement.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
AppUpgradeAlert(xApiKey: key, appInfo: appInfo, child: child);
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them. Desktop systems need the corresponding store handler.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> showListing() => DeeplinkX().redirectToStore(
  storeActions: [
    HuaweiAppGalleryStore.openAppPage(packageName: 'com.example.shop', appId: 'C123456'),
    PlayStore.openAppPage(packageName: 'com.example.shop'),
  ],
);
```

If your policy selects Huawei, supply the AppGallery ID separately from the package name. Omit the Play candidate if policy forbids it. Call this from your own confirmation button. Keep API keys outside the launch request.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep the SDK wherever it enforces a minimum version, presents the prompt or obtains a campaign decision.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove app_upgrade_flutter_sdk`. Keep platform declarations needed by other providers.
