# Add REDnote, Lemon8 destinations

Open a note, article or creator link. Test redirect expiry and competing handlers. Reject unrelated destinations.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| RedNote | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Lemon8 | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(RedNote.openNote(noteId: 'example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.xingin.xhs
* com.bd.nproject

## Device checks

* REDnote — Profile, note and search. Verify shared note links and expiring redirect tokens.
* Lemon8 — Profile, article and tag. Test provider-issued links with TikTok installed.

## Other examples

```dart
await DeeplinkX().launchAction(Lemon8.openArticle(username: 'example', articleId: '123'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [RedNote Android identity](https://play.google.com/store/apps/details?id=com.xingin.xhs)
* [Lemon8 Android identity](https://play.google.com/store/apps/details?id=com.bd.nproject)
* [REDnote](https://apps.apple.com/us/app/rednote/id741292507)
* [Lemon8](https://apps.apple.com/us/app/lemon8-lifestyle-community/id1498607143)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Lemon8.open()` · `lemon8` · [Google Play](https://play.google.com/store/apps/details?id=com.bd.nproject) · [App Store](https://apps.apple.com/app/id1498607143) · [Lemon8](https://www.lemon8-app.com/)
* `RedNote.open()` · `red_note` · [Google Play](https://play.google.com/store/apps/details?id=com.xingin.xhs) · [App Store](https://apps.apple.com/app/id741292507) · [REDnote](https://www.xiaohongshu.com/)
