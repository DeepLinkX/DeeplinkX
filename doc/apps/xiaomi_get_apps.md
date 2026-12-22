# Add Xiaomi GetApps, OPPO App Market, vivo V-Appstore destinations

Target a manufacturer store by product or package. Verify the regional handler on each supported device. Never substitute Play.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| XiaomiGetApps | Package HTTPS | — | — | — | — | — |
| OppoAppMarket | Package HTTPS | — | — | — | — | — |
| VivoAppStore | Package HTTPS | — | — | — | — | — |

```dart
await DeeplinkX().launchAction(XiaomiGetApps.openAppPage(packageName:'org.telegram.messenger'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.

The market intent targets com.xiaomi.mipicks only. Verify this regional package on the manufacturer device.

The market intent targets com.heytap.market only. Verify this regional package on the manufacturer device.

The market intent targets com.bbk.appstore only. Verify this regional package on the manufacturer device.

Android visibility for installation checks

* com.xiaomi.mipicks
* com.heytap.market
* com.bbk.appstore

## Remaining checks

* Xiaomi GetApps — Listing, current app, publisher and search. Android. Verify regional GetApps package and distinguish the China edition.
* OPPO App Market — Listing, search and publisher. Android. Check OPPO and realme handler identities before sharing a route.
* vivo V-Appstore — Listing and current app. Android. Check global and mainland variants with a competing store installed.

## Other examples

```dart
await DeeplinkX().launchAction(OppoAppMarket.openAppPage(packageName:'org.telegram.messenger'));
await DeeplinkX().launchAction(VivoAppStore.openAppPage(packageName:'org.telegram.messenger'));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Xiaomi GetApps](https://global.developer.mi.com/document?doc=quickStart.consolemanagement)
* [OPPO App Market](https://open.oppomobile.com/)
* [vivo V-Appstore](https://dev.vivo.com.cn/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
