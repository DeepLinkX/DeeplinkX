# Add Thunderbird, Betterbird, Mailspring mail handoffs

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| Thunderbird | net.thunderbird.android | — | /Applications/Thunderbird.app<br>C:/Program Files/Mozilla Thunderbird/thunderbird.exe<br>/usr/bin/thunderbird | android, macos, windows, linux |
| Betterbird | — | — | /Applications/Betterbird.app<br>C:/Program Files/Betterbird/betterbird.exe<br>/usr/bin/betterbird | macos, windows, linux |
| Mailspring | — | — | /Applications/Mailspring.app<br>C:/Program Files/Mailspring/mailspring.exe<br>/usr/bin/mailspring | macos, windows, linux |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([Thunderbird.compose(draft:draft)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

The desktop lookup uses fixed paths for system-wide installs. Missing paths, sandbox restrictions, per-user installs and alternate editions can prevent opening. A path check does not authenticate the binary. Verify the installed application before opting into allowDesktopArguments. One encoded mailto argument can appear in process listings. Desktop composition accepts at most one To address and no CC or BCC. Process creation alone cannot confirm that a draft opened.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [Thunderbird Android](https://play.google.com/store/apps/details?id=net.thunderbird.android)
* [Thunderbird](https://www.thunderbird.net/)
* [Betterbird](https://www.betterbird.eu/)
* [Mailspring](https://www.getmailspring.com/)
* [Process invocation](https://api.dart.dev/dart-io/Process/start.html)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Betterbird.open()` · `betterbird` · [Betterbird](https://www.betterbird.eu/) · [Provider artwork](https://www.betterbird.eu/media/img/betterbird-256.png)
* `Mailspring.open()` · `mailspring` · [Mailspring](https://www.getmailspring.com/) · [Official icon](https://raw.githubusercontent.com/Foundry376/Mailspring/c1b76cb4f8e04be963a77c6249ce17207964c2d7/app/build/resources/linux/icons/256.png)
* `Thunderbird.open()` · `thunderbird` · [Google Play](https://play.google.com/store/apps/details?id=net.thunderbird.android) · [Thunderbird](https://www.thunderbird.net/)
