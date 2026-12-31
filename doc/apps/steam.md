# Add Steam, Epic Games Store destinations

Open a game listing by app ID or store slug. Separate library, game launch and purchase from product detail.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Steam | — | — | Native URI | Native URI | Native URI | HTTPS |
| EpicGamesStore | — | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Steam.openAppPage(appId:'620'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Device checks

* Steam — Game listing by app ID and publisher page. Check Windows, macOS and Linux clients. Exclude game launch, download and purchase.
* Epic Games Store — Game listing by store slug and publisher. Check desktop and eligible mobile markets separately. Reject installer URLs.

## Other examples

```dart
await DeeplinkX().launchAction(EpicGamesStore.openAppPage(locale: 'en-US', productSlug: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Steam](https://store.steampowered.com/app/620/Portal_2/)
* [Epic Games Store](https://store.epicgames.com/mobile?lang=en-US)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `EpicGamesStore.open()` · `epic_games_store` · [Epic Games Store](https://store.epicgames.com/) · [Official light and dark logos](https://dev.epicgames.com/docs/epic-games-store/sales-and-marketing/marketing/logo-guidelines)
* `Steam.open()` · `steam` · [Steam](https://store.steampowered.com/) · [Website icon](https://store.steampowered.com/apple-touch-icon.png)
