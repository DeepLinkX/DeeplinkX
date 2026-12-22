# Migrating from `app_launcher`

Compared with [app_launcher 1.0.1](https://pub.dev/packages/app_launcher/versions/1.0.1) and its [example](https://pub.dev/packages/app_launcher/versions/1.0.1/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for opening the named WhatsApp client on Android and iOS. **Partial** for custom targets. **Unsupported** for system-wide app enumeration.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await AppLauncher.openApp(androidApplicationId: 'com.whatsapp');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Follow [platform setup](../getting-started.md) with only the providers you use. Check Android manifest visibility and iOS query schemes on a clean install.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> openClient() =>
    DeeplinkX().launchApp(WhatsApp.open(), fallback: DeeplinkFallback.none);
```

Use a named provider in place of its Android package string. Select WhatsApp Business separately where available. To check visibility first, use `isAppInstalled` with that provider. A visibility check can fail even on an installed device.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep app_launcher for existing platform identifiers with no matching provider until custom routing has been verified.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove app_launcher`. Keep platform declarations needed by other providers.
