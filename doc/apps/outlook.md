# Microsoft Outlook

Add `com.microsoft.office.outlook` to Android package visibility with `dart run deeplink_x:configure --apps outlook`. Android targets the named app with SENDTO. iOS uses the provider’s URL scheme for at most one recipient, a subject and a body. The web composer is available on all six platforms only with `allowWebFallback: true` and a web-enabled launch policy. Never silently replace the named client with default mail.

Use `await DeeplinkX().launchApp(Outlook.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(Outlook.compose(draft:MailDraft(to:['support@example.com'],subject:'A & B')));
```

The [Play listing](https://play.google.com/store/apps/details?id=com.microsoft.office.outlook) identifies the Android package. See the [link reference](https://developer.android.com/guide/components/intents-common). Checked on 2026-12-22.

## iOS and desktop setup

Run `dart run deeplink_x:configure --apps outlook` to include `ms-outlook` in `LSApplicationQueriesSchemes`. Check the [iOS listing](https://apps.apple.com/us/app/microsoft-outlook/id951937596) and test the app both installed and missing. `launchApp` can offer the provider website on all six platforms under a web-enabled policy. Installation checks describe native availability only.

The [Outlook iOS reports](https://stackoverflow.com/questions/32369198/i-just-want-to-open-ms-outlook-app-and-see-mailto-screen-using-url-scheme-at-ios) disagree across versions. Test `ms-outlook://emails/new` with the installed version. Skip iOS for multiple recipients, cc or bcc. The [web composer](https://learn.microsoft.com/en-us/answers/questions/4619953/want-to-pre-populate-to-cc-subject-body-by-passing) targets Outlook on the web for work or school accounts. Sign-in can affect prefill. The [Mac](https://apps.apple.com/us/app/microsoft-outlook/id985367838) and [Windows](https://apps.microsoft.com/detail/9nrx63209r7b) stores provide installation destinations. A mobile scheme cannot guarantee a desktop Outlook handoff.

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

## Native desktop mail

Flutter registers the desktop handlers included in `deeplink_x`. Use the app-facing plugin as the dependency. Adding a platform implementation directly can override registration. Rebuild the desktop application after updating the plugin.

On macOS and Windows, `Outlook.open()` and `Outlook.compose(draft:)` target the installed desktop client. A failed native attempt never redirects a draft to the default mail app. The existing web opt-in still applies.

Use the [Mac app](https://learn.microsoft.com/en-us/microsoft-365-apps/mac/deploy-mac-app-store) with bundle ID `com.microsoft.Outlook`. Windows checks the [Outlook for Windows package family](https://learn.microsoft.com/microsoft-365-apps/outlook/get-started/deployment-new-outlook) and classic Outlook registration. The packaged and classic paths need separate testing. Linux can use Outlook on the web when explicitly enabled for a draft.

The platform receives a complete encoded mailto URI. Test with the chosen app absent, closed and already open while a different default mail client is configured. Check To, CC, BCC, subject, Unicode and multiline body with synthetic data. Confirm cancellation without sending. OS acceptance does not verify rendering. Avoid recording URLs or sensitive fields in logs. Desktop clients may receive input via process arguments.

Sources checked on 22 December 2026.
