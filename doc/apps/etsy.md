# Add Etsy, Shop destinations

Open the selected shop or product listing. Check shop versus listing IDs and distinguish Shop from merchant websites.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Etsy | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Shop | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Etsy.openShop(shop: 'example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.etsy.android
* com.shopify.arrive

## Device checks

* Etsy — Shop, listing and search. Keep shop name separate from listing ID. Test localized slugs.
* Shop — Shop storefront and product. Verify Shop app targeting independently of Shopify-hosted websites.

## Other examples

```dart
await DeeplinkX().launchAction(Shop.openProduct(productId: '123'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Etsy Android identity](https://play.google.com/store/apps/details?id=com.etsy.android)
* [Shop Android identity](https://play.google.com/store/apps/details?id=com.shopify.arrive)
* [Etsy](https://help.etsy.com/hc/en-us/articles/360000338087-What-s-the-Link-for-My-Shop)
* [Shop](https://help.shopify.com/en/manual/online-sales-channels/shop/customer-experience)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Etsy.open()` · `etsy` · [Google Play](https://play.google.com/store/apps/details?id=com.etsy.android) · [App Store](https://apps.apple.com/app/id477128284) · [Etsy](https://www.etsy.com/)
* `Shop.open()` · `shop` · [Google Play](https://play.google.com/store/apps/details?id=com.shopify.arrive) · [App Store](https://apps.apple.com/app/id1223471316) · [Shop](https://shop.app/)
