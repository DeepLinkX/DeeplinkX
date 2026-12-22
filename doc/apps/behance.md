# Add Behance, Patreon destinations

Open a creator page, project or gated post. Check private content and membership prompts. Never start a subscription.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Behance | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Patreon | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Behance.openLink(link:Uri.parse('https://www.behance.net/gallery/123/Example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.behance.behance
* com.patreon.android

## Remaining checks

* Behance — Project and creator profile. Test public and private projects and preserve project identifiers.
* Patreon — Creator page, post and collection. Verify gated content handling without starting membership.

## Other examples

```dart
await DeeplinkX().launchAction(Patreon.openLink(link:Uri.parse('https://www.patreon.com/posts/example-123')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Behance Android identity](https://play.google.com/store/apps/details?id=com.behance.behance)
* [Patreon Android identity](https://play.google.com/store/apps/details?id=com.patreon.android)
* [Behance](https://help.behance.net/hc/en-us/articles/19288565618971-Guide-Sharing-and-Embedding-Behance-Content)
* [Patreon](https://support.patreon.com/hc/en-us/articles/8641994390413-How-to-get-traffic-to-your-Creator-page)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
