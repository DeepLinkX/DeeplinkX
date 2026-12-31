# Add Behance, Patreon destinations

Open a creator page, project or gated post. Check private content and membership prompts. Never start a subscription.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Behance | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Patreon | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Behance.openProject(projectId: '123', title: 'Example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.behance.behance
* com.patreon.android

## Device checks

* Behance — Project and creator profile. Test public and private projects and preserve project identifiers.
* Patreon — Creator page, post and collection. Verify gated content handling without starting membership.

## Other examples

```dart
await DeeplinkX().launchAction(Patreon.openPost(slug: 'example', postId: '123'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Behance Android identity](https://play.google.com/store/apps/details?id=com.behance.behance)
* [Patreon Android identity](https://play.google.com/store/apps/details?id=com.patreon.android)
* [Behance](https://help.behance.net/hc/en-us/articles/19288565618971-Guide-Sharing-and-Embedding-Behance-Content)
* [Patreon](https://support.patreon.com/hc/en-us/articles/8641994390413-How-to-get-traffic-to-your-Creator-page)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Behance.open()` · `behance` · [Google Play](https://play.google.com/store/apps/details?id=com.behance.behance) · [App Store](https://apps.apple.com/app/id489667151) · [Behance](https://www.behance.net/)
* `Patreon.open()` · `patreon` · [Google Play](https://play.google.com/store/apps/details?id=com.patreon.android) · [App Store](https://apps.apple.com/app/id1044456188) · [Patreon](https://www.patreon.com/)
