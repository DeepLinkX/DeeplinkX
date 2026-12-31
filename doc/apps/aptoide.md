# Add Aptoide, Tencent MyApp destinations

Open the provider-issued listing URL. Preserve store domain and product identity. Reject raw APK links.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Aptoide | Package HTTPS | — | — | — | — | HTTPS |
| TencentMyApp | Package HTTPS | — | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Aptoide.openAppPage(slug: 'org-telegram-messenger-web', language: 'en'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* cm.aptoide.pt
* com.tencent.android.qqdownloader

## Device checks

* Aptoide — Open an exact listing on its issuing store. Android. Preserve subdomain and edition. Do not construct a slug from a package name.
* Tencent MyApp — App detail and search. Android. Resolve the product identifier. Exclude direct APK links.

## Other examples

```dart
await DeeplinkX().launchAction(TencentMyApp.openAppPage(packageName: 'com.tencent.mm'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Aptoide](https://org-telegram-messenger-web.en.aptoide.com/app)
* [Tencent MyApp](https://sj.qq.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Aptoide.open()` · `aptoide` · [Aptoide](https://www.aptoide.com/) · [Website icon](https://www.aptoide.com/apple-touch-icon.png)
* `TencentMyApp.open()` · `tencent_my_app` · [Tencent MyApp](https://sj.qq.com/) · [Official icon](https://static.sj.qq.com/img/yyb-icon-with-background.svg)
