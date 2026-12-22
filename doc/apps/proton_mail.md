# Proton Mail

Add `ch.protonmail.android` to Android package visibility with `dart run deeplink_x:configure --apps proton_mail`. Android targets the named app with SENDTO. iOS uses the provider’s URL scheme for blank drafts only. The web composer is available on all six platforms only with `allowWebFallback: true` and a web-enabled launch policy. Never silently replace the named client with default mail.

Use `await DeeplinkX().launchApp(ProtonMail.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(ProtonMail.compose(draft: MailDraft()));
```

The [Play listing](https://play.google.com/store/apps/details?id=ch.protonmail.android) identifies the Android package. See the [link reference](https://developer.android.com/guide/components/intents-common). Checked on 2026-12-22.

## iOS and desktop setup

Run `dart run deeplink_x:configure --apps proton_mail` to include `protonmail` in `LSApplicationQueriesSchemes`. Check the [iOS listing](https://apps.apple.com/us/app/encrypted-email-proton-mail/id979659905) and test the app both installed and missing. `launchApp` can offer the provider website on all six platforms under a web-enabled policy. Installation checks describe native availability only.

The [iOS router](https://github.com/ProtonMail/ios-mail/blob/main/Modules/App/Sources/UI/Navigation/DeepLinkRouteCoder.swift) accepts `protonmail://composer` for blank drafts. A prefilled `mailto:` would target the default client, so skip the native iOS route for any populated field. The [web handler](https://github.com/ProtonMail/WebClients/blob/main/applications/mail/src/app/hooks/useMailtoHash.ts) reads the encoded mailto URI from the fragment. Opening the app does not guarantee any particular inbox.

Checked on 22 December 2026. Verify real-device handoff and every populated field before release. Never log draft URLs.

## Optional web composition

Only enable this for users who agree to open the draft in a browser. The URL can contain every recipient including BCC, subject and body. It may appear in browser history. If native composition cannot represent the request and web is disabled, handle the failed result without opening another client.

```dart
final action = ProtonMail.compose(
  draft: MailDraft(to: ['support@example.com'], subject: 'Help'),
  allowWebFallback: true,
);
await DeeplinkX().launchAction(action, fallback: DeeplinkFallback.webOnly);
```

## Native desktop mail

Flutter registers the desktop handlers included in `deeplink_x`. Use the app-facing plugin as the dependency. Adding a platform implementation directly can override registration. Rebuild the desktop application after updating the plugin.

On macOS, Windows and Linux, `ProtonMail.open()` and `ProtonMail.compose(draft:)` target the installed desktop client. A failed native attempt never redirects a draft to the default mail app. The existing web opt-in still applies.

The desktop application publishes [its bundle ID](https://github.com/ProtonMail/WebClients/blob/main/applications/inbox-desktop/package.json), [Windows client registration](https://github.com/ProtonMail/WebClients/blob/main/applications/inbox-desktop/src/utils/protocol/protonmail-mailto-register.reg), [Linux desktop entry](https://github.com/ProtonMail/WebClients/blob/main/applications/inbox-desktop/src/utils/protocol/default_mailto_linux.ts) and [mailto handling](https://github.com/ProtonMail/WebClients/blob/main/applications/inbox-desktop/src/utils/protocol/mailto.ts). The Mac bundle is `ch.protonmail.desktop`. On Windows use the stable registered client. Linux requires the official `proton-mail.desktop` entry with URI support.

The platform receives a complete encoded mailto URI. Test with the chosen app absent, closed and already open while a different default mail client is configured. Check To, CC, BCC, subject, Unicode and multiline body with synthetic data. Confirm cancellation without sending. OS acceptance does not verify rendering. Avoid recording URLs or sensitive fields in logs. Desktop clients may receive input via process arguments.

Sources checked on 22 December 2026.
