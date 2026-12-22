# Add Signal destinations

Open a shared contact or group invitation. Keep opaque links private and test expiry. Never join automatically.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Signal | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Signal.openLink(link:Uri.parse('https://signal.group/#example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* org.thoughtcrime.securesms

## Remaining checks

* Signal — Contact via shared username link and group invitation. Accept opaque shared links. Do not derive a username link from a phone number.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Signal Android identity](https://play.google.com/store/apps/details?id=org.thoughtcrime.securesms)
* [Signal](https://support.signal.org/hc/en-us/articles/360051086971-Group-Link-or-QR-code)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
