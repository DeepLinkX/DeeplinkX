# Migrating from `appinio_social_share_plus`

Compared with [appinio_social_share_plus 0.4.1](https://pub.dev/packages/appinio_social_share_plus/versions/0.4.1) and its [example](https://pub.dev/packages/appinio_social_share_plus/versions/0.4.1/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** for system sharing on Android. **Unsupported** for native iOS sheets, media attachments or provider SDK features.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await appinioSocialShare.android.shareToSystem('Share', 'Hello');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for any targeted apps. A system chooser needs a compatible handler. Avoid a blanket installed-app query.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<AndroidIntentResult<void>> shareMessage() =>
    DeeplinkX().androidIntents.shareText(text: 'Hello', chooserTitle: 'Share');
```

Use the title as chooserTitle and the message as text. Omit file attachments. A chooser leaves the destination up to the device user.

This chooser works only on Android. Every other platform returns `AndroidIntentFailure.unsupportedPlatform`. A successful handoff does not identify a recipient or confirm delivery.

## When to keep the current package

Keep appinio_social_share_plus if you need a social SDK, files, stories or image sharing.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove appinio_social_share_plus`. Keep platform declarations needed by other providers.
