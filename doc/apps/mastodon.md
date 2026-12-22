# Add Mastodon, Pixelfed destinations

Open a federated profile or post on the selected instance. Preserve the original host and remote account. No unsolicited text transfer.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Mastodon | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Pixelfed | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Mastodon.openLink(instance:Uri.https('mastodon.social'),link:Uri.parse('https://mastodon.social/@example/123')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* org.joinmastodon.android
* com.pixelfed

## Remaining checks

* Mastodon — Profile, status, tag and local composer. Keep the user-selected instance. Test local and remote accounts separately.
* Pixelfed — Federated profile, photo and collection. Retain instance origin and validate media access.

## Other examples

```dart
await DeeplinkX().launchAction(Pixelfed.openLink(instance:Uri.https('pixelfed.social'),link:Uri.parse('https://pixelfed.social/p/example/123')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Mastodon Android identity](https://play.google.com/store/apps/details?id=org.joinmastodon.android)
* [Pixelfed Android identity](https://play.google.com/store/apps/details?id=com.pixelfed)
* [Mastodon](https://docs.joinmastodon.org/user/network/)
* [Pixelfed](https://pixelfed.org/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
