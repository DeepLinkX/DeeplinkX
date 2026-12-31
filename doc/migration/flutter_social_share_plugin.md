# Migrating from `flutter_social_share_plugin`

Compared with [flutter_social_share_plugin 2.1.4](https://pub.dev/packages/flutter_social_share_plugin/versions/2.1.4) and its [example](https://pub.dev/packages/flutter_social_share_plugin/versions/2.1.4/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for the WhatsApp plain-text composer on Android and iOS. **Unsupported** for binary files or reporting an actual send.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await flutterShareMe.shareToWhatsApp(msg: 'Hello');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Follow [platform setup](../getting-started.md) with only the providers you use. Check Android manifest visibility and iOS query schemes on a clean install.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> openDestination() =>
    DeeplinkX().launchAction(WhatsApp.shareText(text: 'Hello'));
```

Map `msg` to `text`. Pass a plain string without a file path. For a user-approved alternative destination, use `launchShareAction` with an ordered list.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep the plugin for images, video, or any native integration that requires media permissions.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove flutter_social_share_plugin`. Keep platform declarations needed by other providers.
