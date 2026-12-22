# WhatsApp Business

Add `com.whatsapp.w4b` to Android package visibility with `dart run deeplink_x:configure --apps whatsapp_business`. Send a plain-text draft to the Business edition on Android. A successful handoff does not mean the user sent the message.

Use `await DeeplinkX().launchApp(WhatsAppBusiness.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(WhatsAppBusiness.shareText(text:'Hello'));
```

The [Play listing](https://play.google.com/store/apps/details?id=com.whatsapp.w4b) identifies the Android package. See the [link reference](https://developer.android.com/training/sharing/send). Checked on 2026-12-22. Device confirmation is pending.
