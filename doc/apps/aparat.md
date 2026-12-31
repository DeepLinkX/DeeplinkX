# Add Aparat, Filimo destinations

Open a Persian video, channel, title or episode. Check watch versus embed and episode IDs. No upload or download flows.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Aparat | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Filimo | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Aparat.openVideo(videoId: 'example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.aparat
* com.aparat.filimo

## Device checks

* Aparat — Video, channel and Persian search. Distinguish a watch link from an embed or an upload.
* Filimo — Movie, series and episode. Verify content ID and regional access. Exclude downloads.

## Other examples

```dart
await DeeplinkX().launchAction(Filimo.openTitle(contentId: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Aparat](https://www.aparat.com/)
* [Filimo](https://www.filimo.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Aparat.open()` · `aparat` · [Aparat](https://www.aparat.com/) · [Official icon](https://cafebazaar.ir/app/com.aparat)
* `Filimo.open()` · `filimo` · [Filimo](https://www.filimo.com/) · [Provider artwork](https://www.filimo.com/asparagus/asp-r/dark/assets/favicon.ico)

## Destination selection

Pass the media ID for the individual episode to `Filimo.openEpisode(episodeId: id)`. An episode number or a series ID cannot select the episode. See the [provider sitemap](https://www.filimo.com/sitemap_1.xml) and [episode example](https://www.filimo.com/m/nksv6). No automatic playback or series-to-episode lookup. Checked 31 December 2026.
