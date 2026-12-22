# Add Gaia GPS, Strava destinations

Open a waypoint, track, activity or route. Check visibility and object type. Never infer directions from an activity.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| GaiaGps | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Strava | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(GaiaGps.openLink(link:Uri.parse('https://www.gaiagps.com/public/example/')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.trailbehind.android.gaiagps.pro
* com.strava

## Remaining checks

* Gaia GPS — Shared waypoint, route, track and area. Preserve the object type. Test revoked access without importing data.
* Strava — Activity, athlete and shared route. Check privacy and redirects. A recorded activity is distinct from a navigable route.

## Other examples

```dart
await DeeplinkX().launchAction(Strava.openLink(link:Uri.parse('https://www.strava.com/routes/1234')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [GaiaGps Android identity](https://play.google.com/store/apps/details?id=com.trailbehind.android.gaiagps.pro)
* [Strava Android identity](https://play.google.com/store/apps/details?id=com.strava)
* [Gaia GPS](https://help.gaiagps.com/hc/en-us/articles/360020351033-Share-your-Tracks-Routes-Waypoints-and-Areas-on-gaiagps-com)
* [Strava](https://support.strava.com/en-us/articles/15401717-how-do-i-get-and-share-links-from-strava)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
