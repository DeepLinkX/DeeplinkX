# Migrating from `contactus`

Compared with [contactus 1.2.3](https://pub.dev/packages/contactus/versions/1.2.3) and its [example](https://pub.dev/packages/contactus/versions/1.2.3/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Partial** on Android and iOS for the phone button. **Unsupported** for rendering the contact widget or initiating unattended calls.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
ContactUs(companyName: 'Shop', email: 'help@example.org', phoneNumber: '+12025550123');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. Use [platform setup](../getting-started.md) for any targeted apps. A system chooser needs a compatible handler. Avoid a blanket installed-app query.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Future<DeeplinkLaunchResult> openDestination() =>
    DeeplinkX().launchAction(SystemPhone.dial(number: '+12025550123'));
```

Wire the original phoneNumber to number in your own button. Leave companyName, logo, email and other fields in the contact page. The dialer still requires user action. Test with synthetic numbers without placing a call.

Inspect `DeeplinkLaunchSucceeded.route` and `usedFallback`, or handle `DeeplinkLaunchFailed.reason`. A successful handoff says nothing about completion in the destination app.

## When to keep the current package

Keep contactus for a ready-made screen, brand assets or other contact fields.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove contactus`. Keep platform declarations needed by other providers.
