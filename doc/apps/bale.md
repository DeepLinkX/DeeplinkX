# Add Bale, Eitaa destinations

Open a Persian public channel or post. Keep channel names, post IDs and private tokens distinct. Exclude payment actions.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Bale | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Eitaa | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Bale.openLink(link:Uri.parse('https://ble.ir/example')));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* ir.nasim
* ir.eitaa.messenger

## Device checks

* Bale — Profile, channel, public message and bot. Verify the service-issued link and username alphabet. Do not invoke payment flows.
* Eitaa — Channel, public message and invite. Separate a public post ID from a private token. Check app and web editions.

## Other examples

```dart
await DeeplinkX().launchAction(Eitaa.openLink(link:Uri.parse('https://eitaa.com/example/42')));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Bale](https://bale.ai/)
* [Eitaa](https://eitaa.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
