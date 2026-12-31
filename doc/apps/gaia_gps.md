# Add Gaia GPS, Strava destinations

Open a waypoint, track, activity or route. Check visibility and object type. Never infer directions from an activity.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| GaiaGps | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Strava | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(GaiaGps.openPublicMap(shareId: 'example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.trailbehind.android.gaiagps.pro
* com.strava

## Device checks

* Gaia GPS — Shared waypoint, route, track and area. Preserve the object type. Test revoked access without importing data.
* Strava — Activity, athlete and shared route. Check privacy and redirects. A recorded activity is distinct from a navigable route.

## Other examples

```dart
await DeeplinkX().launchAction(Strava.openRoute(routeId: '1234'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [GaiaGps Android identity](https://play.google.com/store/apps/details?id=com.trailbehind.android.gaiagps.pro)
* [Strava Android identity](https://play.google.com/store/apps/details?id=com.strava)
* [Gaia GPS](https://help.gaiagps.com/hc/en-us/articles/360020351033-Share-your-Tracks-Routes-Waypoints-and-Areas-on-gaiagps-com)
* [Strava](https://support.strava.com/en-us/articles/15401717-how-do-i-get-and-share-links-from-strava)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `GaiaGps.open()` · `gaia_gps` · [Google Play](https://play.google.com/store/apps/details?id=com.trailbehind.android.gaiagps.pro) · [App Store](https://apps.apple.com/app/id1201979492) · [Gaia GPS](https://www.gaiagps.com/)
* `Strava.open()` · `strava` · [Google Play](https://play.google.com/store/apps/details?id=com.strava) · [App Store](https://apps.apple.com/app/id426826309) · [Strava](https://www.strava.com/)

## Destination selection

Use `GaiaGps.openTrack(link: trackUri)` or `GaiaGps.openWaypoint(link: waypointUri)` with a public share issued by Gaia GPS. Both use the same public path. A share ID does not encode object type. Check the visibility and actual object in Gaia GPS. See [sharing instructions](https://help.gaiagps.com/hc/en-us/articles/360020351033-Share-your-Tracks-Routes-Waypoints-and-Areas-on-gaiagps-com). Checked 31 December 2026.
