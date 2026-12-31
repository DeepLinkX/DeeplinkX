# Add Weibo, VK destinations

Open numeric profiles, communities and posts. Preserve owner plus post ID. Verify regional and messenger editions.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Weibo | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| VK | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Weibo.openPost(ownerId: '123', postId: 'abc'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.sina.weibo
* com.vkontakte.android

## Device checks

* Weibo — User, status and topic. Verify numeric IDs, international edition and signed-out web behavior.
* VK — Profile, community, wall post and video. Verify separate IDs for owner and post. Check the VK app independently of VK Messenger.

## Other examples

```dart
await DeeplinkX().launchAction(VK.openPost(ownerId: '123', postId: '456'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Weibo Android identity](https://play.google.com/store/apps/details?id=com.sina.weibo)
* [Weibo](https://apps.apple.com/us/app/%E5%BE%AE%E5%8D%9A/id350962117)
* [VK](https://play.google.com/store/apps/details/?hl=en-US&id=com.vkontakte.android)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `VK.open()` · `vk` · [Google Play](https://play.google.com/store/apps/details?id=com.vkontakte.android) · [VK](https://vk.com/)
* `Weibo.open()` · `weibo` · [Google Play](https://play.google.com/store/apps/details?id=com.sina.weibo) · [App Store](https://apps.apple.com/app/id350962117) · [Weibo](https://weibo.com/)
