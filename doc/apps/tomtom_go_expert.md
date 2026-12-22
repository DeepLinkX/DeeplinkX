# TomTom GO Expert

Available on Android and iOS. `TomTomGoExpert.open()` opens the app. Use `view` for a coordinate or `directionsWithCoords` for a destination. On iOS both actions open the navigation endpoint. The optional view title applies to Android.

```dart
final result = await DeeplinkX().launchAction(
  TomTomGoExpert.directionsWithCoords(
    destination: const Coordinate(latitude: 52.5163, longitude: 13.3777),
  ),
  fallback: DeeplinkFallback.storeThenWeb,
);
```

## Configuration

Use `--apps tomtom_go_expert` with the configurator. Android targets `com.tomtom.gplay.navapp` using `geo:` or `google.navigation:`. The iOS query scheme is `tomtomgo`. The public website is the product landing page.

## Provider references

Checked on **2026-10-05** using these first-party sources:

* [TomTom: GO Navigation becoming GO Expert](https://help.tomtom.com/hc/en-gb/articles/29231703543314-GO-Navigation-becoming-GO-Expert-app) confirms the rebrand and continued car navigation.
* [Official Google Play listing](https://play.google.com/store/apps/details?id=com.tomtom.gplay.navapp) confirms the Android package and current branding; the example icon comes from this listing.
* [Official iOS App Store listing](https://apps.apple.com/us/app/tomtom-go-expert-truck-gps/id884963367) confirms the app ID and current brand.
* [Official product page](https://www.tomtom.com/navigation/mobile-apps/go-expert-app/) supplies the website fallback.
* [TomTom: syncing Plan.TomTom.com routes with GO Expert](https://help.tomtom.com/hc/en-us/articles/11508089162898-Syncing-Plan-TomTom-com-routes-with-the-GO-Expert-app) describes user-mediated account synchronisation, not a public coordinate deep-link API. Plan and save a route, enable sync, and sign in to the same TomTom account in the app.


Use the GO Expert provider for the renamed GO Navigation edition.

```dart
await DeeplinkX().launchAction(TomTomGoExpert.view(coordinate:const Coordinate(latitude:35,longitude:51)));
```
