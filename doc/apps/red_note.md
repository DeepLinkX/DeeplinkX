# Add REDnote, Lemon8 destinations

Open a note, article or creator link. Test redirect expiry and competing handlers. Reject unrelated destinations.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| RedNote | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Lemon8 | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(RedNote.openLink(link:Uri.parse('https://www.xiaohongshu.com/explore/example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.xingin.xhs
* com.bd.nproject

## Remaining checks

* REDnote — Profile, note and search. Verify shared note links and expiring redirect tokens.
* Lemon8 — Profile, article and tag. Test provider-issued links with TikTok installed.

## Other examples

```dart
await DeeplinkX().launchAction(Lemon8.openLink(link:Uri.parse('https://www.lemon8-app.com/@example/123')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [RedNote Android identity](https://play.google.com/store/apps/details?id=com.xingin.xhs)
* [Lemon8 Android identity](https://play.google.com/store/apps/details?id=com.bd.nproject)
* [REDnote](https://apps.apple.com/us/app/rednote/id741292507)
* [Lemon8](https://apps.apple.com/us/app/lemon8-lifestyle-community/id1498607143)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
