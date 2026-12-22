# Add ArcGIS Field Maps, ArcGIS Navigator destinations

Open a field map or feature and a Navigator stop list. Respect portal access, feature identity and stop order. No edits or dispatch. Feature editing, portal credentials and automatic navigation are excluded.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| FieldMaps | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| ArcGisNavigator | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(FieldMaps.openMap(itemId:'5dce807aeb5c4b33bce767d278df9c3d'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.esri.fieldmaps
* com.esri.navigator

## Remaining checks

* ArcGIS Field Maps — Open a web map, center, search and inspect a feature. Verify portal, item ID and map access. Exclude creating or editing features.
* ArcGIS Navigator — Open a route with named stops. Validate start, stop order and map availability. Require a view equivalent before map selector inclusion.

## Other examples

```dart
await DeeplinkX().launchAction(ArcGisNavigator.stops(points:[const Coordinate(latitude:35,longitude:51),const Coordinate(latitude:36,longitude:52)]));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [FieldMaps Android identity](https://play.google.com/store/apps/details?id=com.esri.fieldmaps)
* [ArcGisNavigator Android identity](https://play.google.com/store/apps/details?id=com.esri.navigator)
* [ArcGIS Field Maps](https://doc.arcgis.com/en/field-maps/12.1/prepare-maps/deploy-your-map.htm)
* [ArcGIS Navigator](https://doc.arcgis.com/en/navigator/iphone/help/deploy.htm)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
