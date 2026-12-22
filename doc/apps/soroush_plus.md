# Add Soroush Plus, iGap destinations

Open public channels, contacts or invitations. Check installed editions, official link domains and expired invitations.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| SoroushPlus | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| IGap | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(SoroushPlus.openLink(link:Uri.parse('https://splus.ir/example')));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.splus.user
* net.igap

## Device checks

* Soroush Plus — Contact, public channel and post. Verify installed edition and public link host before targeting.
* iGap — Profile, channel and invitation. Require a provider-issued sample and an expired-link test.

## Other examples

```dart
await DeeplinkX().launchAction(IGap.openLink(link:Uri.parse('https://igap.net/example')));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Soroush Plus](https://play.google.com/store/apps/details?hl=en&id=com.splus.user)
* [iGap](https://igap.net/support.html)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
