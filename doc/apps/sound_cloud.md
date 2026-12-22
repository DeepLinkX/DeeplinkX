# Add SoundCloud, PeerTube destinations

Open a public track, video or playlist. Preserve instance and creator identity. Reject expired private links.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| SoundCloud | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| PeerTube | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(SoundCloud.openLink(link:Uri.parse('https://soundcloud.com/example/track')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.soundcloud.android
* org.framasoft.peertube

## Remaining checks

* SoundCloud — Public track, artist and playlist. Check vanity paths and revoked private links.
* PeerTube — Video, channel and timestamp. Keep the selected instance and original video identifier.

## Other examples

```dart
await DeeplinkX().launchAction(PeerTube.openLink(instance:Uri.https('peertube.tv'),link:Uri.parse('https://peertube.tv/w/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [SoundCloud Android identity](https://play.google.com/store/apps/details?id=com.soundcloud.android)
* [PeerTube Android identity](https://play.google.com/store/apps/details?id=org.framasoft.peertube)
* [SoundCloud](https://help.soundcloud.com/hc/en-us/articles/115003452667-Sharing-a-public-track-or-playlist-within-SoundCloud)
* [PeerTube](https://docs.joinpeertube.org/use/watch-video)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
