# Add Spotify, Apple Music, YouTube Music destinations

Open a track, album or playlist in the chosen service. Preserve track selection and storefront. Test with both YouTube editions installed.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Spotify | Package HTTPS | Associated HTTPS | Native URI | Native URI | Native URI | HTTPS |
| AppleMusic | Package HTTPS | Associated HTTPS | Native URI | — | — | HTTPS |
| YouTubeMusic | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Spotify.openTrack(trackId: '0123456789012345678901'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.spotify.music
* com.apple.android.music
* com.google.android.apps.youtube.music

## Device checks

* Spotify — Track, album, artist, playlist, show and episode. Validate resource type and ID. Check desktop URI and mobile app links separately.
* Apple Music — Song, album, playlist and artist. Preserve storefront and song selection within an album.
* YouTube Music — Track and playlist. Test with YouTube also installed. Never treat a generic YouTube result as a named Music launch.

## Other examples

```dart
await DeeplinkX().launchAction(AppleMusic.openTrack(storefront: 'us', slug: 'example', albumId: '123', trackId: '456'));
await DeeplinkX().launchAction(YouTubeMusic.openTrack(trackId: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Spotify Android identity](https://play.google.com/store/apps/details?id=com.spotify.music)
* [AppleMusic Android identity](https://play.google.com/store/apps/details?id=com.apple.android.music)
* [YouTubeMusic Android identity](https://play.google.com/store/apps/details?id=com.google.android.apps.youtube.music)
* [Spotify](https://developer.spotify.com/documentation/ios/tutorials/content-linking)
* [Apple Music](https://support.apple.com/en-lamr/guide/music-web/-apdm0783785d/web)
* [YouTube Music](https://support.google.com/youtubemusic/answer/9198182?hl=en-asl)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `AppleMusic.open()` · `apple_music` · [Google Play](https://play.google.com/store/apps/details?id=com.apple.android.music) · [App Store](https://apps.apple.com/app/id1108187390) · [Apple Music](https://music.apple.com/)
* `Spotify.open()` · `spotify` · [Google Play](https://play.google.com/store/apps/details?id=com.spotify.music) · [App Store](https://apps.apple.com/app/id324684580) · [Spotify](https://open.spotify.com/)
* `YouTubeMusic.open()` · `you_tube_music` · [Google Play](https://play.google.com/store/apps/details?id=com.google.android.apps.youtube.music) · [App Store](https://apps.apple.com/app/id1017492454) · [YouTube Music](https://music.youtube.com/)

Spotify uses `com.spotify.client` for macOS installation checks. Verified against the installed app’s Info.plist on 31 December 2026. A bundle lookup cannot confirm which account or destination will open.

Apple Music uses `com.apple.Music` for macOS installation checks. Verified against the installed app’s Info.plist on 31 December 2026. A bundle lookup cannot confirm which account or destination will open.
