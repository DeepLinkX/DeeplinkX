# Proton Mail

Add `ch.protonmail.android` to Android package visibility with `dart run deeplink_x:configure --apps proton_mail`. Opening the app and composing mail are separate actions. The targeted Android SENDTO request never switches to a different mail app. The client decides which mail fields it accepts. Verify account and draft handling before claiming support.

Use `await DeeplinkX().launchApp(ProtonMail.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(ProtonMail.compose(draft:MailDraft(to:['support@example.com'],subject:'A & B')));
```

The [Play listing](https://play.google.com/store/apps/details?id=ch.protonmail.android) identifies the Android package. See the [link reference](https://developer.android.com/guide/components/intents-common). Checked on 2026-12-22. Device confirmation is pending.
