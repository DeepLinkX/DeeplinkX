# Add AltStore Classic, AltStore PAL destinations

Preview an app within its source and edition. Check Classic and PAL independently. No source addition, signing or install.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| AltStoreClassic | — | Associated HTTPS | — | — | — | — |
| AltStorePal | — | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(AltStoreClassic.openAppPage(bundleId:'org.example.app'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Device checks

* AltStore Classic — View an app and search a source. iOS. Check bundle ID and source context separately. Exclude add-source and install actions.
* AltStore PAL — Preview a listing from an existing source. iOS. Verify edition, market eligibility and how it differs from Classic.

## Other examples

```dart
await DeeplinkX().launchAction(AltStorePal.openAppPage(bundleId:'org.example.app'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [AltStore Classic](https://faq.altstore.io/release-notes/altstore)
* [AltStore PAL](https://faq.altstore.io/release-notes/altstore-pal)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `AltStoreClassic.open()` · `alt_store_classic` · [AltStore Classic](https://altstore.io/) · [Website icon](https://altstore.io/images/favicon.png)
* `AltStorePal.open()` · `alt_store_pal` · [AltStore PAL](https://altstore.io/) · [AltStore website icon](https://altstore.io/images/favicon.png)

Classic and PAL share the AltStore homepage and brand icon. The selected edition determines the native scheme. The homepage cannot open a specific listing.
