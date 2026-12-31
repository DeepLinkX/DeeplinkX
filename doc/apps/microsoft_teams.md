# Add Microsoft Teams, Notion destinations

Open a workspace thread, page or block. Preserve the tenant, workspace and fragment. Test denied access.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| MicrosoftTeams | Package HTTPS | Associated HTTPS | Native URI | Native URI | — | HTTPS |
| Notion | Package HTTPS | Associated HTTPS | Native URI | Native URI | — | HTTPS |

```dart
await DeeplinkX().launchAction(MicrosoftTeams.openMessage(threadId: 'example', messageId: '123'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.microsoft.teams
* notion.id

## Device checks

* Microsoft Teams — Chat draft, channel, message and meeting. Preserve tenant and thread IDs. Compare desktop and web with multiple accounts.
* Notion — Workspace page and block. Preserve the fragment. Test private workspaces and desktop browser preferences.

## Other examples

```dart
await DeeplinkX().launchAction(Notion.openBlock(title: 'Example', pageId: '0123456789abcdef0123456789abcdef', blockId: 'block'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Teams desktop links](https://learn.microsoft.com/en-us/microsoftteams/platform/concepts/deep-links)
* [MicrosoftTeams Android identity](https://play.google.com/store/apps/details?id=com.microsoft.teams)
* [Notion Android identity](https://play.google.com/store/apps/details?id=notion.id)
* [Microsoft Teams](https://learn.microsoft.com/en-us/microsoftteams/platform/concepts/build-and-test/deep-link-teams)
* [Notion](https://www.notion.com/help/create-links-and-backlinks)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `MicrosoftTeams.open()` · `microsoft_teams` · [Google Play](https://play.google.com/store/apps/details?id=com.microsoft.teams) · [App Store](https://apps.apple.com/app/id1113153706) · [Microsoft Teams](https://teams.microsoft.com/)
* `Notion.open()` · `notion` · [Google Play](https://play.google.com/store/apps/details?id=notion.id) · [App Store](https://apps.apple.com/app/id1232780281) · [Notion](https://www.notion.so/)

Notion uses `notion.id` for macOS installation checks. Verified against the installed app’s Info.plist on 31 December 2026. A bundle lookup cannot confirm which account or destination will open.

Microsoft Teams uses `com.microsoft.teams2` for macOS installation checks. Verified against [Microsoft deployment guidance](https://learn.microsoft.com/en-us/microsoftteams/teams-client-bulk-install) on 31 December 2026. A bundle lookup cannot confirm which account or destination will open.
