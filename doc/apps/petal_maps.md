# Petal Maps

Experimental. Petal Maps targets com.huawei.maps.app on Android. Browser fallback for directionsWithCoords. Add the package to Android queries and any iOS scheme to LSApplicationQueriesSchemes. Check missing handlers, overlapping editions and the exact coordinates on a real device before release. Never infer route acceptance from an installed app.

## View map and Directions with coordinates

```dart
await DeeplinkX().launchAction(PetalMaps.view(coordinate:const Coordinate(latitude:35,longitude:51)));
await DeeplinkX().launchAction(PetalMaps.directionsWithCoords(destination:const Coordinate(latitude:35,longitude:51),origin:const Coordinate(latitude:36,longitude:52)));
await DeeplinkX().launchAction(PetalMaps.search(query:'کافه & A'));
```

[Configuration, limitations and first-party sources checked on 22 December 2026](../guides/n1.md)
