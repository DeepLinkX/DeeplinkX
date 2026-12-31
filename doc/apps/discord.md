# Add Discord, Matrix / Element destinations

Open a supplied room, channel or event permalink. Verify server and message identity, Matrix sigils and private-room access.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Discord | Package HTTPS | Associated HTTPS | Native URI | Native URI | Native URI | HTTPS |
| MatrixRoom | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Discord.openMessage(serverId: '123', channelId: '456', messageId: '789'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.discord
* io.element.android.x

## Device checks

* Discord — Message, channel and server invitation. Validate the server/channel/message combination. Check expired invitations and permissions.
* Matrix / Element — User, room, alias and event. Keep Matrix protocol routing distinct from explicit Element targeting. Preserve room and event sigils.

## Other examples

```dart
await DeeplinkX().launchAction(MatrixRoom.openAlias(alias: 'example', server: 'matrix.org'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Discord Android identity](https://play.google.com/store/apps/details?id=com.discord)
* [MatrixRoom Android identity](https://play.google.com/store/apps/details?id=io.element.android.x)
* [Discord](https://support.discord.com/hc/en-us/articles/206346498-Where-can-I-find-my-User-Server-Message-ID)
* [Matrix / Element](https://spec.matrix.org/latest/appendices/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## Matrix room and event links

Pass `MatrixRoom.openRoom(roomId: '!somewhere:example.org')` or `MatrixRoom.openEvent(roomId: '!somewhere:example.org', eventId: r'$event', via: 'elsewhere.ca')`. Retain each sigil. Use DNS names without a port. A routing server is optional. The Android package targets Element X. Do not infer the installed client from a matrix.to URL. Check private rooms with authorized accounts. [Matrix permalinks](https://spec.matrix.org/v1.14/appendices/) checked 31 December 2026.

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Discord.open()` · `discord` · [Google Play](https://play.google.com/store/apps/details?id=com.discord) · [App Store](https://apps.apple.com/app/id985746746) · [Discord](https://discord.com/app/)
* `MatrixRoom.open()` · `matrix_room` · [Google Play](https://play.google.com/store/apps/details?id=io.element.android.x) · [App Store](https://apps.apple.com/app/id1631335820) · [Matrix / Element X](https://app.element.io/)

Discord uses `com.hnc.Discord` for macOS installation checks. Verified against the installed app’s Info.plist on 31 December 2026. A bundle lookup cannot confirm which account or destination will open.
