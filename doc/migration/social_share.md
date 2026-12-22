# Migrating from `social_share`

Compared with [social_share 2.3.1](https://pub.dev/packages/social_share/versions/2.3.1) and its [example](https://pub.dev/packages/social_share/versions/2.3.1/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for the Android text chooser. **Unsupported** for the iOS share sheet, stories, images and clipboard operations.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
SocialShare.shareOptions('Hello');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for any targeted apps. A system chooser needs a compatible handler. Avoid a blanket installed-app query.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<AndroidIntentResult<void>> shareMessage() =>
    DeeplinkX().androidIntents.shareText(text: 'Hello', chooserTitle: 'Share');
```

Move the text to `text` and supply a nonblank chooser title. Do not pass image paths as text. Use a typed provider action if the destination must be fixed.

This chooser works only on Android. Every other platform returns `AndroidIntentFailure.unsupportedPlatform`. A successful handoff does not identify a recipient or confirm delivery.

## When to keep the current package

Retain social_share wherever you share media or rely on a platform-specific sheet.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove social_share`. Keep platform declarations needed by other providers.
