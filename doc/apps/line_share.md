# Add LINE, Viber destinations

Open a named business or bot chat and test text sharing. Separate recipient selection from bot activation. No automatic send. Opening a Viber bot may emit a conversation event. Keep it separate from sharing.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| LineShare | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| ViberShare | Package HTTPS | Associated HTTPS | — | — | — | — |
| LineAccount | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| ViberBot | Package HTTPS | Associated HTTPS | — | — | — | — |

```dart
await DeeplinkX().launchAction(LineShare.shareText(text:'hello'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* jp.naver.line.android
* com.viber.voip
* jp.naver.line.android
* com.viber.voip

## Remaining checks

* LINE — Official profile, chat draft and share chooser. Validate official account ID. Preserve line breaks and handle client version constraints.
* Viber — Bot conversation with optional draft. Test the bot event side effect with a test bot. Do not map the bot URI to personal chat.

## Other examples

```dart
await DeeplinkX().launchAction(ViberShare.shareText(text:'hello'));
await DeeplinkX().launchAction(LineAccount.openLink(link:Uri.parse('https://line.me/R/ti/p/@example')));
await DeeplinkX().launchAction(ViberBot.openBot(id:'example'));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Viber forwarding](https://developers.viber.com/docs/tools/share-button/)
* [LineShare Android identity](https://play.google.com/store/apps/details?id=jp.naver.line.android)
* [ViberShare Android identity](https://play.google.com/store/apps/details?id=com.viber.voip)
* [LineAccount Android identity](https://play.google.com/store/apps/details?id=jp.naver.line.android)
* [ViberBot Android identity](https://play.google.com/store/apps/details?id=com.viber.voip)
* [LINE](https://developers.line.biz/en/docs/line-login/using-line-url-scheme/)
* [Viber](https://developers.viber.com/docs/tools/deep-links/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
