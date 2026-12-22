# Google Maps Go

Experimental. Google Maps Go targets com.google.android.apps.mapslite on Android. Browser fallback for view, directionsWithCoords, search. Add the package to Android queries and any iOS scheme to LSApplicationQueriesSchemes. Check missing handlers, overlapping editions and the exact coordinates on a real device before release. Never infer route acceptance from an installed app.

## View map and Directions with coordinates

```dart
await DeeplinkX().launchAction(GoogleMapsGo.view(coordinate:const Coordinate(latitude:35,longitude:51)));
await DeeplinkX().launchAction(GoogleMapsGo.directionsWithCoords(destination:const Coordinate(latitude:35,longitude:51)));
await DeeplinkX().launchAction(GoogleMapsGo.search(query:'کافه & A'));
```

[Configuration, limitations and first-party sources checked on 22 December 2026](../guides/n1.md)
