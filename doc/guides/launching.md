# Launch methods and fallback

| Method | Input |
| --- | --- |
| `launchApp` | A provider, such as `Telegram()` |
| `launchAction` | A provider action, such as `Telegram.openProfile(username: 'durov')` |
| `redirectToStore` | Ordered `storeActions` for your listing |
| `launchMapViewAction` | Ordered map actions for a coordinate |
| `launchMapSearchAction` | Ordered map search actions |
| `launchMapDirectionsAction` | Ordered navigation actions for an address |
| `launchMapDirectionsWithCoordsAction` | Ordered navigation actions for coordinates |

Each method returns `Future<DeeplinkLaunchResult>`. On success, `selectedCandidate` refers to the caller’s original provider or action. `route` records the accepted handoff. `usedFallback` is true when an automatic store or web route succeeded. An explicitly requested store is a primary destination. On failure, the reason is `platformError`, `launchRejected`, or `noEligibleRoute`, in decreasing priority.

For an app, action or map launch, pass a per-call `fallback`. The default, `webOnly`, uses an available web fallback. `none` stops after native routes. `storeOnly` considers compatible stores. `storeThenWeb` tries each candidate’s stores before its web fallback. Ordered map launches finish the native pass across all candidates first.

## Selection and custom providers

Use `await launcher.filterInstalledApps([GoogleMaps(), Waze()])` to build an ordered picker. Use `launcher.preview(action, fallback: policy)` to list possible routes before a launch. Use `previewActions(actions)` for an ordered map launch or `previewStores(stores)` for an explicit store redirect. Preview does no installation checks. Use `launcher.webLink(action)` for sharing and handle a null result when the action has no public HTTPS destination.

```dart
final app = CustomApp(
  website: Uri.https('example.org'),
  supportedPlatforms: [PlatformType.android, PlatformType.ios],
  androidPackageName: 'org.example.delivery',
  customScheme: 'delivery',
);
final order = app.action(
  Uri.parse('delivery://orders/42'),
  web: Uri.https('example.org', '/orders/42'),
);
```

Omit `web` when an action has no public fallback. An app launch can still use the app website. For a custom Android activity use `app.intentAction(options, appLink: iosUri, web: publicUri)`. Register the provider’s visibility declarations in the host app. Built-ins expose stable IDs and supported action names through `providerCatalog`. Check the [provider index](../apps/README.md) for platform availability and provider-specific limits.

## Route eligibility

For native HTTP and HTTPS links, Android targets the provider package and iOS requires a non-browser application. Platforms that cannot guarantee this skip the native route. Custom schemes still use the provider’s native app link. The browser step requires an HTTPS URL with a host and an eligible policy. `Waze.search` provides a shareable link and has no automatic web fallback.

`previewActions` and `previewStores` list candidates without probing the device. A per-call `onAttempt` replaces the default observer. Both synchronous and asynchronous observer failures are isolated. Installation queries can fail because a target is invisible. Standalone checks return `false` while launch results retain platform errors if no route succeeds.

## Resolve the current app for Cafe Bazaar, Myket and AppGallery

The Android application ID is read on demand for the current build variant. Previews never query the host. A missing ID skips this candidate. An explicit listing can still succeed. Huawei requires its own separate AppGallery ID.

```dart
await DeeplinkX().redirectToStore(storeActions: [CafeBazaarStore.openCurrentAppPage(), MyketStore.openCurrentAppPage(), HuaweiAppGalleryStore.openCurrentAppPage(appId:'C123')]);
```

The launcher reads the installed build’s Android application ID using [PackageInfo.fromPlatform](https://pub.dev/packages/package_info_plus). It uses the [application ID](https://developer.android.com/build/configure-app-module) including a flavor suffix, independently of the Dart package name.
