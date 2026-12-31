# Add Mail.ru, myMail mail handoffs

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| MailRu | ru.mail.mailapp | Associated HTTPS | — | android |
| MyMail | — | Associated HTTPS | — | — |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([MailRu.compose(draft:draft)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

myMail package identity remains unresolved. Do not substitute similarly named apps. Its associated HTTPS attempt carries no draft.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [Mail.ru](https://help.mail.ru/mail/account/app/)
* [myMail](https://mymail.my.com/faq/en/how-do-i-connect-a-gmail-microsoft-outlook-or-hotmail-email-account-to-the-mymail-app.html)
* [MailRu Android](https://play.google.com/store/apps/details?id=ru.mail.mailapp)
* [MailRu](https://e.mail.ru/)
* [MyMail](https://mymail.my.com/)
* [MyMail iOS listing](https://apps.apple.com/us/app/mymail-box-email-client-app/id722120997) checked 31 December 2026.

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `MailRu.open()` · `mail_ru` · [Google Play](https://play.google.com/store/apps/details?id=ru.mail.mailapp) · [Mail.ru](https://e.mail.ru/)
* `MyMail.open()` · `my_mail` · [App Store](https://apps.apple.com/app/id722120997) · [myMail](https://mymail.my.com/)
