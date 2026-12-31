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

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.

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

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Amazon Appstore](https://developer.amazon.com/docs/reports-promo/deeplink-to-the-amazon-client.html)
* [RuStore](https://www.rustore.ru/help/en/sdk/rustore-deeplinks)
* [Samsung Galaxy Store](https://developer.samsung.com/galaxy-watch-tizen/faq.html)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

[GalaxyStore.rateApp](https://developer.samsung.com/galaxy-store/customer-review/galaxy-store-review-link.html) targets only the Samsung review screen for eligible packages.

## List the running application

On Android, resolve the installed application ID once and reuse it for stores that accept a package name. Provider-specific product IDs still need a separate value.

```dart
final packageName = await CurrentAppPage.packageName();
await DeeplinkX().redirectToStore(storeActions: [
  GalaxyStore.openAppPage(packageName: packageName),
  RuStore.openAppPage(packageName: packageName),
]);
```

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `AmazonAppstore.open()` · `amazon_appstore` · [Amazon Appstore](https://www.amazon.com/appstore/) · [Official icon](https://store-images.s-microsoft.com/image/apps.60810.13680863331050143.f23be00d-4299-476e-bc84-366628814019.53064f80-76d0-47f1-bf88-2bd7af0589b9)
* `GalaxyStore.open()` · `galaxy_store` · [Galaxy Store](https://galaxystore.samsung.com/) · [Website icon](https://galaxystore.samsung.com/galaxyapps.png)
* `RuStore.open()` · `ru_store` · [RuStore](https://www.rustore.ru/) · [Provider artwork](https://www.rustore.ru/favicon.ico)

Select **Rate app** for `GalaxyStore.rateApp(packageName: packageName)`. Android opens the Samsung rating screen. The user chooses whether to submit a review. This action has no automatic listing fallback.
