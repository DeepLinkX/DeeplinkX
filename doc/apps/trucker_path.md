# Add Trucker Path destinations

Open a truck route with ordered stops. Require explicit consent for immediate navigation. Never substitute a car route. Call only after user confirmation. Navigation can begin immediately.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| TruckerPath | Native URI | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(TruckerPath.navigate(confirmed:true,start:const Coordinate(latitude:35,longitude:51),destination:const Coordinate(latitude:36,longitude:52),via:[const Coordinate(latitude:35,longitude:51),const Coordinate(latitude:36,longitude:52)]));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.sixdays.truckerpath

## Device checks

* Trucker Path — Truck route with ordered stops. Check fleet access and whether launch starts navigation immediately. Require explicit navigation intent.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [TruckerPath Android identity](https://play.google.com/store/apps/details?id=com.sixdays.truckerpath)
* [Trucker Path](https://fleetnavigation.truckerpath.com/hc/en-us/articles/36365453406989-Creating-A-Deep-Link-For-Drivers-To-Open-Routes-Within-The-Trucker-Path-App)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `TruckerPath.open()` · `trucker_path` · [Google Play](https://play.google.com/store/apps/details?id=com.sixdays.truckerpath) · [App Store](https://apps.apple.com/app/id782746890) · [Trucker Path](https://truckerpath.com/)
