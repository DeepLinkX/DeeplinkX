# Add Discord, Matrix / Element destinations

Open a supplied room, channel or event permalink. Verify server and message identity, Matrix sigils and private-room access.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Discord | Package HTTPS | Associated HTTPS | Native URI | Native URI | Native URI | HTTPS |
| MatrixRoom | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Discord.openLink(link:Uri.parse('https://discord.com/channels/123/456/789')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.discord
* io.element.android.x

## Remaining checks

* Discord — Message, channel and server invitation. Validate the server/channel/message combination. Check expired invitations and permissions.
* Matrix / Element — User, room, alias and event. Keep Matrix protocol routing distinct from explicit Element targeting. Preserve room and event sigils.

## Other examples

```dart
await DeeplinkX().launchAction(MatrixRoom.openLink(link:Uri.parse('https://matrix.to/#/%23example:matrix.org')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Discord Android identity](https://play.google.com/store/apps/details?id=com.discord)
* [MatrixRoom Android identity](https://play.google.com/store/apps/details?id=io.element.android.x)
* [Discord](https://support.discord.com/hc/en-us/articles/206346498-Where-can-I-find-my-User-Server-Message-ID)
* [Matrix / Element](https://spec.matrix.org/latest/appendices/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
