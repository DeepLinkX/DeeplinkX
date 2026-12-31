# Open Apple Mail, Spark and Airmail

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| AppleMail | — | message | /System/Applications/Mail.app | macos |
| Spark | com.readdle.spark | readdle-spark | /Applications/Spark.app<br>C:/Program Files/Readdle/Spark/Spark.exe | android, macos, windows |
| Airmail | — | airmail | /Applications/Airmail.app | ios, macos |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([AppleMail.compose(draft:draft,allowDesktopArguments:true)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

The desktop lookup uses fixed paths for system-wide installs. Missing paths, sandbox restrictions, per-user installs and alternate editions can prevent opening. A path check does not authenticate the binary. Verify the installed application before opting into allowDesktopArguments. One encoded mailto argument can appear in process listings. Desktop composition accepts at most one To address and no CC or BCC. Process creation alone cannot confirm that a draft opened.

Apple Mail uses the system Mail.app location on macOS. Airmail accepts one address per list on iOS. Dispatch remains held because no current matching distribution was established.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [AppleMail iOS](https://apps.apple.com/app/id1108187098)
* [AppleMail](https://www.icloud.com/mail/)
* [Spark Android](https://play.google.com/store/apps/details?id=com.readdle.spark)
* [Spark iOS](https://apps.apple.com/app/id997102246)
* [Spark](https://sparkmailapp.com/)
* [Airmail iOS](https://apps.apple.com/app/id993160329)
* [Airmail](https://airmailapp.com/)
* [Airmail compose](https://help.airmailapp.com/en-us/article/airmail-ios-url-scheme-1q060gy/)
* [Process invocation](https://api.dart.dev/dart-io/Process/start.html)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Airmail.open()` · `airmail` · [App Store](https://apps.apple.com/app/id993160329) · [Airmail](https://airmailapp.com/)
* `AppleMail.open()` · `apple_mail` · [App Store](https://apps.apple.com/app/id1108187098) · [Apple Mail](https://www.icloud.com/mail/)
* `Spark.open()` · `spark` · [Google Play](https://play.google.com/store/apps/details?id=com.readdle.spark) · [App Store](https://apps.apple.com/app/id997102246) · [Spark](https://sparkmailapp.com/)
