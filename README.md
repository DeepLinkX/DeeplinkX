# DeeplinkX

[![pub package](https://img.shields.io/pub/v/deeplink_x.svg)](https://pub.dev/packages/deeplink_x)
[![Coverage Status](https://coveralls.io/repos/github/DeepLinkX/DeeplinkX/badge.svg)](https://coveralls.io/github/DeepLinkX/DeeplinkX)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android%20%7C%20macOS%20%7C%20Windows%20%7C%20Linux%20%7C%20Web-blue.svg)](https://flutter.dev)
[![GitHub Stars](https://img.shields.io/github/stars/DeepLinkX/DeeplinkX?style=social)](https://github.com/DeepLinkX/DeeplinkX/stargazers)

<p align="center">
  <img src="https://github.com/DeeplinkX/DeeplinkX/raw/master/images/deeplink_x_logo.jpg" width="180" alt="DeeplinkX Logo">
</p>

Typed outgoing links for Flutter. Open a WhatsApp conversation, pass coordinates to a navigation app, or send a user to a store listing. The launch result identifies the selected candidate and whether DeeplinkX used a fallback.

[Documentation index](doc/README.md) · [Documentation hub](https://p-hatan.com/deeplink-x/) · [42 supported apps](#verified-providers) · [Interactive demo](https://deeplinkx.github.io/DeeplinkX/) · [LLM index](https://p-hatan.com/deeplink-x/llms.txt)

## Open your first conversation

Use Flutter 3.50.0 or later with Dart 3.14. For DeeplinkX 2.0, add `deeplink_x: ^2.0.1` to your Flutter app's dependencies. From the app root, preview the visibility changes for WhatsApp, then repeat the command without `--dry-run` to apply them.

```sh
dart run deeplink_x:configure --apps whatsapp --dry-run
```

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<String> contactSupport(String phoneNumber) async {
  final result = await DeeplinkX().launchAction(
    WhatsApp.chat(phoneNumber: phoneNumber, message: 'I need help with my order.'),
  );
  return switch (result) {
    DeeplinkLaunchSucceeded(usedFallback: false) => 'Opened WhatsApp',
    DeeplinkLaunchSucceeded(:final route) => 'Opened support via ${route.name}',
    DeeplinkLaunchFailed(:final reason) => 'Could not open support (${reason.name})',
  };
}
```

<details>
<summary>Exact platform setup for WhatsApp</summary>

Add this entry to the existing root dictionary in `ios/Runner/Info.plist`. If the array exists, append only the missing scheme.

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

</details>

Pass the international phone number with country code and digits only. The platform confirms the handoff. The user still chooses whether to send the message.

## Launch behavior

| On this call | After native candidates fail |
| --- | --- |
| `DeeplinkFallback.webOnly` (default) | Try the action’s HTTPS fallback if defined, or the app’s HTTPS website |
| `DeeplinkFallback.none` | Return the native launch outcome |
| `DeeplinkFallback.storeOnly` | Try matching store listings in declaration order |
| `DeeplinkFallback.storeThenWeb` | Try matching stores, then the web link |

All seven launch methods return `Future<DeeplinkLaunchResult>`. Read `result.succeeded` for a simple UI or match the sealed variants. Success records `selectedCandidate`, the accepted `route`, and `usedFallback`. An explicit `redirectToStore` selects the store as its primary destination. When every route fails, `platformError` takes precedence over `launchRejected`, followed by `noEligibleRoute`.

See the [seven launch methods](doc/guides/launching.md) and the [Android intent methods and return types](doc/guides/android-intents.md).

## Use cases

**Offer directions.** Try native maps in the order most appropriate for your users. DeeplinkX completes the native pass before trying fallback routes.

```dart
final launcher = DeeplinkX();
const destination = Coordinate(latitude: 52.5163, longitude: 13.3777);
final result = await launcher.launchMapDirectionsWithCoordsAction(actions: [
  GoogleMaps.directionsWithCoords(destination: destination),
  AppleMaps.directionsWithCoords(destination: destination),
  Waze.directionsWithCoords(destination: destination),
  HereWeGo.directionsWithCoords(destination: destination),
]);
```

Use `filterInstalledApps([GoogleMaps(), AppleMaps(), Waze()])` to build a picker in the same order. Use `isAppInstalled(app)` for a single app. Installation checks depend on the host app's visibility declarations.

**Offer an update.** Call `launcher.redirectToStore(storeActions: [PlayStore.openAppPage(packageName: 'com.example.shop'), IOSAppStore.openAppPage(appId: '123456789', appName: 'shop')])`. Supply the identifiers for your listing.

**Build a link for sharing.** `launcher.webLink(WhatsApp.chatByUsername(username: 'example_user'))` returns the action's web URI without opening it. `launcher.preview(action)` lists possible routes without querying the device. Use `previewActions` for ordered candidates or `previewStores` for explicit listings.

**Launch another Android activity.** Use `launcher.androidIntents` with `AndroidIntentOption`. The facade supports `launch`, `launchChooser`, `canResolveActivity`, `getResolvedActivity`, `parseAndLaunch`, `sendBroadcast` and `sendService`. Each returns an `AndroidIntentResult<T>`. Explicit launches retain their package target when the requested app is absent.

```dart
const target = AndroidIntentOption(
  action: 'android.intent.action.VIEW',
  data: 'https://wa.me/15551234567',
  package: 'com.whatsapp',
);
final result = await launcher.androidIntents.launch(target);
final status = switch (result) {
  AndroidIntentSucceeded<void>() => 'WhatsApp accepted the request',
  AndroidIntentFailed<void>(:final reason) => 'Could not open WhatsApp: ${reason.name}',
};
```

**Add your own app.** Define its platform identities with `CustomApp`. Use `app.action(nativeUri, web: publicUri)` to route to a screen with the same launch and fallback behavior as built-in actions.

## Verified providers

Search the [full provider and action index](doc/apps/README.md) for CLI IDs, action names and integration guides.

### Social, messaging and content (17)

| Provider | Supported actions |
| --- | --- |
| [CapCut](https://p-hatan.com/deeplink-x/apps/capcut/) | `open`, `openTemplate` |
| [ChatGPT](https://p-hatan.com/deeplink-x/apps/chatgpt/) | `open`, `openSharedConversation`, `openGpt` |
| [Facebook](https://p-hatan.com/deeplink-x/apps/facebook/) | `open`, `openProfileById`, `openProfileByUsername`, `openPage`, `openGroup`, `openEvent` |
| [Instagram](https://p-hatan.com/deeplink-x/apps/instagram/) | `open`, `openProfile` |
| [LinkedIn](https://p-hatan.com/deeplink-x/apps/linkedin/) | `open`, `openProfile`, `openCompany` |
| [Netflix](https://p-hatan.com/deeplink-x/apps/netflix/) | `open`, `openTitle`, `watchTitle` |
| [Pinterest](https://p-hatan.com/deeplink-x/apps/pinterest/) | `open`, `openProfile`, `openPin`, `search`, `openBoard` |
| [Slack](https://p-hatan.com/deeplink-x/apps/slack/) | `open`, `openTeam`, `openChannel`, `openUser` |
| [Snapchat](https://p-hatan.com/deeplink-x/apps/snapchat/) | `open`, `openProfile` |
| [Telegram](https://p-hatan.com/deeplink-x/apps/telegram/) | `open`, `openProfile`, `openProfileByPhoneNumber`, `sendMessage`, `sendMessageByPhoneNumber` |
| [Temu](https://p-hatan.com/deeplink-x/apps/temu/) | `open`, `openLink`, `search` |
| [Threads](https://p-hatan.com/deeplink-x/apps/threads/) | `open`, `openProfile`, `openPost`, `openComments`, `createPost`, `search`, `openTag` |
| [TikTok](https://p-hatan.com/deeplink-x/apps/tiktok/) | `open`, `openProfile`, `openVideo`, `openTag` |
| [Twitter](https://p-hatan.com/deeplink-x/apps/twitter/) | `open`, `openProfile`, `openTweet`, `search` |
| [WhatsApp](https://p-hatan.com/deeplink-x/apps/whatsapp/) | `open`, `chat`, `chatByUsername`, `shareText` |
| [YouTube](https://p-hatan.com/deeplink-x/apps/youtube/) | `open`, `openVideo`, `openChannel`, `openPlaylist`, `search` |
| [Zoom](https://p-hatan.com/deeplink-x/apps/zoom/) | `open`, `joinMeeting` |

### Navigation and maps (25)

| Provider | Supported actions |
| --- | --- |
| [2GIS](https://p-hatan.com/deeplink-x/apps/2gis/) | `open`, `view`, `directionsWithCoords` |
| [Air Navigation Pro](https://p-hatan.com/deeplink-x/apps/air-navigation-pro/) | `open`, `view`, `directTo`, `directionsWithCoords` |
| [Amap](https://p-hatan.com/deeplink-x/apps/amap/) | `open`, `myLocation`, `view`, `search`, `directions`, `directionsWithCoords` |
| [Apple Maps](https://p-hatan.com/deeplink-x/apps/apple-maps/) | `open`, `view`, `search`, `directions`, `directionsWithCoords` |
| [Baidu Maps](https://p-hatan.com/deeplink-x/apps/baidu-maps/) | `open`, `view`, `search`, `nearbySearch`, `line`, `directions`, `directionsWithCoords`, `navigate` |
| [Citymapper](https://p-hatan.com/deeplink-x/apps/citymapper/) | `open`, `view`, `directionsWithCoords` |
| [CoPilot](https://p-hatan.com/deeplink-x/apps/copilot/) (Truck license required for URL launches) | `open`, `view`, `directionsWithCoords` |
| [Google Maps](https://p-hatan.com/deeplink-x/apps/google-maps/) | `open`, `view`, `search`, `directions`, `directionsWithCoords` |
| [HERE WeGo](https://p-hatan.com/deeplink-x/apps/here-wego/) | `open`, `view`, `directionsWithCoords` |
| [KakaoMap](https://p-hatan.com/deeplink-x/apps/kakao-map/) | `open`, `view`, `directionsWithCoords` |
| [Mappls](https://p-hatan.com/deeplink-x/apps/mappls/) | `open`, `view`, `directionsWithCoords` |
| [Mapy.com](https://p-hatan.com/deeplink-x/apps/mapy-cz/) | `open`, `view`, `search`, `directionsWithCoords` |
| [Moovit](https://p-hatan.com/deeplink-x/apps/moovit/) | `open`, `view`, `directionsWithCoords` |
| [NAVER Map](https://p-hatan.com/deeplink-x/apps/naver-map/) | `open`, `view`, `search`, `busSearch`, `directionsWithCoords`, `navigate`, `safeDriving` |
| [Neshan](https://p-hatan.com/deeplink-x/apps/neshan/) | `open`, `view`, `directionsWithCoords` |
| [OsmAnd](https://p-hatan.com/deeplink-x/apps/osmand/) | `open`, `view`, `directionsWithCoords` |
| [Sygic](https://p-hatan.com/deeplink-x/apps/sygic/) | `open`, `view`, `directionsWithCoords` |
| [Sygic Truck](https://p-hatan.com/deeplink-x/apps/sygic-truck/) | `open`, `view`, `directionsWithCoords` |
| [Tencent Maps](https://p-hatan.com/deeplink-x/apps/tencent-maps/) | `open`, `view`, `search`, `nearbySearch`, `directionsWithCoords` |
| [TMAP](https://p-hatan.com/deeplink-x/apps/tmap/) | `open`, `view`, `directionsWithCoords` |
| [TomTom GO Expert](https://p-hatan.com/deeplink-x/apps/tomtom-go-expert/) | `open`, `view`, `directionsWithCoords` |
| [TomTom GO Fleet](https://p-hatan.com/deeplink-x/apps/tomtom-go-fleet/) | `open`, `view`, `directionsWithCoords` |
| [Waze](https://p-hatan.com/deeplink-x/apps/waze/) | `open`, `view`, `search`, `directions`, `directionsWithCoords` |
| [Yandex Maps](https://p-hatan.com/deeplink-x/apps/yandex-maps/) | `open`, `openMap`, `view`, `search`, `organization`, `whatIsHere`, `directionsWithCoords`, `panorama` |
| [Yandex Navigator](https://p-hatan.com/deeplink-x/apps/yandex-navigator/) | `open`, `view`, `search`, `directionsWithCoords` |

### App stores (7)

| Provider | Supported actions |
| --- | --- |
| [AppGallery](https://p-hatan.com/deeplink-x/stores/huawei-app-gallery/) | `open`, `openAppPage` |
| [Cafe Bazaar](https://p-hatan.com/deeplink-x/stores/cafe-bazaar/) | `open`, `openAppPage` |
| [iOS App Store](https://p-hatan.com/deeplink-x/stores/ios-app-store/) | `open`, `openAppPage`, `rateApp` |
| [Mac App Store](https://p-hatan.com/deeplink-x/stores/mac-app-store/) | `open`, `openAppPage`, `rateApp` |
| [Microsoft Store](https://p-hatan.com/deeplink-x/stores/microsoft-store/) | `open`, `openAppPage`, `rateApp` |
| [Myket](https://p-hatan.com/deeplink-x/stores/myket/) | `open`, `openAppPage`, `rateApp` |
| [Play Store](https://p-hatan.com/deeplink-x/stores/play-store/) | `open`, `openAppPage` |

## Platform setup and minimum versions

The v2 package requires Dart **3.14.0** and Flutter **3.50.0**. Android uses API **24** minimum, compile and target SDK **36**, Java **17**, Android Gradle Plugin **9.3.1**, and Gradle **9.5.0**. The example uses AGP's new DSL and built-in Kotlin. The example deployment targets are iOS **15.0** and macOS **12.0**. Flutter 3.50 supports Windows 10+, Debian 10+, Ubuntu 20.04 LTS+, Safari 15.6+, and the latest two releases of Chrome, Edge and Firefox. Native targets vary by provider. [Flutter deployment platforms](https://docs.flutter.dev/reference/supported-platforms)

Flutter selects the endorsed implementation for your platform. Add only `deeplink_x` to your app. The versions below are the minimums for 2.0.1.

| Dependency | Minimum version |
| --- | --- |
| `deeplink_x_android` / `deeplink_x_platform_interface` | 2.0.1 / 0.1.2 |
| `deeplink_x_macos` | 0.3.1 |
| `deeplink_x_ios` | 0.2.1 |
| `deeplink_x_linux`, `deeplink_x_windows`, `deeplink_x_web` | 0.2.0 each |
| `args` / `xml` (configurator) | 2.7.0 / 7.0.1 |
| Android companion's `appcheck` / `android_intent_plus` | 1.8.1 / 6.1.0 |
| Android companion’s `platform` | 3.1.0 |
| Interface’s `plugin_platform_interface` / `equatable` | 2.1.7 / 2.0.5 |
| All platforms’ `url_launcher` / Android’s `url_launcher_android` | 6.3.3 / 6.3.31 |

Select the apps and stores your product queries. The CLI merges into existing XML. Use `--ios-plist` and `--android-manifest` for custom paths. Apps linked against iOS 15 or later have a limit of 50 entries in `LSApplicationQueriesSchemes`. The CLI warns above 45 and refuses an over-limit merge. [Apple's canOpenURL documentation](https://developer.apple.com/documentation/uikit/uiapplication/canopenurl(_:)) · [Android package visibility](https://developer.android.com/training/package-visibility/declaring)

## Choosing a package

| Package | Typical use |
| --- | --- |
| DeeplinkX | Typed provider actions, ordered map and store selection, per-call fallback policies and structured results |
| [url_launcher](https://pub.dev/packages/url_launcher) | Open a URL you already have, including web, telephone and email schemes |
| [map_launcher](https://pub.dev/packages/map_launcher) | Discover maps and display markers, search or directions |
| [whatsapp_unilink](https://pub.dev/packages/whatsapp_unilink) | Format a shareable WhatsApp HTTP link from a phone number and message |
| [external_app_launcher](https://pub.dev/packages/external_app_launcher) | Open an app by package name or URL scheme, with store redirection |

For a public WhatsApp username, use `WhatsApp.chatByUsername(username: 'example_user', message: 'Hello')` with `launchAction`. Use the plain web URI when you need a link to share outside your app.

## Testing and troubleshooting

Inject a `FakeLauncher` from `package:deeplink_x/testing.dart` to exercise native, web and rejected launches without leaving a test. See the [runnable fake-launcher example](doc/guides/testing.md). A widget that depends only on a final outcome can use a `MockDeeplinkX extends Mock implements DeeplinkX` and return `DeeplinkLaunchSucceeded(action, route: DeeplinkRoute.appLink)` or `DeeplinkLaunchFailed(reason)`.

If an installed app is missing, check its OS support, the Android package or iOS query scheme and the merged platform file. Rebuild the host after changing either file. On success, inspect `route` to tell a store from a web destination. `usedFallback` is false for an explicit store redirect. A platform error can arise from a missing plugin registration or a failed OS call. Attach `DeeplinkX(onAttempt: (event) { ... })` to observe route kinds and acceptance without capturing URIs, messages or coordinates.

## Migrating from 1.x

Replace `if (await launcher.launchAction(action))` with `if ((await launcher.launchAction(action)).succeeded)`. Move `fallbackToStore: true` from the provider constructor to `fallback: DeeplinkFallback.storeThenWeb` on the launch call. Replace `disableFallback: true` with `fallback: DeeplinkFallback.none`. Update overrides, mocks and callbacks to return `DeeplinkLaunchResult`. [Migration examples](doc/migration/v2.md)

## Android demo APKs

Choose the APK matching your device. ARM64 is the right choice for most modern Android phones and tablets.

| Architecture | Recommended for | Download |
|---|---|---|
| ARM64 (`arm64-v8a`) | Modern Android phones and tablets | [Download ARM64 APK](https://github.com/DeepLinkX/DeeplinkX/releases/latest/download/deeplink-x-demo-arm64-v8a.apk) |
| ARMv7 (`armeabi-v7a`) | Older 32-bit Android devices | [Download ARMv7 APK](https://github.com/DeepLinkX/DeeplinkX/releases/latest/download/deeplink-x-demo-armeabi-v7a.apk) |
| x86_64 | Compatible Android emulators and Chromebooks | [Download x86_64 APK](https://github.com/DeepLinkX/DeeplinkX/releases/latest/download/deeplink-x-demo-x86_64.apk) |

When opening a downloaded APK, Android may ask you to allow your browser or file manager to install unknown apps. Grant that permission only for the application you used to download the APK, then disable it again if you no longer need it.

Alongside the individual app and store detail screens, the example includes real-world flows for app updates, automatic store and map selection, support links, ratings, sharing, installation checks, meetings and communities, promoted app CTAs, and fallback-policy exploration.

[Provider guides and recipes](https://p-hatan.com/deeplink-x/) · [Report an issue or request a provider](https://github.com/DeepLinkX/DeeplinkX/issues) · [MIT license](LICENSE)
