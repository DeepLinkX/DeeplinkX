# Add Aparat, Filimo destinations

Open a Persian video, channel or series. Check watch versus embed and episode IDs. No upload or download flows.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Aparat | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Filimo | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Aparat.openLink(link:Uri.parse('https://www.aparat.com/v/example')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.aparat
* com.aparat.filimo

## Remaining checks

* Aparat — Video, channel and Persian search. Distinguish a watch link from an embed or an upload.
* Filimo — Movie, series and episode. Verify content ID and regional access. Exclude downloads.

## Other examples

```dart
await DeeplinkX().launchAction(Filimo.openLink(link:Uri.parse('https://www.filimo.com/m/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Aparat](https://www.aparat.com/)
* [Filimo](https://www.filimo.com/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
