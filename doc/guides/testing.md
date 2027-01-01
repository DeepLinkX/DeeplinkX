# Testing and troubleshooting

Inject a `FakeLauncher` to exercise a real routing decision without opening another application. DeeplinkX uses the fake’s platform unless you pass an explicit `platformType`.

```dart
import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('opens the action web fallback when WhatsApp is missing', () async {
    final launcher = DeeplinkX(
      launcherUtil: FakeLauncher(PlatformType.android, installed: (_) => false),
    );
    final action = WhatsApp.chat(phoneNumber: '15551234567');
    final result = await launcher.launchAction(action);
    expect(result, isA<DeeplinkLaunchSucceeded>()
        .having((r) => r.selectedCandidate, 'selected candidate', same(action))
        .having((r) => r.usedFallback, 'used fallback', isTrue));
  });
}
```

For a widget, inject the launcher into its constructor, tap the action with `tester.tap`, and assert the visible result. See the [example widget tests](../../example/test/use_cases_test.dart). For platform behavior, run the [Android integration test](../../example/integration_test/android_intents_test.dart) on a connected Android device from the example directory.

| Symptom | What to check |
| --- | --- |
| Installed app missing from a picker | Provider platform list, package ID, scheme and visibility declarations in the rebuilt host |
| Browser or store opened | Inspect `route`, `usedFallback` and the fallback policy on the call |
| Nothing eligible | Check the destination and native support. A preview includes potential routes before installation probes. |
| Platform error | Confirm plugin registration and host configuration. Inspect device logs locally. |
| iOS scheme limit | Select only providers you query. Check the [linked SDK and profile](m0.md). The CLI warns above 20 of 25 entries or 45 of 50 and rejects over-limit merges. |

Observe route outcomes with `onAttempt`. The observer receives route metadata without user messages, destination URIs or coordinates.

## Android checks recorded on 2026-11-26

On the Pixel 9 Pro emulator running Android API 36 (ARM64), the example resolved its own activity for `deeplinkx-demo://inspect`. Launching the same URI with a nonexistent package returned `noHandler`. The integration test also exercised the chooser, intent URI parsing, resolution queries, a private broadcast receiver, and a private service. Device logs confirmed the receiver and service ran. Starting a missing service returned `noHandler`.

These checks cover the example-owned components. For an individual third-party app, consult the platform and action evidence in its [provider guide](../apps/README.md).

`FakeLauncher.openNativeUrl` receives the URI and Android package for native HTTP and HTTPS routes. `openUrl` controls ordinary URL launches, including automatic web fallback. This lets a test accept the website while rejecting the native handoff.
