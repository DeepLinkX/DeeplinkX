# Add SibApp, Sibche, Anardoni destinations

Open Iranian app listings and test Persian search. Check each mobile edition. Avoid subscription, signing, provisioning and install flows. Supply the public listing from the provider. Treat examples as synthetic. Android uses browser fallback until edition targeting is verified.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| SibApp | — | Associated HTTPS | — | — | — | HTTPS |
| Sibche | — | Associated HTTPS | — | — | — | HTTPS |
| Anardoni | — | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(SibApp.openAppPage(appId: 'example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Device checks

* SibApp — App page and Persian search. iOS. Distinguish product page, account and provisioning flows.
* Sibche — Listing, search and publisher. iOS. Verify stable identifiers and a public detail URL without authentication.
* Anardoni — Listing by edition and search. Check iOS and Android separately. Keep signing and installation out of scope.

## Other examples

```dart
await DeeplinkX().launchAction(Sibche.openAppPage(appId: 'example'));
await DeeplinkX().launchAction(Anardoni.openAppPage(appId: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [SibApp](https://sibapp.com/)
* [Sibche](https://sibche.com/)
* [Anardoni](https://anardoni.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Anardoni.open()` · `anardoni` · [Anardoni](https://anardoni.com/) · [Official icon](https://anardoni.com/favicon.ico)
* `SibApp.open()` · `sib_app` · [SibApp](https://sibapp.com/) · [Website icon](https://sibapp.com/icon.png)
* `Sibche.open()` · `sibche` · [Sibche](https://sibche.com/) · [Website icon](https://sibche.com/icon.png)
