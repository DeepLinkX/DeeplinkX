# Add Yahoo Mail, Fastmail, Superhuman, HEY mail handoffs

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| YahooMail | com.yahoo.mobile.client.android.mail | ymail | — | android |
| Fastmail | com.fastmail.app | fastmail | — | android |
| Superhuman | com.superhuman.mail | Associated HTTPS | /Applications/Superhuman.app<br>C:/Program Files/Superhuman/Superhuman.exe | android, macos, windows |
| HeyMail | com.basecamp.hey | Associated HTTPS | /Applications/HEY.app<br>C:/Program Files/HEY/HEY.exe<br>/usr/bin/hey | android, macos, windows, linux |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([YahooMail.compose(draft:draft)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

The desktop lookup uses fixed paths for system-wide installs. Missing paths, sandbox restrictions, per-user installs and alternate editions can prevent opening. A path check does not authenticate the binary. Verify the installed application before opting into allowDesktopArguments. One encoded mailto argument can appear in process listings. Desktop composition accepts at most one To address and no CC or BCC. Process creation alone cannot confirm that a draft opened.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [YahooMail Android](https://play.google.com/store/apps/details?id=com.yahoo.mobile.client.android.mail)
* [YahooMail iOS](https://apps.apple.com/app/id577586159)
* [YahooMail](https://mail.yahoo.com/)
* [Fastmail Android](https://play.google.com/store/apps/details?id=com.fastmail.app)
* [Fastmail](https://app.fastmail.com/)
* [Superhuman Android](https://play.google.com/store/apps/details?id=com.superhuman.mail)
* [Superhuman](https://mail.superhuman.com/)
* [HeyMail Android](https://play.google.com/store/apps/details?id=com.basecamp.hey)
* [HeyMail](https://app.hey.com/)
* [Process invocation](https://api.dart.dev/dart-io/Process/start.html)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Fastmail.open()` · `fastmail` · [Google Play](https://play.google.com/store/apps/details?id=com.fastmail.app) · [App Store](https://apps.apple.com/app/id931370077) · [Fastmail](https://app.fastmail.com/)
* `HeyMail.open()` · `hey_mail` · [Google Play](https://play.google.com/store/apps/details?id=com.basecamp.hey) · [App Store](https://apps.apple.com/app/id1506603805) · [HEY](https://app.hey.com/)
* `Superhuman.open()` · `superhuman` · [Google Play](https://play.google.com/store/apps/details?id=com.superhuman.mail) · [App Store](https://apps.apple.com/app/id1120837655) · [Superhuman Mail](https://mail.superhuman.com/)
* `YahooMail.open()` · `yahoo_mail` · [Google Play](https://play.google.com/store/apps/details?id=com.yahoo.mobile.client.android.mail) · [App Store](https://apps.apple.com/app/id577586159) · [Yahoo Mail](https://mail.yahoo.com/)
