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

## Choose a mail app in caller order

Use `filterInstalledApps` to check only the clients you configured. Preserve their order and let the user choose a visible client. Pass that client alone to `launchMailApp` or pass the ordered list to try the next client after a failed launch. The default allows only native routes.

With the provider releases installed, check Gmail, Outlook and Proton Mail on Android and iOS, Outlook and Proton Mail on macOS and Windows, and Proton Mail on Linux. On web, use explicit web fallback to open a site. Browsers cannot enumerate installed clients.

```dart
Future<DeeplinkLaunchResult> openInbox(List<MailApp> clients) =>
    DeeplinkX().launchMailApp(clients);
```

[Provider reference](https://developer.android.com/training/package-visibility) checked on 2026-12-22. Verify the destination on each supported device before release.
