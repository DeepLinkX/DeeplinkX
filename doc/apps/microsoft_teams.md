# Add Microsoft Teams, Notion destinations

Open a workspace thread, page or block. Preserve the tenant, workspace and fragment. Test denied access.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| MicrosoftTeams | Package HTTPS | Associated HTTPS | Native URI | Native URI | — | HTTPS |
| Notion | Package HTTPS | Associated HTTPS | Native URI | Native URI | — | HTTPS |

```dart
await DeeplinkX().launchAction(MicrosoftTeams.openLink(link:Uri.parse('https://teams.microsoft.com/l/message/example/123')));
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
await DeeplinkX().launchAction(Notion.openLink(link:Uri.parse('https://www.notion.so/Example-0123456789abcdef0123456789abcdef#block')));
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
