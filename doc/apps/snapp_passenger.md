# Add Snapp, TAPSI destinations

Preview a passenger trip with two endpoints. Keep courier and driver modes separate. No booking or dispatch. Use passenger links provided by each service. Example paths are synthetic. No public coordinate builder was established. Check both endpoints on device before releasing.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| SnappPassenger | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| TapsiPassenger | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(SnappPassenger.openRidePreview(link:Uri.parse('https://app.snapp.taxi/ride/example')));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* cab.snapp.passenger
* taxi.tap30.passenger

## Device checks

* Snapp — Open passenger app and preview ride endpoints. Verify city and product. Driver and passenger clients are separate.
* TAPSI — Open passenger app and preview a destination. Check trip versus courier. Do not dispatch a driver.

## Other examples

```dart
await DeeplinkX().launchAction(TapsiPassenger.openRidePreview(link:Uri.parse('https://app.tapsi.cab/ride/example')));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Snapp passenger](https://myket.ir/app/cab.snapp.passenger)
* [TAPSI passenger](https://myket.ir/app/taxi.tap30.passenger)
* [Snapp](https://snapp.ir/)
* [TAPSI](https://tapsi.ir/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
