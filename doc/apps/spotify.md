# Add Spotify, Apple Music, YouTube Music destinations

Open a track, album or playlist in the chosen service. Preserve track selection and storefront. Test with both YouTube editions installed.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Spotify | Package HTTPS | Associated HTTPS | Native URI | Native URI | Native URI | HTTPS |
| AppleMusic | Package HTTPS | Associated HTTPS | Native URI | — | — | HTTPS |
| YouTubeMusic | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Spotify.openLink(link:Uri.parse('https://open.spotify.com/track/0123456789012345678901')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.spotify.music
* com.apple.android.music
* com.google.android.apps.youtube.music

## Remaining checks

* Spotify — Track, album, artist, playlist, show and episode. Validate resource type and ID. Check desktop URI and mobile app links separately.
* Apple Music — Song, album, playlist and artist. Preserve storefront and song selection within an album.
* YouTube Music — Track and playlist. Test with YouTube also installed. Never treat a generic YouTube result as a named Music launch.

## Other examples

```dart
await DeeplinkX().launchAction(AppleMusic.openLink(link:Uri.parse('https://music.apple.com/us/album/example/123?i=456')));
await DeeplinkX().launchAction(YouTubeMusic.openLink(link:Uri.parse('https://music.youtube.com/watch?v=example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Spotify Android identity](https://play.google.com/store/apps/details?id=com.spotify.music)
* [AppleMusic Android identity](https://play.google.com/store/apps/details?id=com.apple.android.music)
* [YouTubeMusic Android identity](https://play.google.com/store/apps/details?id=com.google.android.apps.youtube.music)
* [Spotify](https://developer.spotify.com/documentation/ios/tutorials/content-linking)
* [Apple Music](https://support.apple.com/en-lamr/guide/music-web/-apdm0783785d/web)
* [YouTube Music](https://support.google.com/youtubemusic/answer/9198182?hl=en-asl)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
