# Add Signal destinations

Open a shared contact or group invitation. Keep opaque links private and test expiry. Never join automatically.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Signal | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Signal.openGroupInvite(link:Uri.parse('https://signal.group/#example')));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* org.thoughtcrime.securesms

## Device checks

* Signal — Contact via shared username link and group invitation. Accept opaque shared links. Do not derive a username link from a phone number.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Signal Android identity](https://play.google.com/store/apps/details?id=org.thoughtcrime.securesms)
* [Signal](https://support.signal.org/hc/en-us/articles/360051086971-Group-Link-or-QR-code)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Signal.open()` · `signal` · [Google Play](https://play.google.com/store/apps/details?id=org.thoughtcrime.securesms) · [App Store](https://apps.apple.com/app/id874139669) · [Signal](https://signal.org/)
