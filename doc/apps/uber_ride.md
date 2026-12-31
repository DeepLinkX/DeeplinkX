# Add Uber, Lyft destinations

Preview a ride with explicit pickup and destination. Verify coordinates, labels and ride type. Stop before booking. The Uber custom URI does not fall back to a web session without the required client configuration. Lyft uses the same query for both handoffs.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| UberRide | Package HTTPS | Associated HTTPS | — | — | — | — |
| LyftRide | Native URI | Native URI | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(UberRide.preview(pickup:const Coordinate(latitude:35,longitude:51),destination:const Coordinate(latitude:36,longitude:52)));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.ubercab
* me.lyft.android

## Device checks

* Uber — Preview a ride with pickup and drop-off. Check coordinate pair, labels and ride product. Stop before booking.
* Lyft — Pickup, drop-off and ride type. Require a current public contract beyond historical SDK code. Do not request a ride.

## Other examples

```dart
await DeeplinkX().launchAction(LyftRide.preview(pickup:const Coordinate(latitude:35,longitude:51),destination:const Coordinate(latitude:36,longitude:52)));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [UberRide Android identity](https://play.google.com/store/apps/details?id=com.ubercab)
* [LyftRide Android identity](https://play.google.com/store/apps/details?id=me.lyft.android)
* [Uber](https://developer.uber.com/docs/riders/ride-requests/tutorials/deep-links/introduction)
* [Lyft](https://github.com/lyft/Lyft-iOS-sdk/blob/master/Sources/LyftUI/LyftDeepLink.swift)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `LyftRide.open()` · `lyft_ride` · [Google Play](https://play.google.com/store/apps/details?id=me.lyft.android) · [App Store](https://apps.apple.com/app/id529379082) · [Lyft](https://www.lyft.com/)
* `UberRide.open()` · `uber_ride` · [Google Play](https://play.google.com/store/apps/details?id=com.ubercab) · [App Store](https://apps.apple.com/app/id368677368) · [Uber](https://m.uber.com/)
