# Add Etsy, Shop destinations

Open the selected shop or product listing. Check shop versus listing IDs and distinguish Shop from merchant websites.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Etsy | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Shop | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Etsy.openLink(link:Uri.parse('https://www.etsy.com/shop/example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.etsy.android
* com.shopify.arrive

## Remaining checks

* Etsy — Shop, listing and search. Keep shop name separate from listing ID. Test localized slugs.
* Shop — Shop storefront and product. Verify Shop app targeting independently of Shopify-hosted websites.

## Other examples

```dart
await DeeplinkX().launchAction(Shop.openLink(link:Uri.parse('https://shop.app/products/123')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Etsy Android identity](https://play.google.com/store/apps/details?id=com.etsy.android)
* [Shop Android identity](https://play.google.com/store/apps/details?id=com.shopify.arrive)
* [Etsy](https://help.etsy.com/hc/en-us/articles/360000338087-What-s-the-Link-for-My-Shop)
* [Shop](https://help.shopify.com/en/manual/online-sales-channels/shop/customer-experience)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
