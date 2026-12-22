# Add Gemini, Claude, Microsoft Copilot destinations

Open an existing conversation share link. Test revocation and work accounts. Keep Microsoft Copilot distinct from CoPilot navigation. No new shares.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Gemini | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Claude | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| MicrosoftCopilot | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Gemini.openLink(link:Uri.parse('https://gemini.google.com/share/abc')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.google.android.apps.bard
* com.anthropic.claude
* com.microsoft.copilot

## Remaining checks

* Gemini — Open a public conversation. Preserve the issued URL. Check revoked links and account prompts.
* Claude — Open a shared chat. Test organization restrictions and revoked access. Exclude creating a share.
* Microsoft Copilot — Open a shared conversation or answer. Use a distinct provider identity from CoPilot navigation. Check consumer versus work links.

## Other examples

```dart
await DeeplinkX().launchAction(Claude.openLink(link:Uri.parse('https://claude.ai/share/abc')));
await DeeplinkX().launchAction(MicrosoftCopilot.openLink(link:Uri.parse('https://copilot.microsoft.com/shares/abc')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Gemini Android identity](https://play.google.com/store/apps/details?id=com.google.android.apps.bard)
* [Claude Android identity](https://play.google.com/store/apps/details?id=com.anthropic.claude)
* [Gemini](https://support.google.com/gemini/answer/13743730?hl=En)
* [Claude](https://support.claude.com/en/articles/10593882-share-and-unshare-chats)
* [Microsoft Copilot](https://support.microsoft.com/en-us/microsoft-365-copilot/share-conversations-responses-in-microsoft-copilot)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
