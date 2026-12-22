# Add ForeFlight destinations

Preview an aviation route by airport and waypoints. Check ICAO identifiers, waypoint order and units. Do not file a flight plan. This is a map search. No altitude or speed assumptions, filing, or navigation commands.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| ForeFlightRoute | — | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(ForeFlightRoute.preview(departure:'KISM',arrival:'KSRQ',via:['OCF','NITTS']));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Remaining checks

* ForeFlight — Map route with waypoints. Check airport codes, waypoint order and units. Do not submit a flight plan.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [ForeFlight](https://foreflight.com/support/app-urls/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
