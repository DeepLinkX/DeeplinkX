# Add Komoot, AllTrails destinations

Open a shared trail, collection or custom route. Test offline and revoked links. Preserve route identity without importing it.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Komoot | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| AllTrails | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Komoot.openLink(link:Uri.parse('https://www.komoot.com/tour/1234')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* de.komoot.android
* com.alltrails.alltrails

## Remaining checks

* Komoot — Shared route, collection and highlight. Respect visibility. Preserve the shared route instead of rebuilding it as directions.
* AllTrails — Public trail and custom route. Test offline targets and private links. Exclude live tracking.

## Other examples

```dart
await DeeplinkX().launchAction(AllTrails.openLink(link:Uri.parse('https://www.alltrails.com/trail/us/california/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Komoot Android identity](https://play.google.com/store/apps/details?id=de.komoot.android)
* [AllTrails Android identity](https://play.google.com/store/apps/details?id=com.alltrails.alltrails)
* [Komoot](https://support.komoot.com/hc/en-us/articles/10331539580442-Share-and-embed-komoot-content)
* [AllTrails](https://support.alltrails.com/hc/en-us/articles/360019246111-How-to-share-a-trail)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
