# Open your first conversation

## Install DeeplinkX

Use Flutter 3.50.0+ and Dart 3.14.0+. From your Flutter app root, run

```sh
flutter pub add deeplink_x
```

Flutter selects the implementation for your platform. See the [platform requirements](../README.md#platform-setup-and-minimum-versions) and [dependency versions](#dependency-versions).

## Configure visibility

The CLI reads both `ios/Runner/Info.plist` and `android/app/src/main/AndroidManifest.xml`. Use `--ios-plist` and `--android-manifest` for custom paths. If you only have one file, use [manual setup](#manual-setup) for that platform. Desktop and web projects can skip these two files.

Preview the WhatsApp changes without writing either file.

```sh
dart run deeplink_x:configure --apps whatsapp --dry-run
```

Review the output, then apply the changes and rebuild the app.

```sh
dart run deeplink_x:configure --apps whatsapp
```

Use comma-separated [provider IDs](apps/README.md) to configure other integrations. For example, add `--stores play_store,ios_app_store` to both commands if you also want to try these stores as fallbacks.

The CLI validates and stages both files before replacing either one. If the second replacement fails, it restores the first file. If the operating system blocks recovery, the error includes the path to the saved original.

## Manual setup

### iOS

Add this entry to the existing root dictionary in `ios/Runner/Info.plist`. If the array exists, append only the missing scheme.

```xml
<key>LSApplicationQueriesSchemes</key>
<array><string>whatsapp</string></array>
```

The CLI defaults to 25 entries, the limit for apps linked with iOS SDK 27 or later. For SDKs 15–26, pass the linked major version (for example, `--ios-sdk-major 26`) to allow 50 entries. See [iOS visibility profiles and limits](guides/m0.md).

### Android

Place these entries inside [`<queries>`](https://developer.android.com/training/package-visibility/declaring) under the root of `android/app/src/main/AndroidManifest.xml`. Create the block if it is missing. The manifest must declare the standard Android namespace.

```xml
<package android:name="com.whatsapp" />
<intent>
  <action android:name="android.intent.action.VIEW" />
  <data android:scheme="https" />
</intent>
```

## Open the chat

Rebuild the host app after changing visibility declarations. Call this function from a button or another user action.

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

## Dependency versions

For DeeplinkX 2.0.2, the [package manifest](../pubspec.yaml) and its platform packages specify the following minimum versions. Add only `deeplink_x` to your application.

| Dependency | Minimum version |
| --- | --- |
| `deeplink_x_android` / `deeplink_x_platform_interface` | 2.0.1 / 0.1.2 |
| `deeplink_x_macos` | 0.3.1 |
| `deeplink_x_ios` | 0.2.1 |
| `deeplink_x_linux`, `deeplink_x_windows`, `deeplink_x_web` | 0.2.0 each |
| `args` / `xml` (configurator) | 2.7.0 / 7.0.1 |
| Android’s `appcheck` / `android_intent_plus` / `platform` | 1.8.1 / 6.1.0 / 3.1.0 |
| Interface’s `plugin_platform_interface` / `equatable` | 2.1.7 / 2.0.5 |
| All platforms’ `url_launcher` / Android’s `url_launcher_android` | 6.3.3 / 6.3.31 |

### Example build settings

The Android example uses API 24 as its minimum, compile and target SDK 36, Java 17, Android Gradle Plugin 9.3.1 and Gradle 9.5.0. It uses the new AGP DSL and built-in Kotlin. The Apple examples target iOS 15.0 and macOS 12.0. For desktop and browser support, see [Flutter deployment platforms](https://docs.flutter.dev/reference/supported-platforms).
