# Add KakaoTalk, WeChat, Zalo destinations

Test official accounts, chat and mini-app links. Check issued links and SDK requirements. Embedded widgets alone do not qualify.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| KakaoTalk | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| WeChat | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Zalo | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(KakaoTalk.openChat(account: '_example'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.kakao.talk
* com.tencent.mm
* com.zing.zalo

## Device checks

* KakaoTalk — Channel profile, chat and shared URL. Identify any application key and SDK requirement before accepting a URL-only route.
* WeChat — Official account, shared article and Mini Program. Require an issued link and verify Weixin differences. Check registration and expiry.
* Zalo — Official account, chat and share. Separate web widgets from an external action. Check recipient retention.

## Other examples

```dart
await DeeplinkX().launchAction(WeChat.openArticle(articleId: 'example'));
await DeeplinkX().launchAction(Zalo.openProfile(username: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [KakaoTalk Android identity](https://play.google.com/store/apps/details?id=com.kakao.talk)
* [WeChat Android identity](https://play.google.com/store/apps/details?id=com.tencent.mm)
* [Zalo Android identity](https://play.google.com/store/apps/details?id=com.zing.zalo)
* [KakaoTalk](https://developers.kakao.com/docs/en/kakaotalk-channel/common)
* [WeChat](https://apps.apple.com/us/app/wechat/id414478124)
* [Zalo](https://developers.zalo.me/docs/social/share)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `KakaoTalk.open()` · `kakao_talk` · [Google Play](https://play.google.com/store/apps/details?id=com.kakao.talk) · [App Store](https://apps.apple.com/app/id362057947) · [KakaoTalk](https://www.kakaocorp.com/)
* `WeChat.open()` · `we_chat` · [Google Play](https://play.google.com/store/apps/details?id=com.tencent.mm) · [App Store](https://apps.apple.com/app/id414478124) · [WeChat](https://www.wechat.com/)
* `Zalo.open()` · `zalo` · [Google Play](https://play.google.com/store/apps/details?id=com.zing.zalo) · [App Store](https://apps.apple.com/app/id579523206) · [Zalo](https://zalo.me/)
