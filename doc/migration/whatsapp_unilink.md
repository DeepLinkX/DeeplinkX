# Migrating from `whatsapp_unilink`

Compared with [whatsapp_unilink 2.1.0](https://pub.dev/packages/whatsapp_unilink/versions/2.1.0) and its [example](https://pub.dev/packages/whatsapp_unilink/versions/2.1.0/example) on 22 December 2026. The older snippet assumes the original import and configured objects. Use your own registered IDs.

## Which calls can move?

**Supported** for forming an international chat link on Flutter targets. **Partial** for phone normalization if the source accepts local formats. **Unsupported** for contact discovery.

Supported describes the API in this example. Partial means only a subset transfers. Unsupported means this example offers no equivalent. Check actual app versions and devices before removing a working path.

## Before

```dart
final link = WhatsAppUnilink(phoneNumber: '+12025550123', text: 'Hi');
```

## With DeeplinkX

Run `flutter pub add deeplink_x` after the API below is released. No installation query is needed for serialization.

```dart
import 'package:deeplink_x/deeplink_x.dart';

Uri? makeLink() => DeeplinkX().webLink(WhatsApp.chatInternational(
  phoneNumber: '+1 (202) 555-0123',
  message: 'Hi',
));
```

Move `text` to `message`. Supply international digits with a leading plus. Use plain text, handle validation errors and check for null before sharing the URL. The legacy chat constructor remains available.

The return value is a URI. Building it never checks availability or opens an application.

## When to keep the current package

Retain the original for standalone Dart use or source-specific formatting rules.

Exercise the supported destinations and a missing handler with test data. After migrating the last call, remove unused imports and run `flutter pub remove whatsapp_unilink`. Keep platform declarations needed by other providers.
