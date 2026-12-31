# Migrating from `launch_review_latest`

Compared with [launch_review_latest 1.0.0](https://pub.dev/packages/launch_review_latest/versions/1.0.0) and its [example](https://pub.dev/packages/launch_review_latest/versions/1.0.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for an iOS review link. **Partial** on Android for listings. **Unsupported** for prompting inside the running app.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await LaunchReviewLatest.launch(iOSAppId: '123456789');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for your selected stores. Review the Android package queries and iOS schemes before merging them. Desktop systems need the corresponding store handler.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> openDestination() =>
    DeeplinkX().launchAction(IOSAppStore.rateApp(appId: '123456789'));
```

Pass the numeric iOS ID without an id prefix. For `writeReview: false`, use the listing action instead. On Android explicitly choose a Play listing. A listing cannot promise a review editor.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep existing review code when you need its native prompt or exact platform fallback behavior.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove launch_review_latest`. Keep platform declarations needed by other providers.
