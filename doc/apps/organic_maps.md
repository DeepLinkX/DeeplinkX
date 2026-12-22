# Organic Maps

Experimental. Organic Maps targets app.organicmaps and iOS via om. Browser fallback for view, directionsWithCoords, search. Add the package to Android queries and any iOS scheme to LSApplicationQueriesSchemes. Check missing handlers, overlapping editions and the exact coordinates on a real device before release. Never infer route acceptance from an installed app.

## View map and Directions with coordinates

```dart
await DeeplinkX().launchAction(OrganicMaps.view(coordinate:const Coordinate(latitude:35,longitude:51),label:'A & B'));
await DeeplinkX().launchAction(OrganicMaps.directionsWithCoords(destination:const Coordinate(latitude:35,longitude:51),origin:const Coordinate(latitude:36,longitude:52)));
await DeeplinkX().launchAction(OrganicMaps.search(query:'کافه & A'));
```

[Configuration, limitations and first-party sources checked on 22 December 2026](../guides/x12.md)
