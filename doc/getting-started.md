# Open your first conversation

Use Flutter 3.50.0 and Dart 3.14.0 or later. For DeeplinkX 2.0, add `deeplink_x: ^2.0.1` to your app’s dependencies and run `flutter pub get`. Flutter selects the endorsed implementation for your platform. For a checkout of the release candidate, point your app to the local v2 packages. See the [package and platform requirements](../README.md#platform-setup-and-minimum-versions).

From the Flutter app root, preview the WhatsApp changes. Remove `--dry-run` to write the merged files, then rebuild the app.

```sh
dart run deeplink_x:configure --apps whatsapp --dry-run
```

The CLI validates and stages both files before replacing either one. If the second replacement fails, it restores the first file. If the operating system blocks recovery, the error includes the path to the saved original.

To configure manually, add this entry to the existing root dictionary in `ios/Runner/Info.plist`. If the array exists, append only the missing scheme.

```xml
<key>LSApplicationQueriesSchemes</key>
<array><string>whatsapp</string></array>
```

Place these entries inside `<queries>` under the root of `android/app/src/main/AndroidManifest.xml`. The manifest declares the standard Android namespace.

```xml
<package android:name="com.whatsapp" />
<intent>
  <action android:name="android.intent.action.VIEW" />
  <data android:scheme="https" />
</intent>
```

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<String> contactSupport(String phone) async {
  final result = await DeeplinkX().launchAction(WhatsApp.chat(phoneNumber: phone));
  return switch (result) {
    DeeplinkLaunchSucceeded(usedFallback: false) => 'Opened WhatsApp',
    DeeplinkLaunchSucceeded() => 'Opened the web link',
    DeeplinkLaunchFailed(:final reason) => 'Could not launch: ${reason.name}',
  };
}
```

Use an international phone number with country code and digits only. Success means the platform accepted the request. The user chooses whether to send a message. See [fallback behavior](guides/launching.md) and the [WhatsApp guide](apps/whatsapp.md).
