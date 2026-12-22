# Migrating from `social_sharing_plus`

Compared with [social_sharing_plus 1.2.3](https://pub.dev/packages/social_sharing_plus/versions/1.2.3) and its [example](https://pub.dev/packages/social_sharing_plus/versions/1.2.3/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** for Android and iOS text sharing to supported providers. **Unsupported** for multi-file, story and video payloads.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await SocialSharingPlus.shareToSocialMedia(platform, 'Hello');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Follow [platform setup](../getting-started.md) with only the providers you use. Check Android manifest visibility and iOS query schemes on a clean install.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> offerChoices() => DeeplinkX().launchShareAction([
  WhatsApp.shareText(text: 'Hello'),
  Threads.createPost(text: 'Hello'),
]);
```

Replace the platform enum with a typed action. Use one entry to keep a fixed destination. Only include the second composer if the user agrees to either audience. Stop at the first accepted handoff. Configure web fallback separately.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep social_sharing_plus if your workflow depends on mixed media or automatic handling of unsupported networks.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove social_sharing_plus`. Keep platform declarations needed by other providers.
