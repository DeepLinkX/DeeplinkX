# Add Rubika destinations

Open a public handle or numeric post. Confirm the destination inside the super app and reject a generic home screen.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Rubika | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Rubika.openPost(username: 'example', postId: '42'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* app.rbmain.a

## Device checks

* Rubika — Chat, channel, post and profile. Confirm the selected section of the super app opens.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Rubika](https://rubika.ir/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Rubika.open()` · `rubika` · [Rubika](https://rubika.ir/) · [Official icon](https://cafebazaar.ir/app/app.rbmain.a)

## Destination selection

Use `Rubika.openProfile(username: handle)` for a public handle. The [provider FAQ](https://rubika.ir/faq) uses `go.rubika.ir` for direct handles. Confirm the selected profile, bot or section on a signed-in device. The link cannot initiate a private conversation. Checked 31 December 2026.
