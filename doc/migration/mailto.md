# Migrating from `mailto`

Compared with [mailto 2.0.0](https://pub.dev/packages/mailto/versions/2.0.0) and its [example](https://pub.dev/packages/mailto/versions/2.0.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for URI construction on all Dart targets of this Flutter package. **Unsupported** for sending mail or attaching files through this builder.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
final uri = Mailto(to: ['help@example.org'], subject: 'A & B').toString();
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. No native configuration is needed to build a URI.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Uri supportLink() => MailDraft(
  to: ['help@example.org'],
  subject: 'A & B',
).toUri();
```

Pass plain addresses and unescaped subject and body. Compare decoded fields, including Unicode, cc, bcc and line breaks. Call `toString()` only for a string consumer. No URL launcher dependency is needed for serialization.

The return value is a URI. Building it never checks availability or opens an application.

## When to keep the current package

Keep mailto in standalone Dart projects or if you use its validation helpers directly.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove mailto`. Keep platform declarations needed by other providers.
