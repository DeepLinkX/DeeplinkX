# Add NAVITIME, Transit destinations

Open stations and time-specific journeys. Distinguish departure and arrival, unsupported cities and Japan-specific editions. Pass the complete station or journey URL from the operator, including service date and time. No schedule calculation or station ID conversion.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| NavitimeJourney | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| TransitJourney | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(NavitimeJourney.openPoint(nodeId: '00006668'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.navitime.local.navitime
* com.thetransitapp.droid

## Device checks

* NAVITIME — Station, transit itinerary and driving route. Resolve Japan editions and station codes. Check departure versus arrival.
* Transit — Station, line and trip planning. Confirm outbound contract separately from partner data APIs. Test unsupported cities.

## Other examples

```dart
await DeeplinkX().launchAction(TransitJourney.openRegion(region: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [NavitimeJourney Android identity](https://play.google.com/store/apps/details?id=com.navitime.local.navitime)
* [TransitJourney Android identity](https://play.google.com/store/apps/details?id=com.thetransitapp.droid)
* [NAVITIME](https://www.navitime.co.jp/)
* [Transit](https://resources.transitapp.com/article/397-on-demand-transit-api-guidelines)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `NavitimeJourney.open()` · `navitime_journey` · [Google Play](https://play.google.com/store/apps/details?id=com.navitime.local.navitime) · [App Store](https://apps.apple.com/app/id365876050) · [NAVITIME](https://www.navitime.co.jp/)
* `TransitJourney.open()` · `transit_journey` · [Google Play](https://play.google.com/store/apps/details?id=com.thetransitapp.droid) · [App Store](https://apps.apple.com/app/id498151501) · [Transit](https://transitapp.com/)
