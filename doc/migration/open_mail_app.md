# Migrating from `open_mail_app`

Compared with [open_mail_app 0.4.5](https://pub.dev/packages/open_mail_app/versions/0.4.5) and its [example](https://pub.dev/packages/open_mail_app/versions/0.4.5/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** for opening caller-selected clients. **Unsupported** for enumerating all installed mail apps or presenting a built-in picker.

Use `filterInstalledApps` to check only the clients you configured. Preserve their order and let the user choose a visible client. Pass that client alone to `launchMailApp` or pass the ordered list to try the next client after a failed launch. The default allows only native routes.

With the provider releases installed, check Gmail, Outlook and Proton Mail on Android and iOS, Outlook and Proton Mail on macOS and Windows, and Proton Mail on Linux. On web, use explicit web fallback to open a site. Browsers cannot enumerate installed clients.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
await OpenMailApp.openMailApp();
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Follow [platform setup](../getting-started.md) with only the providers you use. Check Android manifest visibility and iOS query schemes on a clean install.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> openInbox(List<MailApp> clients) =>
    DeeplinkX().launchMailApp(clients);
```

Replace the old didOpen/canOpen branch with the launch result. Use your own picker to present multiple clients. Supply registered clients in preference order. The default disables fallback. No mailbox is selected on the user's behalf. See the [provider list](../apps/README.md) for supported clients.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep open_mail_app if you need automatic discovery, a native picker or features beyond opening the selected app.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove open_mail_app`. Keep platform declarations needed by other providers.
