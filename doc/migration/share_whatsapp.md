# Migrating from `share_whatsapp`

Compared with [share_whatsapp 1.0.2](https://pub.dev/packages/share_whatsapp/versions/1.0.2) and its [example](https://pub.dev/packages/share_whatsapp/versions/1.0.2/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** for selecting Android clients by provider. **Unsupported** for iOS Business targeting in this example and binary payloads.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
shareWhatsapp.shareText('Hello');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Follow [platform setup](../getting-started.md) with only the providers you use. Check Android manifest visibility and iOS query schemes on a clean install.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> openDestination() =>
    DeeplinkX().launchAction(WhatsAppBusiness.shareText(text: 'Hello'));
```

Choose the client explicitly. Use WhatsApp.shareText for the standard app. Use the Business action shown here only when Business is the intended target. Do not switch clients silently if unavailable.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep share_whatsapp where you need file sharing, combined text and media, or its client selection UI.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove share_whatsapp`. Keep platform declarations needed by other providers.
