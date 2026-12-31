# Migrating from `open_store`

Compared with [open_store 0.5.0](https://pub.dev/packages/open_store/versions/0.5.0) and its [example](https://pub.dev/packages/open_store/versions/0.5.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for explicit Android, iOS, macOS and Windows listings. **Unsupported** for a Linux store or a browser-only listing in this redirect.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
OpenStore.instance.open(
  androidAppBundleId: 'com.example.shop',
  appStoreId: '123456789',
  windowsProductId: '9EXAMPLE0000',
);
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them. Desktop systems need the corresponding store handler.

```dart
import 'package:deeplink_x/deeplink_x.dart';

const appleId = '123456789';

Future<DeeplinkLaunchResult> showListing() => DeeplinkX().redirectToStore(
  storeActions: [
    PlayStore.openAppPage(packageName: 'com.example.shop'),
    IOSAppStore.openAppPage(appId: appleId),
    MacAppStore.openAppPage(appId: appleId),
    MicrosoftStore.openAppPage(productId: '9EXAMPLE0000'),
  ],
);
```

Map `androidAppBundleId` to `packageName` and `windowsProductId` to `productId`. Reuse `appStoreId` explicitly when both Apple products share an ID. Otherwise use `appStoreIdMacOS` for the Mac action. The optional Apple name can be omitted. Native actions run only on their declared platform.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep OpenStore if you rely on its implicit Mac ID substitution or your project cannot use the Flutter SDK required by DeeplinkX.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove open_store`. Keep platform declarations needed by other providers.
