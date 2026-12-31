# Add ONE store destinations

Open a product by ONE store PID. Reject package IDs passed as PIDs. Test competing stores and a missing client.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| OneStore | Native URI | — | — | — | — | — |

```dart
await DeeplinkX().launchAction(OneStore.openAppPage(pid:'0000753446'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.

Routes to the registered ONE store handler. Preserve leading zeros in the PID.

## Device checks

* ONE store — Product page by PID. Android. Reject a package ID in the PID field. Test missing client and carrier variants. Exclude update commands.

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Product protocol](https://onestore-dev.gitbook.io/dev/eng/tools/app-links/reference)
* [ONE store](https://onestore-dev.gitbook.io/dev/eng/tools/app-links)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--stores`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `OneStore.open()` · `one_store` · [ONE store](https://m.onestore.co.kr/) · [Provider artwork](https://m.onestore.co.kr/v2/images/main/onestore_app_icon.png)
