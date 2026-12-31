# Migrating from `store_redirect`

Compared with [store_redirect 2.0.4](https://pub.dev/packages/store_redirect/versions/2.0.4) and its [example](https://pub.dev/packages/store_redirect/versions/2.0.4/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Choose a destination

Use `PlayStore.openAppPage` to target Google Play or `AndroidMarket.openAppPage` to delegate to Android. A default handler may open directly. For iOS, supply the numeric App Store ID separately. A bundle ID cannot provide that listing ID.

## Before

```dart
await StoreRedirect.redirect(
  androidAppId: 'com.example.shop',
  iOSAppId: '123456789',
);
```

## With DeeplinkX

Run `flutter pub add deeplink_x`. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> showListing() => DeeplinkX().redirectToStore(
  storeActions: [
    PlayStore.openAppPage(packageName: 'com.example.shop'),
    AndroidMarket.openAppPage(packageName: 'com.example.shop'),
    IOSAppStore.openAppPage(appId: '123456789', appName: 'shop'),
  ],
  fallback: DeeplinkFallback.storeThenWeb,
);

Future<DeeplinkLaunchResult> showRunningAppOnAndroid() async {
  final packageName = await CurrentAppPage.packageName();
  return DeeplinkX().redirectToStore(
    storeActions: [
      PlayStore.openAppPage(packageName: packageName),
      AndroidMarket.openAppPage(packageName: packageName),
    ],
  );
}
```

Map `androidAppId` to `packageName` and `iOSAppId` to `appId`. The first example tries compatible native stores before eligible HTTPS links. The second uses the default native-only policy.

Call `showRunningAppOnAndroid` only when `DeeplinkX().currentPlatform == PlatformType.android`. Handle [lookup errors](../guides/launching.md#current-android-app) before retrying or offering a known listing. The installed package name includes any variant suffix. Reuse it with Cafe Bazaar, Myket and Huawei AppGallery. For AppGallery also supply the matching Huawei listing ID.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep the current integration until you have confirmed the intended market, fallback order and published flavor ID on devices.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove store_redirect`. Keep platform declarations needed by other providers.
