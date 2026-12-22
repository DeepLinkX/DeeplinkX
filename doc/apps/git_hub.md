# Add GitHub and contact destinations destinations

Open the selected destination from Flutter.  Use profile, repository, issue and pull request URLs. Existing contact providers remain separate. Use only a validated HTTPS URL for a public website.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| GitHub | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(GitHub.openLink(link:Uri.parse('https://github.com/DeepLinkX/DeeplinkX/issues/1')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.github.android

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [GitHub Mobile](https://docs.github.com/en/get-started/using-github/github-mobile)
* [GitHub Android identity](https://play.google.com/store/apps/details?id=com.github.android)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
