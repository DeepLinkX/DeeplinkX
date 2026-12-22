# Bluesky

Add `xyz.blueskyweb.app` to Android package visibility with `dart run deeplink_x:configure --apps bluesky`. Use the native composer on Android or iOS. The HTTPS composer preserves the draft if the app is unavailable. The user controls posting. Check the client character limit before publishing. Add bluesky to iOS LSApplicationQueriesSchemes. Check the [App Store listing](https://apps.apple.com/us/app/bluesky-social/id6444370199).

Use `await DeeplinkX().launchApp(Bluesky.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(Bluesky.createPost(text:'Hi & سلام'));
```

The [Play listing](https://play.google.com/store/apps/details?id=xyz.blueskyweb.app) identifies the Android package. See the [link reference](https://github.com/bluesky-social/bsky-docs/blob/main/docs/advanced-guides/intent-links.md). Checked on 2026-12-22. Device confirmation is pending.

The composer implements `ShareAction` so it can participate in ordered sharing on its supported platforms.
