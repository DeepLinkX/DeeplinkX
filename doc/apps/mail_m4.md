# Add BlueMail, Canary Mail, Edison Mail, Nine mail handoffs

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| BlueMail | me.bluemail.mail | Associated HTTPS | /Applications/BlueMail.app<br>C:/Program Files/BlueMail/BlueMail.exe<br>/usr/bin/bluemail | android, macos, windows, linux |
| CanaryMail | io.canarymail.android | Associated HTTPS | /Applications/Canary Mail.app<br>C:/Program Files/Canary Mail/Canary Mail.exe | android, macos, windows |
| EdisonMail | com.easilydo.mail | Associated HTTPS | /Applications/Edison Mail.app | android, macos |
| NineMail | com.ninefolders.hd3 | — | — | android |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([BlueMail.compose(draft:draft)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

The desktop lookup uses fixed paths for system-wide installs. Missing paths, sandbox restrictions, per-user installs and alternate editions can prevent opening. A path check does not authenticate the binary. Verify the installed application before opting into allowDesktopArguments. One encoded mailto argument can appear in process listings. Desktop composition accepts at most one To address and no CC or BCC. Process creation alone cannot confirm that a draft opened.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [BlueMail Android](https://play.google.com/store/apps/details?id=me.bluemail.mail)
* [BlueMail iOS](https://apps.apple.com/app/id1063729305)
* [BlueMail](https://bluemail.me/)
* [CanaryMail Android](https://play.google.com/store/apps/details?id=io.canarymail.android)
* [CanaryMail](https://canarymail.io/)
* [EdisonMail Android](https://play.google.com/store/apps/details?id=com.easilydo.mail)
* [EdisonMail iOS](https://apps.apple.com/app/id922793622)
* [EdisonMail](https://www.edisonmail.com/)
* [NineMail Android](https://play.google.com/store/apps/details?id=com.ninefolders.hd3)
* [NineMail](https://www.9folders.com/)
* [Process invocation](https://api.dart.dev/dart-io/Process/start.html)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `BlueMail.open()` · `blue_mail` · [Google Play](https://play.google.com/store/apps/details?id=me.bluemail.mail) · [App Store](https://apps.apple.com/app/id1063729305) · [BlueMail](https://bluemail.me/)
* `CanaryMail.open()` · `canary_mail` · [Google Play](https://play.google.com/store/apps/details?id=io.canarymail.android) · [App Store](https://apps.apple.com/app/id1155470386) · [Canary Mail](https://canarymail.io/)
* `EdisonMail.open()` · `edison_mail` · [Google Play](https://play.google.com/store/apps/details?id=com.easilydo.mail) · [App Store](https://apps.apple.com/app/id922793622) · [Edison Mail](https://www.edisonmail.com/)
* `NineMail.open()` · `nine_mail` · [Google Play](https://play.google.com/store/apps/details?id=com.ninefolders.hd3) · [Nine](https://www.9folders.com/)
