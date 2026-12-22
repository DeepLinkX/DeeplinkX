# Add F-Droid, Indus Appstore destinations

Open the exact Android package listing. Check repository and regional identity. Do not follow download redirects.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| FDroid | Package HTTPS | — | — | — | — | HTTPS |
| IndusAppstore | Package HTTPS | — | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(FDroid.openAppPage(packageName:'net.osmand.plus'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* org.fdroid.fdroid
* com.indus.appstore

## Remaining checks

* F-Droid — Package page, then repository-specific listing. Android. Check OsmAnd+ as a fixture. Preserve repository identity and reject install URLs.
* Indus Appstore — Listing by provider URL, then by package. Android. Test regional availability and distinguish Telegram from Telegram X.

## Other examples

```dart
await DeeplinkX().launchAction(IndusAppstore.openLink(link:Uri.parse('https://www.indusappstore.com/apps/communication/telegram/org.telegram.messenger/?id=org.telegram.messenger&page=details')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [F-Droid](https://f-droid.org/packages/net.osmand.plus/)
* [Indus Appstore](https://www.indusappstore.com/apps/communication/telegram/org.telegram.messenger/?id=org.telegram.messenger&page=details)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
