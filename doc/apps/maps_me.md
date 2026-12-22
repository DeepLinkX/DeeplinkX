# MAPS.ME

Experimental. MAPS.ME targets com.mapswithme.maps.pro and iOS via mapsme. Browser fallback for no actions. Add the package to Android queries and any iOS scheme to LSApplicationQueriesSchemes. Check missing handlers, overlapping editions and the exact coordinates on a real device before release. Never infer route acceptance from an installed app.

## View map and Directions with coordinates

```dart
await DeeplinkX().launchAction(MapsMe.view(coordinate:const Coordinate(latitude:35,longitude:51),label:'A & B'));
await DeeplinkX().launchAction(MapsMe.directionsWithCoords(destination:const Coordinate(latitude:35,longitude:51),origin:const Coordinate(latitude:36,longitude:52)));
```

[Configuration, limitations and first-party sources checked on 22 December 2026](../guides/n1.md)
