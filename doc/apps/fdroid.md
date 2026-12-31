# Add F-Droid, Indus Appstore destinations

Open the exact Android package listing. Check repository and regional identity. Do not follow download redirects.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| FDroid | Package HTTPS | — | — | — | — | HTTPS |
| IndusAppstore | Package HTTPS | — | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(FDroid.openAppPage(packageName:'net.osmand.plus'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* org.fdroid.fdroid
* com.indus.appstore

## Device checks

* F-Droid — Package page, then repository-specific listing. Android. Check OsmAnd+ as a fixture. Preserve repository identity and reject install URLs.
* Indus Appstore — Listing by provider URL, then by package. Android. Test regional availability and distinguish Telegram from Telegram X.

## Other examples

```dart
await DeeplinkX().launchAction(IndusAppstore.openAppPage(category: 'communication', slug: 'telegram', packageName: 'org.telegram.messenger'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [F-Droid](https://f-droid.org/packages/net.osmand.plus/)
* [Indus Appstore](https://www.indusappstore.com/apps/communication/telegram/org.telegram.messenger/?id=org.telegram.messenger&page=details)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `FDroid.open()` · `fdroid` · [F-Droid](https://f-droid.org/) · [Website icon](https://f-droid.org/assets/apple-touch-icon_ypJwtCrcixeH_qV6LdcMYk1anFIR9o-_ufR__1wNdJY=.png)
* `IndusAppstore.open()` · `indus_appstore` · [Indus Appstore](https://www.indusappstore.com/) · [Website icon](https://www.indusappstore.com/favicons/apple-touch-icon.png)
