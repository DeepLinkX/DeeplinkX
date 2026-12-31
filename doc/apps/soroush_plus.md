# Add Soroush Plus, iGap destinations

Open public contacts and channels by handle. Check the selected account and installed edition.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| SoroushPlus | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| IGap | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(SoroushPlus.openProfile(username: 'example'));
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
await DeeplinkX().launchAction(IGap.openProfile(username: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Soroush Plus](https://play.google.com/store/apps/details?hl=en&id=com.splus.user)
* [iGap](https://igap.net/support.html)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `IGap.open()` · `igap` · [iGap](https://igap.net/) · [Website icon](https://igap.net/favicons/apple-touch-icon.png)
* `SoroushPlus.open()` · `soroush_plus` · [Google Play](https://play.google.com/store/apps/details?id=com.splus.user) · [Soroush Plus](https://splus.ir/)

## Destination selection

Use `IGap.openChannel(username: handle)` and `SoroushPlus.openChannel(username: handle)` with a public channel name. The same handle format is used for profiles. The service determines the account type. Private invitations are unsupported. See [iGap support](https://igap.net/support.html) and [Soroush Plus](https://splus.ir/p/verified-badge). Checked 31 December 2026.
