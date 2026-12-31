# Add Mastodon, Pixelfed destinations

Open a federated profile or post on the selected instance. Preserve the original host and remote account. No unsolicited text transfer.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Mastodon | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Pixelfed | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Mastodon.openPost(instance: Uri.https('mastodon.social'), username: 'example', postId: '123'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* org.joinmastodon.android
* com.pixelfed

## Remote accounts

Pass the account’s HTTPS origin as `homeInstance` and use the post ID on that origin. The action constructs the canonical URL locally. It never substitutes a viewing server’s local post ID or fetches a remote identity. Both server inputs must be bare HTTPS origins.

## Device checks

* Mastodon — Profile, status, tag and local composer. Keep the user-selected instance. Test local and remote accounts separately.
* Pixelfed — Federated profile, photo and collection. Retain instance origin and validate media access.

## Other examples

```dart
await DeeplinkX().launchAction(Pixelfed.openPost(instance: Uri.https('pixelfed.social'), username: 'example', postId: '123'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Mastodon Android identity](https://play.google.com/store/apps/details?id=org.joinmastodon.android)
* [Pixelfed Android identity](https://play.google.com/store/apps/details?id=com.pixelfed)
* [Mastodon](https://docs.joinmastodon.org/user/network/)
* [Pixelfed](https://pixelfed.org/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Mastodon.open()` · `mastodon` · [Google Play](https://play.google.com/store/apps/details?id=org.joinmastodon.android) · [App Store](https://apps.apple.com/app/id1571998974) · [Mastodon](https://joinmastodon.org/)
* `Pixelfed.open()` · `pixelfed` · [Google Play](https://play.google.com/store/apps/details?id=com.pixelfed) · [Pixelfed](https://pixelfed.org/)
