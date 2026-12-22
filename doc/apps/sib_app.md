# Add SibApp, Sibche, Anardoni destinations

Open Iranian app listings and test Persian search. Check each mobile edition. Avoid subscription, signing, provisioning and install flows. Supply the public listing from the provider. Treat examples as synthetic. Android uses browser fallback until edition targeting is verified.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| SibApp | — | Associated HTTPS | — | — | — | HTTPS |
| Sibche | — | Associated HTTPS | — | — | — | HTTPS |
| Anardoni | — | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(SibApp.openLink(link:Uri.parse('https://sibapp.com/applications/example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



## Remaining checks

* SibApp — App page and Persian search. iOS. Distinguish product page, account and provisioning flows.
* Sibche — Listing, search and publisher. iOS. Verify stable identifiers and a public detail URL without authentication.
* Anardoni — Listing by edition and search. Check iOS and Android separately. Keep signing and installation out of scope.

## Other examples

```dart
await DeeplinkX().launchAction(Sibche.openLink(link:Uri.parse('https://sibche.com/applications/example')));
await DeeplinkX().launchAction(Anardoni.openLink(link:Uri.parse('https://anardoni.com/ios/app/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [SibApp](https://sibapp.com/)
* [Sibche](https://sibche.com/)
* [Anardoni](https://anardoni.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
