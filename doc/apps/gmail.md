# Gmail

Add `com.google.android.gm` to Android package visibility with `dart run deeplink_x:configure --apps gmail`. Android targets the named app with SENDTO. iOS uses an experimental provider-specific scheme for at most one recipient, a subject and a body. The web composer is available on all six platforms only with `allowWebFallback: true` and a web-enabled launch policy. Never silently replace the named client with default mail.

Use `await DeeplinkX().launchApp(Gmail.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(Gmail.compose(draft:MailDraft(to:['support@example.com'],subject:'A & B')));
```

The [Play listing](https://play.google.com/store/apps/details?id=com.google.android.gm) identifies the Android package. See the [link reference](https://developer.android.com/guide/components/intents-common). Checked on 2026-12-22. Device confirmation is pending.

## iOS and desktop setup

Run `dart run deeplink_x:configure --apps gmail` to include `googlegmail` in `LSApplicationQueriesSchemes`. Check the [iOS listing](https://apps.apple.com/us/app/gmail-email-by-google/id422689480) and test the app both installed and missing. `launchApp` can offer the provider website on all six platforms under a web-enabled policy. Installation checks describe native availability only.

Gmail’s [iOS compose scheme](https://www.macstories.net/links/gmail-for-ios-url-scheme/) and [web compose query](https://til.simonwillison.net/google/gmail-compose-url) are community-documented. Use `subject` on iOS and `su` on the web. The iOS route is skipped for multiple recipients, cc or bcc. Desktop clients use Gmail on the web.

Checked on 22 December 2026. Verify real-device handoff and every populated field before release. Never log draft URLs.

## Optional web composition

Only enable this for users who agree to open the draft in a browser. The URL can contain every recipient including BCC, subject and body. It may appear in browser history. If native composition cannot represent the request and web is disabled, handle the failed result without opening another client.

```dart
final action = Gmail.compose(
  draft: MailDraft(to: ['support@example.com'], subject: 'Help'),
  allowWebFallback: true,
);
await DeeplinkX().launchAction(action, fallback: DeeplinkFallback.webOnly);
```
