# Add Amazon Shopping, eBay destinations

Open a product or item by marketplace and ID. Preserve region and seller. No affiliate insertion, bidding or checkout.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| AmazonShopping | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| EBay | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(AmazonShopping.openProduct(productId: 'B000000001', marketplace: AmazonMarketplace.us));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.amazon.mShop.android.shopping
* com.ebay.mobile

## Device checks

* Amazon Shopping — Product by marketplace and ASIN, storefront and search. Keep seller, marketplace and product distinct. Do not inject affiliate tags.
* eBay — Item, seller and search. Verify marketplace host and canonical item ID. Exclude bidding.

## Other examples

```dart
await DeeplinkX().launchAction(EBay.openItem(itemId: '123', marketplace: EBayMarketplace.us));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [AmazonShopping Android identity](https://play.google.com/store/apps/details?id=com.amazon.mShop.android.shopping)
* [EBay Android identity](https://play.google.com/store/apps/details?id=com.ebay.mobile)
* [Amazon Shopping](https://affiliate-program.amazon.com/help/node/topic/GP38PJ6EUR6PFBEC)
* [eBay](https://www.ebay.com/help/listing-policies/links-policy/links-policy?id=4248)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `AmazonShopping.open()` · `amazon_shopping` · [Google Play](https://play.google.com/store/apps/details?id=com.amazon.mShop.android.shopping) · [App Store](https://apps.apple.com/app/id297606951) · [Amazon Shopping](https://www.amazon.com/)
* `EBay.open()` · `ebay` · [Google Play](https://play.google.com/store/apps/details?id=com.ebay.mobile) · [App Store](https://apps.apple.com/app/id282614216) · [eBay](https://www.ebay.com/)
