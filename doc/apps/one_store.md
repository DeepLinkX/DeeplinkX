# Add ONE store destinations

Open a product by ONE store PID. Reject package IDs passed as PIDs. Test competing stores and a missing client.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| OneStore | Native URI | — | — | — | — | — |

```dart
await DeeplinkX().launchAction(OneStore.openAppPage(pid:'0000753446'));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.

Routes to the registered ONE store handler. Preserve leading zeros in the PID.

## Remaining checks

* ONE store — Product page by PID. Android. Reject a package ID in the PID field. Test missing client and carrier variants. Exclude update commands.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Product protocol](https://onestore-dev.gitbook.io/dev/eng/tools/app-links/reference)
* [ONE store](https://onestore-dev.gitbook.io/dev/eng/tools/app-links)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
