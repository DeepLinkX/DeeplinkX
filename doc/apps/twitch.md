# Add Twitch, Vimeo destinations

Open a live channel or on-demand video. Verify channel versus video ID and preserve private video tokens.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Twitch | Native URI | Native URI | — | — | — | HTTPS |
| Vimeo | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Twitch.openLink(link:Uri.parse('https://www.twitch.tv/example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* tv.twitch.android.app
* com.vimeo.android.videoapp

## Remaining checks

* Twitch — Channel, VOD and game directory. Validate numeric video IDs separately from channel names. Check offline channels.
* Vimeo — Video and timestamp. Preserve any unlisted access component and redact it from logs.

## Other examples

```dart
await DeeplinkX().launchAction(Vimeo.openLink(link:Uri.parse('https://vimeo.com/123456#t=15s')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Twitch Android identity](https://play.google.com/store/apps/details?id=tv.twitch.android.app)
* [Vimeo Android identity](https://play.google.com/store/apps/details?id=com.vimeo.android.videoapp)
* [Twitch](https://dev.twitch.tv/docs/mobile-deeplinks)
* [Vimeo](https://help.vimeo.com/hc/en-us/articles/29627975792657-How-to-share-videos-with-different-privacy-settings)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
