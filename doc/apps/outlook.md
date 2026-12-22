# Microsoft Outlook

Add `com.microsoft.office.outlook` to Android package visibility with `dart run deeplink_x:configure --apps outlook`. Android targets the named app with SENDTO. iOS uses an experimental provider-specific scheme for at most one recipient, a subject and a body. The web composer is available on all six platforms only with `allowWebFallback: true` and a web-enabled launch policy. Never silently replace the named client with default mail.

Use `await DeeplinkX().launchApp(Outlook.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(Outlook.compose(draft:MailDraft(to:['support@example.com'],subject:'A & B')));
```

The [Play listing](https://play.google.com/store/apps/details?id=com.microsoft.office.outlook) identifies the Android package. See the [link reference](https://developer.android.com/guide/components/intents-common). Checked on 2026-12-22. Device confirmation is pending.

## iOS and desktop setup

Run `dart run deeplink_x:configure --apps outlook` to include `ms-outlook` in `LSApplicationQueriesSchemes`. Check the [iOS listing](https://apps.apple.com/us/app/microsoft-outlook/id951937596) and test the app both installed and missing. `launchApp` can offer the provider website on all six platforms under a web-enabled policy. Installation checks describe native availability only.

The [Outlook iOS reports](https://stackoverflow.com/questions/32369198/i-just-want-to-open-ms-outlook-app-and-see-mailto-screen-using-url-scheme-at-ios) disagree across versions. Test `ms-outlook://emails/new` with the installed version. Skip iOS for multiple recipients, cc or bcc. The experimental [web composer](https://learn.microsoft.com/en-us/answers/questions/4619953/want-to-pre-populate-to-cc-subject-body-by-passing) targets Outlook on the web for work or school accounts. Sign-in can affect prefill. The [Mac](https://apps.apple.com/us/app/microsoft-outlook/id985367838) and [Windows](https://apps.microsoft.com/detail/9nrx63209r7b) stores provide installation destinations. A mobile scheme cannot guarantee a desktop Outlook handoff.

Checked on 22 December 2026. Verify real-device handoff and every populated field before release. Never log draft URLs.

## Optional web composition

Only enable this for users who agree to open the draft in a browser. The URL can contain every recipient including BCC, subject and body. It may appear in browser history. If native composition cannot represent the request and web is disabled, handle the failed result without opening another client.

```dart
final action = Outlook.compose(
  draft: MailDraft(to: ['support@example.com'], subject: 'Help'),
  allowWebFallback: true,
);
await DeeplinkX().launchAction(action, fallback: DeeplinkFallback.webOnly);
```
