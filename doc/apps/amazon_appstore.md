# Add Amazon Appstore, RuStore, Samsung Galaxy Store destinations

Open the selected destination from Flutter.  Galaxy review and Amazon update flows require separate verification. The listing never triggers a purchase or an update.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| AmazonAppstore | Native URI | — | — | — | — | HTTPS |
| RuStore | Package HTTPS | — | — | — | — | HTTPS |
| GalaxyStore | Native URI | — | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(AmazonAppstore.openAppPage(packageName:'com.amazon.mp3'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.

Use only on eligible Amazon devices. Verify package and listing together.

Android visibility for installation checks

* com.amazon.venezia
* ru.vk.store
* com.sec.android.app.samsungapps

## Other examples

```dart
await DeeplinkX().launchAction(RuStore.openAppPage(packageName:'org.telegram.messenger'));
await DeeplinkX().launchAction(GalaxyStore.openAppPage(packageName:'com.sec.android.app.sbrowser'));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Amazon Appstore](https://developer.amazon.com/docs/reports-promo/deeplink-to-the-amazon-client.html)
* [RuStore](https://www.rustore.ru/help/en/sdk/rustore-deeplinks)
* [Samsung Galaxy Store](https://developer.samsung.com/galaxy-watch-tizen/faq.html)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

[GalaxyStore.rateApp](https://developer.samsung.com/galaxy-store/customer-review/galaxy-store-review-link.html) targets only the Samsung review screen for eligible packages.
