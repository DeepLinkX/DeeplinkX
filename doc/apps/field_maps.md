# Add ArcGIS Field Maps, ArcGIS Navigator destinations

Open a field map or feature and a Navigator stop list. Respect portal access, feature identity and stop order. No edits or dispatch. Feature editing, portal credentials and automatic navigation are excluded.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| FieldMaps | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| ArcGisNavigator | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(FieldMaps.openMap(itemId:'5dce807aeb5c4b33bce767d278df9c3d'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.esri.fieldmaps
* com.esri.navigator

## Device checks

* ArcGIS Field Maps — Open a web map, center, search and inspect a feature. Verify portal, item ID and map access. Exclude creating or editing features.
* ArcGIS Navigator — Open a route with named stops. Validate start, stop order and map availability. Require a view equivalent before map selector inclusion.

## Other examples

```dart
await DeeplinkX().launchAction(ArcGisNavigator.stops(points:[const Coordinate(latitude:35,longitude:51),const Coordinate(latitude:36,longitude:52)]));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [FieldMaps Android identity](https://play.google.com/store/apps/details?id=com.esri.fieldmaps)
* [ArcGisNavigator Android identity](https://play.google.com/store/apps/details?id=com.esri.navigator)
* [ArcGIS Field Maps](https://doc.arcgis.com/en/field-maps/12.1/prepare-maps/deploy-your-map.htm)
* [ArcGIS Navigator](https://doc.arcgis.com/en/navigator/iphone/help/deploy.htm)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `ArcGisNavigator.open()` · `arc_gis_navigator` · [Google Play](https://play.google.com/store/apps/details?id=com.esri.navigator) · [App Store](https://apps.apple.com/app/id980973560) · [ArcGIS Navigator](https://navigator.arcgis.app/)
* `FieldMaps.open()` · `field_maps` · [Google Play](https://play.google.com/store/apps/details?id=com.esri.fieldmaps) · [App Store](https://apps.apple.com/app/id1515671684) · [ArcGIS Field Maps](https://fieldmaps.arcgis.app/)
