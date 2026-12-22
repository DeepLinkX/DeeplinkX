# Add Flathub, Snap Store destinations

Resolve Linux listings by Flatpak ID or snap name. Verify remote and publisher. A software center launch alone is insufficient.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Flathub | — | — | — | — | Native URI | HTTPS |
| SnapStore | — | — | — | — | Native URI | HTTPS |

```dart
await DeeplinkX().launchAction(Flathub.openAppPage(appId:'org.telegram.desktop'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.

AppStream selects a software center and cannot guarantee which remote supplies the app.

## Device checks

* Flathub — Listing by Flatpak application ID. Linux. Check the named remote. A generic software center cannot prove a Flathub result.
* Snap Store — Listing by snap name and publisher page. Linux. Verify the publisher separately from the snap slug. Exclude install commands.

## Other examples

```dart
await DeeplinkX().launchAction(SnapStore.openAppPage(snap:'telegram-desktop'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [AppStream URI](https://distributions.freedesktop.org/software/appstream/docs/sect-AppStream-Misc-URIHandler.html)
* [Flathub](https://flathub.org/en/apps/org.telegram.desktop?appId=org.telegram.desktop)
* [Snap Store](https://snapcraft.io/telegram-desktop)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
