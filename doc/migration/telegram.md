# Migrating from `telegram`

Compared with [telegram 1.0.1](https://pub.dev/packages/telegram/versions/1.0.1) and its [example](https://pub.dev/packages/telegram/versions/1.0.1/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

This package has a recent release. Recheck eligibility before prioritizing it as a migration target.

## Which calls can move?

**Partial** on Android and iOS for user-mediated links. **Unsupported** for authenticated Bot API calls or background sends.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await Telegram.send(username: 'sample', message: 'Hi');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Follow [platform setup](../getting-started.md) with only the providers you use. Check Android manifest visibility and iOS query schemes on a clean install.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> openDestination() =>
    DeeplinkX().launchAction(Telegram.sendMessage(username: 'sample', message: 'Hi'));
```

Use a public username and plain message for an interactive handoff. For bot deep links use `Telegram.startBot` with a bot username and a valid start parameter. Never put a bot token in a link. If both imports remain, prefix one to disambiguate Telegram.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep the existing server-side integration for delivery, media uploads, chat lookups and bot responses.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove telegram`. Keep platform declarations needed by other providers.
