# Google Maps Deeplinks

DeeplinkX provides support for Google Maps deep linking actions on iOS and Android.

## References

- [Android Intents](https://developer.android.com/guide/components/google-maps-intents)
- [iOS URL Scheme](https://developers.google.com/maps/documentation/urls/ios-urlscheme)
- [Google Maps URLs](https://developers.google.com/maps/documentation/urls/get-started)

## Available Actions

### Launch Google Maps App
```dart
final deeplinkX = DeeplinkX();
await deeplinkX.launchApp(GoogleMaps.open());
```

### View Map Action
```dart
await deeplinkX.launchAction(
  GoogleMaps.view(
    coordinate: const Coordinate(latitude: 37.4220, longitude: -122.0841),
    zoom: 14,
  ),
);
```

### Search Location Action
```dart
await deeplinkX.launchAction(
  GoogleMaps.search(query: 'Central Park, New York'),
);
```

### Directions Action
```dart
await deeplinkX.launchAction(
  GoogleMaps.directions(
    origin: 'Times Square, New York',
    destination: 'Statue of Liberty',
    mode: GoogleMapsTravelMode.transit,
  ),
);
```

### Directions with Coordinates Action
```dart
await deeplinkX.launchAction(
  GoogleMaps.directionsWithCoords(
    origin: const Coordinate(latitude: 40.7580, longitude: -73.9855),
    destination: const Coordinate(latitude: 40.6892, longitude: -74.0445),
    mode: GoogleMapsTravelMode.walking,
  ),
);
```

## Platform Configuration

### iOS
Add the following to your `ios/Runner/Info.plist` inside the `LSApplicationQueriesSchemes` array:
```xml
<string>comgooglemaps</string>
```

### Android
Add the following to your `android/app/src/main/AndroidManifest.xml` inside the `<queries>` tag:
```xml
<package android:name="com.google.android.apps.maps" />
```

## URL Schemes

### Native App Deep Links
- View map: `comgooglemaps://?center={lat},{lng}&zoom={zoom}`
- Search: `comgooglemaps://?q={query}`
- Directions: `comgooglemaps://?saddr={origin}&daddr={destination}&directionsmode={mode}`
- Directions with coordinates: `comgooglemaps://?saddr={origin_lat},{origin_lng}&daddr={dest_lat},{dest_lng}&directionsmode={mode}`

### Android Intent URIs
- View map: `geo:{lat},{lng}?z={zoom}`
- Search: `geo:0,0?q={query}`
- Directions: `https://www.google.com/maps/dir/?api=1&destination={destination}&origin={origin}&travelmode={mode}`
- Directions with coordinates: `https://www.google.com/maps/dir/?api=1&destination={dest_lat},{dest_lng}&origin={origin_lat},{origin_lng}&travelmode={mode}`

### Web Fallback URLs
- View map: `https://www.google.com/maps/@?api=1&map_action=map&center={lat},{lng}&zoom={zoom}`
- Search: `https://www.google.com/maps/search/?api=1&query={query}`
- Directions: `https://www.google.com/maps/dir/?api=1&destination={destination}&origin={origin}&travelmode={mode}`
- Directions with coordinates: `https://www.google.com/maps/dir/?api=1&destination={dest_lat},{dest_lng}&origin={origin_lat},{origin_lng}&travelmode={mode}`
- Directions from current location: `https://www.google.com/maps/dir/?api=1&destination=40.6892,-74.0445`

Google requires `api=1` on Maps URLs. Without it, the documented action parameters can be ignored. Coordinate destinations use latitude,longitude order; when `origin` is omitted, Google Maps starts from the user's current location.

## Supported Fallback Stores
When the Google Maps app is not installed, DeeplinkX can redirect users to download Google Maps from:

- iOS App Store
- Google Play Store

Enable fallback with the `DeeplinkFallback.storeThenWeb` launch policy when launching actions or apps.

## Fallback Behavior

1. Attempt to launch the Google Maps app if installed.
2. If not installed and the launch policy includes stores, redirect to the appropriate app store.
3. Only `webOnly` and `storeThenWeb` permit an automatic HTTPS fallback. The action must provide a fallback link.
4. Disable all fallbacks by setting `fallback: DeeplinkFallback.none`.

## Fallback Support for Actions

| Action                     | Store Fallback | Web Fallback |
| -------------------------- | -------------- | ------------ |
| Open app                   | ✔️ | ✔️ |
| View map                   | ✔️ | ✔️ |
| Search                     | ✔️ | ✔️ |
| Directions                 | ✔️ | ✔️ |
| Directions with coordinates| ✔️ | ✔️ |
| Directions with stops | ✔️ | ✔️ |
| Navigate | ✔️ | ✔️ |

## Get directions with stops

Android targets the Google Maps package. iOS first requests the native HTTPS link without opening a browser. On any platform the identical Google Maps URL is eligible when web fallback is enabled. Use one to three ordered stops for mobile compatibility.

```dart
await DeeplinkX().launchAction(GoogleMaps.directionsWithStops(destination:'San Francisco',stops:['San Jose','Palo Alto']));
```

## Navigate or preview a route

Android targets the Google Maps package. iOS first requests the native HTTPS link without opening a browser. On any platform the identical Google Maps URL is eligible when web fallback is enabled. Location availability determines whether the app shows navigation or a preview.

```dart
await DeeplinkX().launchAction(GoogleMaps.navigate(destination:'San Francisco'));

```

[Provider reference](https://developers.google.com/maps/documentation/urls/get-started) checked on 2026-12-22. Verify the destination on each supported device before release.
