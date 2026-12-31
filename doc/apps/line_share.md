# Add LINE, Viber destinations

Open a named business or bot chat and test text sharing. Separate recipient selection from bot activation. No automatic send. Opening a Viber bot may emit a conversation event. Keep it separate from sharing.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| LineShare | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| ViberShare | Package HTTPS | Associated HTTPS | — | — | — | — |
| LineAccount | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| ViberBot | Package HTTPS | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(Line.shareText(text:'hello'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* jp.naver.line.android
* com.viber.voip
* jp.naver.line.android
* com.viber.voip

## Device checks

* LINE — Official profile, chat draft and share chooser. Validate official account ID. Preserve line breaks and handle client version constraints.
* Viber — Bot conversation with optional draft. Test the bot event side effect with a test bot. Do not map the bot URI to personal chat.

## Other examples

```dart
await DeeplinkX().launchAction(Viber.shareText(text:'hello'));
await DeeplinkX().launchAction(Line.openAccount(account: 'example'));
await DeeplinkX().launchAction(Viber.openBot(id:'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Viber forwarding](https://developers.viber.com/docs/tools/share-button/)
* [LineShare Android identity](https://play.google.com/store/apps/details?id=jp.naver.line.android)
* [ViberShare Android identity](https://play.google.com/store/apps/details?id=com.viber.voip)
* [LineAccount Android identity](https://play.google.com/store/apps/details?id=jp.naver.line.android)
* [ViberBot Android identity](https://play.google.com/store/apps/details?id=com.viber.voip)
* [LINE](https://developers.line.biz/en/docs/line-login/using-line-url-scheme/)
* [Viber](https://developers.viber.com/docs/tools/deep-links/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Line.open()` · `line` · [Google Play](https://play.google.com/store/apps/details?id=jp.naver.line.android) · [App Store](https://apps.apple.com/app/id443904275) · [LINE](https://line.me/)
* `Viber.open()` · `viber` · [Google Play](https://play.google.com/store/apps/details?id=com.viber.voip) · [App Store](https://apps.apple.com/app/id382617920) · [Viber](https://www.viber.com/)
