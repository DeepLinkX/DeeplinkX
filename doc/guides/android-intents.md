# Android intents

Import `package:deeplink_x/deeplink_x.dart`. The seven operations on `DeeplinkX().androidIntents` take DeeplinkX options or an intent URI. All return typed results, including on other platforms.

```dart
Future<String> openWhatsApp(String publicLink) async {
  final result = await DeeplinkX().androidIntents.launch(AndroidIntentOption(
    action: 'android.intent.action.VIEW',
    data: publicLink,
    package: 'com.whatsapp',
  ));
  return switch (result) {
    AndroidIntentSucceeded<void>() => 'Launch accepted',
    AndroidIntentFailed<void>(:final reason) => reason.name,
  };
}
```

| Operation | Successful value or effect |
| --- | --- |
| `launch(options)` | Starts the targeted activity. Missing explicit targets return `noHandler`. |
| `shareText(text: ..., chooserTitle: ...)` | Share plain text on Android only. |
| `launchChooser(options, title: ...)` | Opens Android’s chooser. |
| `canResolveActivity(options)` | A boolean. A successful `false` means no visible matching activity. |
| `getResolvedActivity(options)` | An `AndroidResolvedActivity` with the resolved package and class. |
| `parseAndLaunch(uri)` | Parses the supplied Android intent URI and starts an activity. |
| `sendBroadcast(options)` | Submits a broadcast. Acceptance does not confirm receipt. |
| `sendService(options)` | Requests that Android start the targeted service. OS background restrictions apply. |

Supply a package when specifying a component. Use explicit packages/components for internal broadcasts and services. Android package visibility affects resolution queries. Provide the relevant `<queries>` declaration and check the result of the launch itself. Handle `unsupportedPlatform`, `invalidInput`, `noHandler`, and `platformError` where your UI can offer a recovery.

`sendService` requires an explicit package. Supply flags individually as positive powers of two. Use scalar extras, nested string-keyed maps or supported typed byte and numeric lists. Plain list extras contain strings or 32-bit integers. Array extras must be nonempty, homogeneous lists of booleans, strings, doubles or integers of the same encoded width. Invalid inputs return `AndroidIntentFailure.invalidInput` before dispatch.

In tests, `FakeLauncher(PlatformType.android, openIntent: ...)` controls direct activity launches. Supply `androidPlatform` on the fake to record other intent operations without contacting Android.

## Share plain text through the Android system chooser

**Android only.** `DeeplinkX().androidIntents.shareText` opens the Android system chooser for plain text. On iOS, macOS, Windows, Linux and web it returns `AndroidIntentFailure.unsupportedPlatform` without launching anything. Hide the control on those platforms. Android rejects blank text or chooser titles with `invalidInput`. Handle `noHandler` if no activity can accept the request. Success confirms only the handoff.

```dart
await DeeplinkX().androidIntents.shareText(text: 'Hello', chooserTitle: 'Share with');
```

[Provider reference](https://developer.android.com/training/sharing/send) checked on 2026-12-22. Verify the destination on each supported device before release.
