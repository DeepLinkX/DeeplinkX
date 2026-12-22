# Add AltStore Classic, AltStore PAL destinations

Preview an app within its source and edition. Check Classic and PAL independently. No source addition, signing or install.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| AltStoreClassic | — | Associated HTTPS | — | — | — | — |
| AltStorePal | — | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(AltStoreClassic.openAppPage(bundleId:'org.example.app'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Remaining checks

* AltStore Classic — View an app and search a source. iOS. Check bundle ID and source context separately. Exclude add-source and install actions.
* AltStore PAL — Preview a listing from an existing source. iOS. Verify edition, market eligibility and how it differs from Classic.

## Other examples

```dart
await DeeplinkX().launchAction(AltStorePal.openAppPage(bundleId:'org.example.app'));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [AltStore Classic](https://faq.altstore.io/release-notes/altstore)
* [AltStore PAL](https://faq.altstore.io/release-notes/altstore-pal)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
