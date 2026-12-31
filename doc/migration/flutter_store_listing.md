# Migrating from `flutter_store_listing`

Compared with [flutter_store_listing 2.1.0](https://pub.dev/packages/flutter_store_listing/versions/2.1.0) and its [example](https://pub.dev/packages/flutter_store_listing/versions/2.1.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

This package has a recent release. Recheck eligibility before prioritizing it as a migration target.

## Which calls can move?

**Partial** for Android, iOS and macOS listings. **Unsupported** for a platform-managed in-app review request.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await listing.openStoreListing();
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

Replace global listing configuration with explicit per-action IDs. Supply the correct Mac ID. Keep review prompts independent from listing navigation.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Retain the original when you need its review policy, callbacks or prompt semantics.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove flutter_store_listing`. Keep platform declarations needed by other providers.
