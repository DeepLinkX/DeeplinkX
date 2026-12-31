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

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.

The market intent targets com.xiaomi.mipicks only. Verify this regional package on the manufacturer device.

The market intent targets com.heytap.market only. Verify this regional package on the manufacturer device.

The market intent targets com.bbk.appstore only. Verify this regional package on the manufacturer device.

Android visibility for installation checks

* com.xiaomi.mipicks
* com.heytap.market
* com.bbk.appstore

## Device checks

* Xiaomi GetApps — Listing, current app, publisher and search. Android. Verify regional GetApps package and distinguish the China edition.
* OPPO App Market — Listing, search and publisher. Android. Check OPPO and realme handler identities before sharing a route.
* vivo V-Appstore — Listing and current app. Android. Check global and mainland variants with a competing store installed.

## Other examples

```dart
await DeeplinkX().launchAction(OppoAppMarket.openAppPage(packageName:'org.telegram.messenger'));
await DeeplinkX().launchAction(VivoAppStore.openAppPage(packageName:'org.telegram.messenger'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Xiaomi GetApps](https://global.developer.mi.com/document?doc=quickStart.consolemanagement)
* [OPPO App Market](https://open.oppomobile.com/)
* [vivo V-Appstore](https://dev.vivo.com.cn/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `OppoAppMarket.open()` · `oppo_app_market` · [OPPO App Market](https://www.heytap.com/) · [Official icon](https://www.oppomobile.com/images/market260122.png)
* `VivoAppStore.open()` · `vivo_app_store` · [vivo App Store](https://appstore.vivo.com.cn/) · [Official icon](https://swsdl.vivo.com.cn/appstore/developer/staticres/4.3/doc/products/pc/assets/image/icon-appstore.png)
* `XiaomiGetApps.open()` · `xiaomi_get_apps` · [Xiaomi GetApps](https://global.app.mi.com/) · [Provider artwork](https://global.app.mi.com/favicon.ico)
