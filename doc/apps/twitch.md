# Add Twitch, Vimeo destinations

Open a live channel or on-demand video. Verify channel versus video ID and preserve private video tokens.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Twitch | Native URI | Native URI | — | — | — | HTTPS |
| Vimeo | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Twitch.openChannel(channel: 'example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* tv.twitch.android.app
* com.vimeo.android.videoapp

Use `Vimeo.openVideo(videoId: '123456')` for a public video with no start position. Supply a whole-second `offset` when needed. Pass a full provider-issued unlisted URL to `Vimeo.openUnlistedVideo(link: issuedLink)`. Keep its access hash out of logs. [Vimeo video privacy](https://help.vimeo.com/hc/en-us/articles/12426199699985-About-video-privacy-settings) checked 31 December 2026.

## Device checks

* Twitch — Channel, VOD and game directory. Validate numeric video IDs separately from channel names. Check offline channels.
* Vimeo — Video and timestamp. Preserve any unlisted access component and redact it from logs.

## Other examples

```dart
await DeeplinkX().launchAction(Vimeo.openVideo(videoId: '123456', offset: const Duration(seconds: 15)));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Twitch Android identity](https://play.google.com/store/apps/details?id=tv.twitch.android.app)
* [Vimeo Android identity](https://play.google.com/store/apps/details?id=com.vimeo.android.videoapp)
* [Twitch](https://dev.twitch.tv/docs/mobile-deeplinks)
* [Vimeo](https://help.vimeo.com/hc/en-us/articles/29627975792657-How-to-share-videos-with-different-privacy-settings)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Twitch.open()` · `twitch` · [Google Play](https://play.google.com/store/apps/details?id=tv.twitch.android.app) · [App Store](https://apps.apple.com/app/id460177396) · [Twitch](https://www.twitch.tv/)
* `Vimeo.open()` · `vimeo` · [Google Play](https://play.google.com/store/apps/details?id=com.vimeo.android.videoapp) · [App Store](https://apps.apple.com/app/id425194759) · [Vimeo](https://vimeo.com/)
