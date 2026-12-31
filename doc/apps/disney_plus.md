# Add Disney+, Bilibili destinations

Open a movie, series or episode. Verify region, access and exact episode. No assumed playback.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| DisneyPlus | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Bilibili | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(DisneyPlus.openTitle(contentId: 'entity-example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.disney.disneyplus
* com.bstar.intl

## Device checks

* Disney+ — Movie, show and episode link. Check region, profile selection and unavailable titles.
* Bilibili — Video, series and creator. Verify mainland and international editions separately.

## Other examples

```dart
await DeeplinkX().launchAction(Bilibili.openVideo(locale: 'en', videoId: '123'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [DisneyPlus Android identity](https://play.google.com/store/apps/details?id=com.disney.disneyplus)
* [Bilibili Android identity](https://play.google.com/store/apps/details?id=com.bstar.intl)
* [Disney+](https://help.disneyplus.com/en-GB/article/disneyplus-en-dz-sharing-content)
* [Bilibili](https://apps.apple.com/us/app/bilibili-anime-video-hd/id1517062289)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Bilibili.open()` · `bilibili` · [Google Play](https://play.google.com/store/apps/details?id=com.bstar.intl) · [Bilibili](https://www.bilibili.tv/)
* `DisneyPlus.open()` · `disney_plus` · [Google Play](https://play.google.com/store/apps/details?id=com.disney.disneyplus) · [App Store](https://apps.apple.com/app/id1446075923) · [Disney+](https://www.disneyplus.com/)
