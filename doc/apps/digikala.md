# Add Digikala, Torob destinations

Open a product or price comparison. Preserve Persian queries and product variants. No merchant checkout.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Digikala | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Torob | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Digikala.openProduct(productId: '123'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.digikala
* ir.torob

## Device checks

* Digikala — Product, category, seller and Persian search. Check product ID versus variant. Preserve Persian characters.
* Torob — Product comparison, merchant and search. Keep comparison pages distinct from retailer checkout.

## Other examples

```dart
await DeeplinkX().launchAction(Torob.openProduct(productId: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Digikala](https://www.digikala.com/)
* [Torob](https://torob.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Digikala.open()` · `digikala` · [Digikala](https://www.digikala.com/) · [Website icon](https://www.digikala.com/pwa-icon-180.png)
* `Torob.open()` · `torob` · [Torob](https://torob.com/) · [Website icon](https://torob.com/apple-touch-icon.png)

## Destination selection

Use `Digikala.openProductVariant(link: variantUri)` or `Torob.openComparison(link: comparisonUri)` with an issued product link. Both preserve Persian slugs, query values and fragments. The service controls the selected seller and variant. No standalone seller route or checkout is provided. See [Digikala product sitemap index](https://www.digikala.com/sitemap.xml) and [Torob](https://torob.com/). Checked 31 December 2026.
