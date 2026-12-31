# WhatsApp Business

Add `com.whatsapp.w4b` to Android package visibility with `dart run deeplink_x:configure --apps whatsapp_business`. Chat targets the Business package on Android and uses the `whatsapp-smb` scheme on iOS. There is no generic action fallback to personal WhatsApp. Verify with both editions installed.

Use `await DeeplinkX().launchApp(WhatsAppBusiness.open())` to open the app directly.

```dart
await DeeplinkX().launchAction(WhatsAppBusiness.chatInternational(phoneNumber:'+1 (202) 555-0123',message:'Hi'));
```

The [Play listing](https://play.google.com/store/apps/details?id=com.whatsapp.w4b) identifies the Android package. See the [link reference](https://faq.whatsapp.com/5913398998672934/). Checked on 2026-12-22.

## iOS and desktop setup

Run `dart run deeplink_x:configure --apps whatsapp_business` to include `whatsapp-smb` in `LSApplicationQueriesSchemes`. Check the [iOS listing](https://apps.apple.com/us/app/whatsapp-business/id1386412985) and test the app both installed and missing. `launchApp` can offer the provider website on all six platforms under a web-enabled policy. Installation checks describe native availability only.

The [WhatsApp iOS integration guide](https://faq.whatsapp.com/425247423114725/) describes the send action. The [observed Business scheme](https://techdevnotes.com/apps/ios/whatsapp-business/1386412985/tech-stack/26.47.74) needs separate device verification. A plain wa.me or web.whatsapp.com URL cannot guarantee a Business account. Desktop and web users can open the provider website but cannot target a Business conversation through this action.

Checked on 22 December 2026. Verify real-device handoff and every populated field before release. Never log draft URLs.

## Share text

```dart
await DeeplinkX().launchAction(WhatsAppBusiness.shareText(text:'Hello'));
```

The [Play listing](https://play.google.com/store/apps/details?id=com.whatsapp.w4b) identifies the Android package. See the [link reference](https://developer.android.com/training/sharing/send). Checked on 2026-12-22.

## iOS and desktop setup

Run `dart run deeplink_x:configure --apps whatsapp_business` to include `whatsapp-smb` in `LSApplicationQueriesSchemes`. Check the [iOS listing](https://apps.apple.com/us/app/whatsapp-business/id1386412985) and test the app both installed and missing. `launchApp` can offer the provider website on all six platforms under a web-enabled policy. Installation checks describe native availability only.

The [WhatsApp iOS integration guide](https://faq.whatsapp.com/425247423114725/) describes the send action. The [observed Business scheme](https://techdevnotes.com/apps/ios/whatsapp-business/1386412985/tech-stack/26.47.74) needs separate device verification. A plain wa.me or web.whatsapp.com URL cannot guarantee a Business account. Desktop and web users can open the provider website but cannot target a Business conversation through this action.

Checked on 22 December 2026. Verify real-device handoff and every populated field before release. Never log draft URLs.

The composer implements `ShareAction` so it can participate in ordered sharing on its supported platforms.
