# Add Telegram destinations destinations

Open the selected destination from Flutter.  Public groups, public messages and private invites. Do not join or send automatically. Pass only issued tokens.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| TelegramDestination | Package HTTPS | Associated HTTPS | Native URI | Native URI | Native URI | HTTPS |

```dart
await DeeplinkX().launchAction(TelegramDestination.openLink(link:Uri.parse('https://t.me/telegram/123')));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* org.telegram.messenger

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Telegram links](https://core.telegram.org/api/links)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
