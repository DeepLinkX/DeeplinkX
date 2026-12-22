# Add Rubika destinations

Open a chat, profile or public post in the correct section. Confirm the destination inside the super app and reject a generic home screen.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Rubika | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Rubika.openLink(link:Uri.parse('https://rubika.ir/example/42')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* app.rbmain.a

## Remaining checks

* Rubika — Chat, channel, post and profile. Confirm the selected section of the super app opens.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Rubika](https://rubika.ir/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
