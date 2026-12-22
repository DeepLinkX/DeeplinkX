# Migrating from `store_redirect`

Compared with [store_redirect 2.0.4](https://pub.dev/packages/store_redirect/versions/2.0.4) and its [example](https://pub.dev/packages/store_redirect/versions/2.0.4/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for explicit Android and iOS listings and Android host lookup. **Partial** for system choice because a default market can open immediately. **Unsupported** for deriving an Apple listing ID from a bundle ID.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await StoreRedirect.redirect(
  androidAppId: 'com.example.shop',
  iOSAppId: '123456789',
);
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them. Desktop systems need the corresponding store handler.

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

Future<DeeplinkLaunchResult> showRunningApp() => DeeplinkX().redirectToStore(
  storeActions: [
    PlayStore.openCurrentAppPage(),
    AndroidMarket.openCurrentAppPage(),
  ],
);
```

Map `androidAppId` to `packageName`. Play targets Google Play. AndroidMarket allows any market handler, including Play. Omit Play for a system-only request. The default is native only. The first example opts into eligible HTTPS links after all compatible native attempts. The second reads the Android host ID once per call. Check release and debug flavors separately. A missing ID cannot select a listing. Always supply the numeric `iOSAppId` as `appId` on iOS. The example uses an explicit listing slug.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep the current integration until you have confirmed the intended market, fallback order and published flavor ID on devices.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove store_redirect`. Keep platform declarations needed by other providers.
