# Add eM Client, Mailbird, Polymail, Spike mail handoffs

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| EmClient | com.emclient.mailclient | Associated HTTPS | /Applications/eM Client.app<br>C:/Program Files/eM Client/MailClient.exe | android, macos, windows |
| Mailbird | — | — | /Applications/Mailbird.app<br>C:/Program Files/Mailbird/Mailbird.exe | macos, windows |
| Polymail | — | Associated HTTPS | /Applications/Polymail.app<br>C:/Program Files/Polymail/Polymail.exe | macos, windows |
| SpikeMail | com.pingapp.app | Associated HTTPS | /Applications/Spike.app<br>C:/Program Files/Spike/Spike.exe | android, macos, windows |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([EmClient.compose(draft:draft)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

The desktop lookup uses fixed paths for system-wide installs. Missing paths, sandbox restrictions, per-user installs and alternate editions can prevent opening. A path check does not authenticate the binary. Verify the installed application before opting into allowDesktopArguments. One encoded mailto argument can appear in process listings. Desktop composition accepts at most one To address and no CC or BCC. Process creation alone cannot confirm that a draft opened.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [EmClient Android](https://play.google.com/store/apps/details?id=com.emclient.mailclient)
* [EmClient iOS](https://apps.apple.com/app/id1561166404)
* [EmClient](https://www.emclient.com/)
* [Mailbird](https://www.getmailbird.com/)
* [Polymail iOS](https://apps.apple.com/app/id1082058386)
* [Polymail](https://polymail.io/)
* [SpikeMail Android](https://play.google.com/store/apps/details?id=com.pingapp.app)
* [SpikeMail iOS](https://apps.apple.com/app/id707452888)
* [SpikeMail](https://www.spikenow.com/)
* [Process invocation](https://api.dart.dev/dart-io/Process/start.html)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `EmClient.open()` · `em_client` · [Google Play](https://play.google.com/store/apps/details?id=com.emclient.mailclient) · [App Store](https://apps.apple.com/app/id1561166404) · [eM Client](https://www.emclient.com/)
* `Mailbird.open()` · `mailbird` · [Mailbird](https://www.getmailbird.com/) · [Website icon](https://www.getmailbird.com/favicon-180x180.png)
* `Polymail.open()` · `polymail` · [App Store](https://apps.apple.com/app/id1082058386) · [Polymail](https://polymail.io/)
* `SpikeMail.open()` · `spike_mail` · [Google Play](https://play.google.com/store/apps/details?id=com.pingapp.app) · [App Store](https://apps.apple.com/app/id707452888) · [Spike](https://www.spikenow.com/)
