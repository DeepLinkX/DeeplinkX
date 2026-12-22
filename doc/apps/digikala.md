# Add Digikala, Torob destinations

Open a product, seller or price comparison. Preserve Persian queries and product variants. No merchant checkout.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Digikala | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Torob | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Digikala.openLink(link:Uri.parse('https://www.digikala.com/product/dkp-123/')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.digikala
* ir.torob

## Remaining checks

* Digikala — Product, category, seller and Persian search. Check product ID versus variant. Preserve Persian characters.
* Torob — Product comparison, merchant and search. Keep comparison pages distinct from retailer checkout.

## Other examples

```dart
await DeeplinkX().launchAction(Torob.openLink(link:Uri.parse('https://torob.com/p/example/')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Digikala](https://www.digikala.com/)
* [Torob](https://torob.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
