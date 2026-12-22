# WhatsApp Business

Add `com.whatsapp.w4b` to Android package visibility with `dart run deeplink_x:configure --apps whatsapp_business`. Explicitly target the Business package on Android. If it rejects the link, no implicit personal WhatsApp or browser launch follows. Confirm routing with both editions installed.

Use `await DeeplinkX().launchApp(WhatsAppBusiness.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(WhatsAppBusiness.chatInternational(phoneNumber:'+1 (202) 555-0123',message:'Hi'));
```

The [Play listing](https://play.google.com/store/apps/details?id=com.whatsapp.w4b) identifies the Android package. See the [link reference](https://faq.whatsapp.com/5913398998672934/). Checked on 2026-12-22. Device confirmation is pending.
