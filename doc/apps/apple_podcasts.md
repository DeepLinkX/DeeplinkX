# Add Apple Podcasts, Pocket Casts destinations

Open a show or episode at a requested time. Verify show and episode separately. Test zero, invalid and nonzero offsets.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| ApplePodcasts | — | Associated HTTPS | Native URI | — | — | HTTPS |
| PocketCasts | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(ApplePodcasts.openEpisode(storefront: 'us', slug: 'example', showId: '123', episodeId: '456'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* au.com.shiftyjelly.pocketcasts

Call `PocketCasts.openShow(shareId: 'example')` for a show. Omit `offset` on an episode to leave the player position unspecified. An explicit `Duration.zero` requests the beginning. Negative and fractional seconds are rejected. Apple Podcasts accepts show and episode identities only. Skip it when a start time is required. [Pocket Casts sharing](https://support.pocketcasts.com/knowledge-base/sharing-podcasts-and-episodes/) checked 31 December 2026.

## Device checks

* Apple Podcasts — Show, episode and timestamp. Check that a shared start time survives the handoff and that the episode opens in the correct storefront.
* Pocket Casts — Podcast, episode and time position. Test timestamp precision and missing episodes.

## Other examples

```dart
await DeeplinkX().launchAction(PocketCasts.openEpisode(episodeId: 'example', offset: const Duration(seconds: 30)));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [PocketCasts Android identity](https://play.google.com/store/apps/details?id=au.com.shiftyjelly.pocketcasts)
* [Apple Podcasts](https://support.apple.com/en-by/guide/iphone/iph47499bcb5/27/ios/27)
* [Pocket Casts](https://support.pocketcasts.com/knowledge-base/sharing-podcasts-and-episodes/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
