# Add Tuta Mail, Zoho Mail, Yandex Mail, GMX Mail, WEB.DE Mail mail handoffs

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| TutaMail | de.tutao.tutanota | Associated HTTPS | /Applications/Tuta Mail.app<br>C:/Program Files/Tuta Mail/Tuta Mail.exe<br>/usr/bin/tutanota-desktop | android, macos, windows, linux |
| ZohoMail | com.zoho.mail | Associated HTTPS | /Applications/Zoho Mail - Desktop.app<br>C:/Program Files/Zoho Mail - Desktop/Zoho Mail - Desktop.exe<br>/usr/bin/zoho-mail-desktop | android, macos, windows, linux |
| YandexMail | ru.yandex.mail | Associated HTTPS | — | android |
| GmxMail | de.gmx.mobile.android.mail | Associated HTTPS | — | android |
| WebDeMail | de.web.mobile.android.mail | Associated HTTPS | — | android |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([TutaMail.compose(draft:draft)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

The desktop lookup uses fixed paths for system-wide installs. Missing paths, sandbox restrictions, per-user installs and alternate editions can prevent opening. A path check does not authenticate the binary. Verify the installed application before opting into allowDesktopArguments. One encoded mailto argument can appear in process listings. Desktop composition accepts at most one To address and no CC or BCC. Process creation alone cannot confirm that a draft opened.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [TutaMail Android](https://play.google.com/store/apps/details?id=de.tutao.tutanota)
* [TutaMail](https://app.tuta.com/)
* [ZohoMail Android](https://play.google.com/store/apps/details?id=com.zoho.mail)
* [ZohoMail](https://mail.zoho.com/)
* [YandexMail Android](https://play.google.com/store/apps/details?id=ru.yandex.mail)
* [YandexMail](https://mail.yandex.ru/)
* [GmxMail Android](https://play.google.com/store/apps/details?id=de.gmx.mobile.android.mail)
* [GmxMail iOS](https://apps.apple.com/app/id417352269)
* [GmxMail](https://www.gmx.com/)
* [WebDeMail Android](https://play.google.com/store/apps/details?id=de.web.mobile.android.mail)
* [WebDeMail](https://web.de/)
* [Process invocation](https://api.dart.dev/dart-io/Process/start.html)
