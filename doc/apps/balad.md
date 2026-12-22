# Balad

Experimental. Balad targets com.baladmaps on Android. Browser fallback for no actions. Add the package to Android queries and any iOS scheme to LSApplicationQueriesSchemes. Check missing handlers, overlapping editions and the exact coordinates on a real device before release. Never infer route acceptance from an installed app.

## View map and Directions with coordinates

```dart
await DeeplinkX().launchAction(Balad.view(coordinate:const Coordinate(latitude:35,longitude:51)));
await DeeplinkX().launchAction(Balad.directionsWithCoords(destination:const Coordinate(latitude:35,longitude:51)));
await DeeplinkX().launchAction(Balad.search(query:'کافه & A'));
```

[Configuration, limitations and first-party sources checked on 22 December 2026](../guides/x15.md)
