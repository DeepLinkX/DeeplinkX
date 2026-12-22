# Add NAVITIME, Transit destinations

Open stations and time-specific journeys. Distinguish departure and arrival, unsupported cities and Japan-specific editions. Pass the complete station or journey URL from the operator, including service date and time. No schedule calculation or station ID conversion.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| NavitimeJourney | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| TransitJourney | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(NavitimeJourney.openLink(link:Uri.parse('https://www.navitime.co.jp/poi?node=00006668')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.navitime.local.navitime
* com.thetransitapp.droid

## Remaining checks

* NAVITIME — Station, transit itinerary and driving route. Resolve Japan editions and station codes. Check departure versus arrival.
* Transit — Station, line and trip planning. Confirm outbound contract separately from partner data APIs. Test unsupported cities.

## Other examples

```dart
await DeeplinkX().launchAction(TransitJourney.openLink(link:Uri.parse('https://transitapp.com/en/region/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [NavitimeJourney Android identity](https://play.google.com/store/apps/details?id=com.navitime.local.navitime)
* [TransitJourney Android identity](https://play.google.com/store/apps/details?id=com.thetransitapp.droid)
* [NAVITIME](https://www.navitime.co.jp/)
* [Transit](https://resources.transitapp.com/article/397-on-demand-transit-api-guidelines)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
