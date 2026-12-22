# Add Steam, Epic Games Store destinations

Open a game listing by app ID or store slug. Separate library, game launch and purchase from product detail.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Steam | — | — | Native URI | Native URI | Native URI | HTTPS |
| EpicGamesStore | — | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Steam.openAppPage(appId:'620'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Remaining checks

* Steam — Game listing by app ID and publisher page. Check Windows, macOS and Linux clients. Exclude game launch, download and purchase.
* Epic Games Store — Game listing by store slug and publisher. Check desktop and eligible mobile markets separately. Reject installer URLs.

## Other examples

```dart
await DeeplinkX().launchAction(EpicGamesStore.openLink(link:Uri.parse('https://store.epicgames.com/en-US/p/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Steam](https://store.steampowered.com/app/620/Portal_2/)
* [Epic Games Store](https://store.epicgames.com/mobile?lang=en-US)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
