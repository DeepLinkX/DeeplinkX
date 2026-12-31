# Add ForeFlight destinations

Preview an aviation route by airport and waypoints. Check ICAO identifiers, waypoint order and units. Do not file a flight plan. This is a map search. No altitude or speed assumptions, filing, or navigation commands.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| ForeFlightRoute | — | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(ForeFlightRoute.preview(departure:'KISM',arrival:'KSRQ',via:['OCF','NITTS']));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Device checks

* ForeFlight — Map route with waypoints. Check airport codes, waypoint order and units. Do not submit a flight plan.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [ForeFlight](https://foreflight.com/support/app-urls/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `ForeFlightRoute.open()` · `fore_flight_route` · [App Store](https://apps.apple.com/app/id333252638) · [ForeFlight](https://foreflight.com/)
