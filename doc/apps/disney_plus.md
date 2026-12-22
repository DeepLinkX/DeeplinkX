# Add Disney+, Bilibili destinations

Open a movie, series or episode. Verify region, access and exact episode. No assumed playback.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| DisneyPlus | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Bilibili | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(DisneyPlus.openLink(link:Uri.parse('https://www.disneyplus.com/browse/entity-example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.disney.disneyplus
* com.bstar.intl

## Remaining checks

* Disney+ — Movie, show and episode link. Check region, profile selection and unavailable titles.
* Bilibili — Video, series and creator. Verify mainland and international editions separately.

## Other examples

```dart
await DeeplinkX().launchAction(Bilibili.openLink(link:Uri.parse('https://www.bilibili.tv/en/video/123')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [DisneyPlus Android identity](https://play.google.com/store/apps/details?id=com.disney.disneyplus)
* [Bilibili Android identity](https://play.google.com/store/apps/details?id=com.bstar.intl)
* [Disney+](https://help.disneyplus.com/en-GB/article/disneyplus-en-dz-sharing-content)
* [Bilibili](https://apps.apple.com/us/app/bilibili-anime-video-hd/id1517062289)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
