# Add Trucker Path destinations

Open a truck route with ordered stops. Require explicit consent for immediate navigation. Never substitute a car route. Call only after user confirmation. Navigation can begin immediately.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| TruckerPath | Native URI | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(TruckerPath.navigate(confirmed:true,start:const Coordinate(latitude:35,longitude:51),destination:const Coordinate(latitude:36,longitude:52),via:[const Coordinate(latitude:35,longitude:51),const Coordinate(latitude:36,longitude:52)]));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.sixdays.truckerpath

## Remaining checks

* Trucker Path — Truck route with ordered stops. Check fleet access and whether launch starts navigation immediately. Require explicit navigation intent.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [TruckerPath Android identity](https://play.google.com/store/apps/details?id=com.sixdays.truckerpath)
* [Trucker Path](https://fleetnavigation.truckerpath.com/hc/en-us/articles/36365453406989-Creating-A-Deep-Link-For-Drivers-To-Open-Routes-Within-The-Trucker-Path-App)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
