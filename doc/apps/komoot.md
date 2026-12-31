# Add Komoot, AllTrails destinations

Open a shared trail, collection or custom route. Test offline and revoked links. Preserve route identity without importing it.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Komoot | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| AllTrails | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Komoot.openTour(tourId: '1234'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* de.komoot.android
* com.alltrails.alltrails

## Device checks

* Komoot — Shared route, collection and highlight. Respect visibility. Preserve the shared route instead of rebuilding it as directions.
* AllTrails — Public trail and custom route. Test offline targets and private links. Exclude live tracking.

## Other examples

```dart
await DeeplinkX().launchAction(AllTrails.openTrail(country: 'us', state: 'california', trail: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Komoot Android identity](https://play.google.com/store/apps/details?id=de.komoot.android)
* [AllTrails Android identity](https://play.google.com/store/apps/details?id=com.alltrails.alltrails)
* [Komoot](https://support.komoot.com/hc/en-us/articles/10331539580442-Share-and-embed-komoot-content)
* [AllTrails](https://support.alltrails.com/hc/en-us/articles/360019246111-How-to-share-a-trail)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `AllTrails.open()` · `all_trails` · [Google Play](https://play.google.com/store/apps/details?id=com.alltrails.alltrails) · [App Store](https://apps.apple.com/app/id405075943) · [AllTrails](https://www.alltrails.com/)
* `Komoot.open()` · `komoot` · [Google Play](https://play.google.com/store/apps/details?id=de.komoot.android) · [App Store](https://apps.apple.com/app/id447374873) · [Komoot](https://www.komoot.com/)
