# Add Samsung Email, FairEmail, K-9 Mail, Aqua Mail mail handoffs

Named opening and targeted composition are separate. Each test uses a fake receiver. A successful handoff does not verify the mailbox, preserved fields, or delivery.

| Client | Android SENDTO | iOS open attempt | Desktop install candidates | Compose attempts |
| --- | --- | --- | --- | --- |
| SamsungEmail | com.samsung.android.email.provider | — | — | android |
| FairEmail | eu.faircode.email | — | — | android |
| K9Mail | com.fsck.k9 | — | — | android |
| AquaMail | org.kman.AquaMail | Associated HTTPS | — | android |

```dart
final client=DeeplinkX();
final draft=MailDraft(to:['reader@example.org'],subject:'Review');
await client.launchMailComposer([SamsungEmail.compose(draft:draft)]);
```

Use launchMailApp for an ordered selection, or select a single client to prevent retries in a different one. Use filterInstalledApps only for queryable clients. An iOS associated link tries universal-links-only dispatch, which cannot discover installations. Add the listed schemes or packages to the example visibility configuration when probing. A scheme can open the app without selecting an inbox. A dash means no native target. Unsupported actions fail closed. Browser access via launchApp is a product or login page only. Never log draft data.

Retest with a different default client, absent and disabled clients, signed-out accounts, Unicode, plus addresses, CC and BCC. Check every field in a real composer. No inbox, folder, sender selection, thread or encryption guarantee.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Android email intent](https://developer.android.com/guide/components/intents-common#Email)
* [Mail research and provider listings](https://github.com/DeepLinkX/DeeplinkX/blob/5df0e28a7bbde775f5addf7c772f3f7a2642d2a7/doc/plans/email/sources.md)
* [SamsungEmail Android](https://play.google.com/store/apps/details?id=com.samsung.android.email.provider)
* [SamsungEmail](https://www.samsung.com/)
* [FairEmail Android](https://play.google.com/store/apps/details?id=eu.faircode.email)
* [FairEmail](https://email.faircode.eu/)
* [K9Mail Android](https://play.google.com/store/apps/details?id=com.fsck.k9)
* [K9Mail](https://k9mail.app/)
* [AquaMail Android](https://play.google.com/store/apps/details?id=org.kman.AquaMail)
* [AquaMail iOS](https://apps.apple.com/app/id1633468505)
* [AquaMail](https://www.aqua-mail.com/)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `AquaMail.open()` · `aqua_mail` · [Google Play](https://play.google.com/store/apps/details?id=org.kman.AquaMail) · [App Store](https://apps.apple.com/app/id1633468505) · [Aqua Mail](https://www.aqua-mail.com/)
* `FairEmail.open()` · `fair_email` · [Google Play](https://play.google.com/store/apps/details?id=eu.faircode.email) · [FairEmail](https://email.faircode.eu/)
* `K9Mail.open()` · `k9_mail` · [Google Play](https://play.google.com/store/apps/details?id=com.fsck.k9) · [K-9 Mail](https://k9mail.app/)
* `SamsungEmail.open()` · `samsung_email` · [Google Play](https://play.google.com/store/apps/details?id=com.samsung.android.email.provider) · [Samsung Email](https://www.samsung.com/)
