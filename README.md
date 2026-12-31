# DeeplinkX

<img align="right" src="https://raw.githubusercontent.com/DeepLinkX/DeeplinkX/master/images/deeplink_x_logo.jpg" width="80" alt="DeeplinkX logo">

**One Flutter API. 46 apps. 7 app stores. 6 platforms.**

Open chats, profiles, videos, meetings, directions and store listings with type-safe Dart actions.

DeeplinkX builds the outgoing deep links and checks which apps are available. You choose the fallback and see which route the platform accepted.

[![pub package](https://img.shields.io/pub/v/deeplink_x.svg)](https://pub.dev/packages/deeplink_x)
[![Test coverage](https://coveralls.io/repos/github/DeepLinkX/DeeplinkX/badge.svg)](https://github.com/DeepLinkX/DeeplinkX/actions/workflows/coveralls.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://github.com/DeepLinkX/DeeplinkX/blob/master/LICENSE)

**[Install DeeplinkX](#quick-start)** · [Try the live demo](https://deeplinkx.github.io/DeeplinkX/) · [Explore apps and stores](#supported-apps-and-stores)

## Why DeeplinkX?

- **One API across apps.** Pass the action to `launchAction`. DeeplinkX handles URL schemes and platform differences.
- **Map selection.** [List installed maps](#check-installed-apps) or [try Google Maps, Apple Maps and Waze](#get-directions-with-multiple-map-apps) in order.
- **One update button.** Let DeeplinkX choose between your [Play Store and App Store listings](#open-a-play-store-or-app-store-listing).
- **Configurable fallback.** Try the [web, a store, both or neither](#fallback-behavior) and [inspect the result](#handling-launch-results).
- **Automatic setup.** Generate Android and iOS visibility declarations for selected apps.
- **Testable launches.** [Preview routes](#preview-a-launch) and [simulate outcomes](#testing-and-troubleshooting) without opening another app.

## Quick start

### 1. Install

```sh
flutter pub add deeplink_x
```

DeeplinkX 2.x requires Flutter 3.50.0+ and Dart 3.14.0+.

### 2. Configure your apps

Choose the [provider IDs](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/README.md) you need. The CLI reads both `AndroidManifest.xml` and `Info.plist`. If you have only one, follow the [manual setup](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/getting-started.md#manual-setup). Skip this step for desktop or web only.

Preview the configuration for the four examples below from your Flutter app root.

```sh
dart run deeplink_x:configure --apps instagram,youtube,zoom,whatsapp --dry-run
```

Apply the changes, then rebuild your app.

```sh
dart run deeplink_x:configure --apps instagram,youtube,zoom,whatsapp
```

### 3. Launch an action

Call each function from a separate button. Supply your own username, video ID, meeting ID or international phone number (digits only).

```dart
import 'package:deeplink_x/deeplink_x.dart';

final launcher = DeeplinkX();

Future<DeeplinkLaunchResult> openProfile(String username) =>
    launcher.launchAction(Instagram.openProfile(username: username));

Future<DeeplinkLaunchResult> watchVideo(String videoId) =>
    launcher.launchAction(YouTube.openVideo(videoId: videoId));

Future<DeeplinkLaunchResult> joinMeeting(String meetingId) =>
    launcher.launchAction(Zoom.joinMeeting(meetingId: meetingId));

Future<DeeplinkLaunchResult> startChat(String phoneNumber) =>
    launcher.launchAction(WhatsApp.chat(phoneNumber: phoneNumber));
```

By default, DeeplinkX tries the action’s web link when the native app cannot open it. A successful [launch result](#handling-launch-results) confirms the handoff. The user still decides whether to send a message or join a meeting.

## See it in action

<img src="https://raw.githubusercontent.com/DeepLinkX/DeeplinkX/master/images/previews/01_instagram_profile.gif" width="160" alt="DeeplinkX opens the official Instagram profile in Instagram"> <img src="https://raw.githubusercontent.com/DeepLinkX/DeeplinkX/master/images/previews/04_store_redirect.gif" width="160" alt="Update App opens the Telegram Messenger listing in the iOS App Store"> <img src="https://raw.githubusercontent.com/DeepLinkX/DeeplinkX/master/images/previews/03_web_fallback.gif" width="160" alt="With Facebook unavailable, Safari shows Facebook’s sign-in page and the example confirms the web fallback">

Watch DeeplinkX open an **Instagram profile**, redirect to the **App Store**, and fall back to **Safari** when Facebook is unavailable. Recorded on an iPhone 13 Pro Max.

[Apple Maps directions](https://github.com/DeepLinkX/DeeplinkX/blob/master/images/previews/02_apple_maps.gif) · [Telegram profile](https://github.com/DeepLinkX/DeeplinkX/blob/master/images/previews/05_telegram_profile.gif) · [YouTube video](https://github.com/DeepLinkX/DeeplinkX/blob/master/images/previews/06_youtube_video.gif)

[Try the live demo](https://deeplinkx.github.io/DeeplinkX/) · [Download Android APKs](#android-demo-apks)

## Common use cases

Use the [quick-start import](#3-launch-an-action) and run each example inside an `async` function. Add any extra [provider IDs](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/README.md) to `--apps` or `--stores`.

### Open a Slack channel

Replace the workspace and channel IDs with your own.

```dart
await DeeplinkX().launchAction(
  Slack.openChannel(teamId: 'T00000000', channelId: 'C00000000'),
);
```

### Open a Telegram conversation

```dart
await DeeplinkX().launchAction(
  Telegram.sendMessage(username: 'example_user', message: 'Hello!'),
);
```

### Get directions with multiple map apps

Try Google Maps, Apple Maps and Waze in order.

```dart
const destination = Coordinate(latitude: 52.5163, longitude: 13.3777);
await DeeplinkX().launchMapDirectionsWithCoordsAction(
  actions: [
    GoogleMaps.directionsWithCoords(destination: destination),
    AppleMaps.directionsWithCoords(destination: destination),
    GoogleMapsGo.directionsWithCoords(destination: destination),
    OsmAndPlus.directionsWithCoords(destination: destination),
    PetalMaps.directionsWithCoords(destination: destination,origin:const Coordinate(latitude:36,longitude:52)),
    MapsMe.directionsWithCoords(destination: destination,origin:const Coordinate(latitude:36,longitude:52)),
    Waze.directionsWithCoords(destination: destination),
  ],
);
```

### Open a Play Store or App Store listing

Replace the sample identifiers with your own. DeeplinkX tries compatible listings in order.

```dart
await DeeplinkX().redirectToStore(
  storeActions: [
    PlayStore.openAppPage(packageName: 'com.example.shop'),
    IOSAppStore.openAppPage(appId: '123456789', appName: 'shop'),
  ],
);
```

### Open the running Android app’s listing

Read the installed build’s package name once and reuse it across stores.

```dart
final launcher = DeeplinkX();
if (launcher.currentPlatform == PlatformType.android) {
  final packageName = await CurrentAppPage.packageName();
  await launcher.redirectToStore(storeActions: [
    PlayStore.openAppPage(packageName: packageName),
    AndroidMarket.openAppPage(packageName: packageName),
  ]);
}
```

Cafe Bazaar, Myket and Huawei AppGallery also accept this package name. AppGallery requires a separate `appId`. See [lookup errors and store selection](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/guides/launching.md#current-android-app) and [migrating from store_redirect](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/migration/store_redirect.md).

### Check installed apps

```dart
final launcher = DeeplinkX();
final hasWaze = await launcher.isAppInstalled(Waze());
final installed = await launcher.filterInstalledApps([
  GoogleMaps(),
  Waze(),
]);
```

The list preserves your order. Missing visibility declarations can hide installed apps.

### Generate a shareable link

```dart
final company = LinkedIn.openCompany(companyId: 'linkedin');
final Uri? link = DeeplinkX().webLink(company);
```

Handle `null` when no public HTTPS link exists. A shareable link does not guarantee automatic web fallback.

### Preview a launch

```dart
final search = Waze.search(query: 'coffee');
final routes = DeeplinkX().preview(search);
```

Previews list possible routes without checking installation. For example, `Waze.search` has a shareable URL but no automatic web fallback.

### Custom apps and Android intents

| Task | Guide |
| --- | --- |
| Open a custom application | [CustomApp and custom URL schemes](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/guides/launching.md#selection-and-custom-providers) |
| Launch an Android intent | [androidIntents and AndroidIntentOption](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/guides/android-intents.md) |

## Fallback behavior

Set `fallback` on an app, action or map launch. DeeplinkX [tries the native app first](https://github.com/DeepLinkX/DeeplinkX/blob/master/images/how_it_works.png) and skips unavailable routes.

| Policy | App | Store | Web |
| --- | :---: | :---: | :---: |
| `webOnly` (default) | 1st | — | 2nd |
| `none` | 1st | — | — |
| `storeOnly` | 1st | 2nd | — |
| `storeThenWeb` | 1st | 2nd | 3rd |

To try the YouTube store listing before opening the video in a browser, add `--stores play_store,ios_app_store` to the configuration commands above.

```dart
final result = await DeeplinkX().launchAction(
  YouTube.openVideo(videoId: 'dQw4w9WgXcQ'),
  fallback: DeeplinkFallback.storeThenWeb,
);
```

- **Web fallback** uses the action’s own HTTPS link for `launchAction`. Only `launchApp` can fall back to the app website automatically.
- **Map launches** try every native candidate first. With `storeThenWeb`, DeeplinkX then tries the first candidate’s stores and web link before considering the next candidate’s fallbacks.

## Handling launch results

All seven launch methods return `Future<DeeplinkLaunchResult>`. Use `succeeded` for a simple check on the `result` above.

```dart
if (result.succeeded) {
  // The platform accepted the launch.
}
```

Match the result to see the accepted route, whether it was a fallback, or why the launch failed.

```dart
String launchStatus(DeeplinkLaunchResult result) => switch (result) {
  DeeplinkLaunchSucceeded(:final route, usedFallback: true) =>
    'Fallback via ${route.name}',
  DeeplinkLaunchSucceeded(:final route) => 'Opened via ${route.name}',
  DeeplinkLaunchFailed(:final reason) => 'Launch failed: ${reason.name}',
};
```

| Field | Meaning |
| --- | --- |
| `succeeded` | Whether the platform accepted a route. |
| `selectedCandidate` | On success, the original app or action. |
| `route` | On success, the accepted route. |
| `usedFallback` | On success, whether a store or web fallback was used. |
| `reason` | On failure, why no route succeeded. |

With `redirectToStore`, a native store is the primary destination (`usedFallback: false`). If you enable web fallback and an HTTPS listing succeeds, `usedFallback` is true. See [launch methods, route eligibility and failures](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/guides/launching.md).

## Supported apps and stores

**[Find every action, CLI ID and setup guide in the provider index](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/README.md)**

### Social, messaging and content (17)

[CapCut](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/capcut.md) ·
[ChatGPT](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/chatgpt.md) ·
[Facebook](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/facebook.md) ·
[Instagram](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/instagram.md) ·
[LinkedIn](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/linkedin.md) ·
[Netflix](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/netflix.md) ·
[Pinterest](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/pinterest.md) ·
[Slack](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/slack.md) ·
[Snapchat](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/snapchat.md) ·
[Telegram](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/telegram.md) ·
[Temu](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/temu.md) ·
[Threads](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/threads.md) ·
[TikTok](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/tiktok.md) ·
[Twitter](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/twitter.md) ·
[WhatsApp](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/whatsapp.md) ·
[YouTube](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/youtube.md) ·
[Zoom](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/zoom.md)

### Navigation and maps (29)

[2GIS](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/2gis.md) ·
[Air Navigation Pro](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/air_navigation_pro.md) ·
[Amap](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/amap.md) ·
[Apple Maps](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/apple_maps.md) ·
[Baidu Maps](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/baidu_maps.md) ·
[Citymapper](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/citymapper.md) ·
[CoPilot](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/copilot.md) (Truck license required for URL launches) ·
[Google Maps](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/google_maps.md) ·
[HERE WeGo](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/here_wego.md) ·
[KakaoMap](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/kakao_map.md) ·
[Mappls](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/mappls.md) ·
[Mapy.com](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/mapy_cz.md) ·
[Moovit](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/moovit.md) ·
[NAVER Map](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/naver_map.md) ·
[Neshan](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/neshan.md) ·
[Google Maps Go](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/google_maps_go.md) ·
[OsmAnd+](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/osm_and_plus.md) ·
[Petal Maps](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/petal_maps.md) ·
[MAPS.ME](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/maps_me.md) ·
[OsmAnd](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/osmand.md) ·
[Sygic](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/sygic.md) ·
[Sygic Truck](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/sygic_truck.md) ·
[Tencent Maps](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/tencent_maps.md) ·
[TMAP](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/tmap.md) ·
[TomTom GO Expert](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/tomtom_go_expert.md) ·
[TomTom GO Fleet](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/tomtom_go_fleet.md) ·
[Waze](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/waze.md) ·
[Yandex Maps](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/yandex_maps.md) ·
[Yandex Navigator](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/yandex_navigator.md)

### App stores (7)

[AppGallery](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/stores/huawei_app_gallery_store.md) ·
[Cafe Bazaar](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/stores/cafe_bazaar_store.md) ·
[iOS App Store](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/stores/ios_app_store.md) ·
[Mac App Store](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/stores/mac_app_store.md) ·
[Microsoft Store](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/stores/microsoft_store.md) ·
[Myket](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/stores/myket_store.md) ·
[Play Store](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/stores/play_store.md)

## Platform setup and minimum versions

Add only `deeplink_x`. Flutter selects the platform implementation. Native support and fallback options vary by provider.

DeeplinkX handles **outgoing deep links** from your Flutter app. Incoming links to your own screens use your app’s routing setup.

| Platform | Setup |
| --- | --- |
| Android | API 24+. Declare packages and intents in `<queries>`. |
| iOS | Declare query schemes in `Info.plist`. The example targets iOS 15+. |
| macOS | macOS 12+. Check provider support. |
| Windows and Linux | Check each provider’s native support and HTTPS fallback. |
| Web | Use actions with an eligible web fallback. |

Apps linked against iOS 15+ allow 50 entries in `LSApplicationQueriesSchemes`. The CLI warns above 45 and refuses merges above 50.

[Manual setup and dependency versions](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/getting-started.md) · [pubspec.yaml](https://github.com/DeepLinkX/DeeplinkX/blob/master/pubspec.yaml)

## Testing and troubleshooting

- **Missing app?** Check platform support and visibility declarations, then rebuild.
- **Unexpected destination?** Inspect `route` and `usedFallback`. Use `onAttempt` to trace attempts without logging messages, coordinates or URIs.
- **Testing offline?** Inject `FakeLauncher` to simulate installed, unavailable and rejected launches. [Runnable test and troubleshooting guide](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/guides/testing.md)

## Migration

[Compare package APIs and migration examples](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/migration/README.md). Check each guide’s platform limits before removing a dependency.

From 1.x, replace boolean launch checks with `result.succeeded`. Move `fallbackToStore: true` to `fallback: DeeplinkFallback.storeThenWeb` on the launch call. Replace `disableFallback: true` with `fallback: DeeplinkFallback.none`.

From 2.0.0, supply `route` when constructing `DeeplinkLaunchSucceeded` in mocks. [Migration examples](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/migration/v2.md)

## Documentation and resources

[Documentation index](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/README.md) · [API reference](https://pub.dev/documentation/deeplink_x/latest/) · [Example app](https://github.com/DeepLinkX/DeeplinkX/tree/master/example) · [LLM index](https://p-hatan.com/deeplink-x/llms.txt)

### DeeplinkX 2.x API quick reference

Use the first import in your app. In tests, add the second import to simulate a device with no installed providers.

```dart
import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';

final testLauncher = DeeplinkX(
  launcherUtil: FakeLauncher(
    PlatformType.android,
    installed: (_) => false,
  ),
);
```

| Task | Dart API |
| --- | --- |
| Open an app or action | `launchApp` or `launchAction` |
| Open a listing | `redirectToStore` |
| Read the result | `DeeplinkLaunchResult` |
| Check success | `result.succeeded` |
| Set fallback | Pass `fallback` on the call |

The default is `DeeplinkFallback.webOnly`. Configure visibility with `dart run deeplink_x:configure` and the [provider IDs](https://github.com/DeepLinkX/DeeplinkX/blob/master/doc/apps/README.md).

### Android demo APKs

[ARM64](https://github.com/DeepLinkX/DeeplinkX/releases/latest/download/deeplink-x-demo-arm64-v8a.apk) (most phones) · [ARMv7](https://github.com/DeepLinkX/DeeplinkX/releases/latest/download/deeplink-x-demo-armeabi-v7a.apk) (32-bit devices) · [x86_64](https://github.com/DeepLinkX/DeeplinkX/releases/latest/download/deeplink-x-demo-x86_64.apk) (compatible emulators and Chromebooks)

## Contributing and license

Using DeeplinkX in your app? [Star DeeplinkX on GitHub](https://github.com/DeepLinkX/DeeplinkX) or [request a new provider](https://github.com/DeepLinkX/DeeplinkX/issues/new/choose). Include the platform, desired action and official link documentation with your request.

[Report a bug](https://github.com/DeepLinkX/DeeplinkX/issues/new/choose) · [Contribution guidelines](https://github.com/DeepLinkX/DeeplinkX/blob/master/AGENTS.md) · [MIT license](https://github.com/DeepLinkX/DeeplinkX/blob/master/LICENSE)


## Add Google Maps Go, OsmAnd+, Petal Maps and MAPS.ME actions

[Usage and platform limits](doc/guides/n1.md)

```dart
await DeeplinkX().launchAction(GoogleMapsGo.view(coordinate:const Coordinate(latitude:35,longitude:51)));
await DeeplinkX().launchAction(GoogleMapsGo.directionsWithCoords(destination:const Coordinate(latitude:35,longitude:51)));
await DeeplinkX().launchAction(GoogleMapsGo.search(query:'کافه & A'));
```
