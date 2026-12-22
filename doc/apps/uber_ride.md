# Add Uber, Lyft destinations

Preview a ride with explicit pickup and destination. Verify coordinates, labels and ride type. Stop before booking. The Uber custom URI does not fall back to a web session without the required client configuration. Lyft uses the same query for both handoffs.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| UberRide | Package HTTPS | Associated HTTPS | — | — | — | — |
| LyftRide | Native URI | Native URI | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(UberRide.preview(pickup:const Coordinate(latitude:35,longitude:51),destination:const Coordinate(latitude:36,longitude:52)));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.ubercab
* me.lyft.android

## Remaining checks

* Uber — Preview a ride with pickup and drop-off. Check coordinate pair, labels and ride product. Stop before booking.
* Lyft — Pickup, drop-off and ride type. Require a current public contract beyond historical SDK code. Do not request a ride.

## Other examples

```dart
await DeeplinkX().launchAction(LyftRide.preview(pickup:const Coordinate(latitude:35,longitude:51),destination:const Coordinate(latitude:36,longitude:52)));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [UberRide Android identity](https://play.google.com/store/apps/details?id=com.ubercab)
* [LyftRide Android identity](https://play.google.com/store/apps/details?id=me.lyft.android)
* [Uber](https://developer.uber.com/docs/riders/ride-requests/tutorials/deep-links/introduction)
* [Lyft](https://github.com/lyft/Lyft-iOS-sdk/blob/master/Sources/LyftUI/LyftDeepLink.swift)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
