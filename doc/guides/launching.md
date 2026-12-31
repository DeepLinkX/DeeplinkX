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

## Open Apple store listings by ID alone

Pass the iOS or Mac listing ID explicitly. Named links keep the original path and attribution.

```dart
await DeeplinkX().launchAction(IOSAppStore.openAppPage(appId: '389801252'));
```

[Provider reference](https://developer.apple.com/documentation/storekit/requesting-app-store-reviews) checked on 2026-12-22. Verify the destination on each supported device before release.

## Try HTTPS listings after compatible native stores

Pass the same fallback to previewStores. Both webOnly and storeThenWeb enable the second pass. The default and storeOnly keep native-only behavior. Automatic app fallback stays unchanged.

```dart
final stores = [PlayStore.openAppPage(packageName: 'org.telegram.messenger')];
final result = await DeeplinkX().redirectToStore(storeActions: stores, fallback: DeeplinkFallback.storeThenWeb);
```

[Provider reference](https://developer.android.com/distribute/marketing-tools/linking-to-google-play) checked on 2026-12-22. Verify the destination on each supported device before release.

## Let Android choose a market for an explicit app ID

Android selects a handler for the market URI. Use PlayStore when the handler must be Google Play. No browser route or silent retry is added.

```dart
await DeeplinkX().redirectToStore(storeActions: [
  AndroidMarket.openAppPage(packageName: 'org.telegram.messenger'),
]);
```

[Provider reference](https://developer.android.com/guide/components/intents-common) checked on 2026-12-22. Verify the destination on each supported device before release.

## Current Android app

On Android, `await CurrentAppPage.packageName()` reads the [application ID](https://developer.android.com/build/configure-app-module) of the installed build using [PackageInfo.fromPlatform](https://pub.dev/packages/package_info_plus). Flavor and build type suffixes are included. A debug or staging build may have no public listing.

```dart
Future<DeeplinkLaunchResult?> openCurrentListing({String? appGalleryId}) async {
  final launcher = DeeplinkX();
  if (launcher.currentPlatform != PlatformType.android) return null;

  final String packageName;
  try {
    packageName = await CurrentAppPage.packageName();
  } on Object {
    // Offer retry or let the user open a known listing by explicit ID.
    return null;
  }

  final stores = <StoreOpenAppPageAction>[
    PlayStore.openAppPage(packageName: packageName),
    CafeBazaarStore.openAppPage(packageName: packageName),
    MyketStore.openAppPage(packageName: packageName),
    if (appGalleryId != null && appGalleryId.isNotEmpty)
      HuaweiAppGalleryStore.openAppPage(packageName: packageName, appId: appGalleryId),
    AndroidMarket.openAppPage(packageName: packageName),
  ];
  return launcher.redirectToStore(storeActions: stores);
}
```

The helper returns a non-null `String` on success. It throws `UnsupportedError` outside Android, including Android browsers, and `StateError` for invalid metadata. Platform lookup errors propagate. In this example, a null result means no redirect was attempted. A failed handoff returns `DeeplinkLaunchFailed`.

Supply AppGallery’s listing ID for the same build. Android Market delegates to the system, which can choose a default handler or show a picker. For a specific app, pass its known package name directly and skip the lookup.

The default redirect tries native handlers in order. To try HTTPS listings last, pass `DeeplinkFallback.storeThenWeb` to both `previewStores` and `redirectToStore` with the same action list. Previewing actions makes no platform calls. The system market has no HTTPS listing.

## Open and compose with Microsoft Outlook on mobile and desktop

On macOS and Windows, `Outlook.open()` and `Outlook.compose(draft:)` target the installed desktop client. A failed native attempt never redirects a draft to the default mail app. The existing web opt-in still applies. Android targets the named app with SENDTO. iOS uses the provider’s URL scheme for at most one recipient, a subject and a body. The web composer is available on all six platforms only with `allowWebFallback: true` and a web-enabled launch policy. Never silently replace the named client with default mail.

```dart
await DeeplinkX().launchAction(Outlook.compose(draft:MailDraft(to:['support@example.com'],subject:'A & B')));
```

[Provider reference](https://play.google.com/store/apps/details?id=com.microsoft.office.outlook) checked on 2026-12-22. Verify the destination on each supported device before release.

## Open and compose with Proton Mail on mobile and desktop

On macOS, Windows and Linux, `ProtonMail.open()` and `ProtonMail.compose(draft:)` target the installed desktop client. A failed native attempt never redirects a draft to the default mail app. The existing web opt-in still applies. Android targets the named app with SENDTO. iOS uses the provider’s URL scheme for blank drafts only. The web composer is available on all six platforms only with `allowWebFallback: true` and a web-enabled launch policy. Never silently replace the named client with default mail.

```dart
await DeeplinkX().launchAction(ProtonMail.compose(draft: MailDraft()));
```

[Provider reference](https://play.google.com/store/apps/details?id=ch.protonmail.android) checked on 2026-12-22. Verify the destination on each supported device before release.

## Select a named mail client

Pass opener objects to `previewMailApps` and `launchMailApp`. Pass `MailComposeAction` objects to `launchMailComposer`. These methods default to native routes. A composer that cannot carry the requested fields is skipped. Use the same fallback policy for preview and launch.

```dart
final client = DeeplinkX();
final draft = MailDraft(to: ['team@example.org'], subject: 'Demo');
final actions = <MailComposeAction>[Outlook.compose(draft: draft)];
final routes = client.previewActions(actions, fallback: DeeplinkFallback.none);
await client.launchMailComposer(actions);
```
