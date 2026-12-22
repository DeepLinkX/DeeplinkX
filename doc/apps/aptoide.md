# Add Aptoide, Tencent MyApp destinations

Open the provider-issued listing URL. Preserve store domain and product identity. Reject raw APK links.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Aptoide | Package HTTPS | — | — | — | — | HTTPS |
| TencentMyApp | Package HTTPS | — | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Aptoide.openLink(link:Uri.parse('https://org-telegram-messenger-web.en.aptoide.com/app')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* cm.aptoide.pt
* com.tencent.android.qqdownloader

## Remaining checks

* Aptoide — Open an exact listing on its issuing store. Android. Preserve subdomain and edition. Do not construct a slug from a package name.
* Tencent MyApp — App detail and search. Android. Resolve the product identifier. Exclude direct APK links.

## Other examples

```dart
await DeeplinkX().launchAction(TencentMyApp.openLink(link:Uri.parse('https://sj.qq.com/appdetail/com.tencent.mm')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Aptoide](https://org-telegram-messenger-web.en.aptoide.com/app)
* [Tencent MyApp](https://sj.qq.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
