# Add KakaoTalk, WeChat, Zalo destinations

Test official accounts, chat and mini-app links. Check issued links and SDK requirements. Embedded widgets alone do not qualify.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| KakaoTalk | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| WeChat | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Zalo | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(KakaoTalk.openLink(link:Uri.parse('https://pf.kakao.com/_example/chat')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.kakao.talk
* com.tencent.mm
* com.zing.zalo

## Remaining checks

* KakaoTalk — Channel profile, chat and shared URL. Identify any application key and SDK requirement before accepting a URL-only route.
* WeChat — Official account, shared article and Mini Program. Require an issued link and verify Weixin differences. Check registration and expiry.
* Zalo — Official account, chat and share. Separate web widgets from an external action. Check recipient retention.

## Other examples

```dart
await DeeplinkX().launchAction(WeChat.openLink(link:Uri.parse('https://mp.weixin.qq.com/s/example')));
await DeeplinkX().launchAction(Zalo.openLink(link:Uri.parse('https://zalo.me/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [KakaoTalk Android identity](https://play.google.com/store/apps/details?id=com.kakao.talk)
* [WeChat Android identity](https://play.google.com/store/apps/details?id=com.tencent.mm)
* [Zalo Android identity](https://play.google.com/store/apps/details?id=com.zing.zalo)
* [KakaoTalk](https://developers.kakao.com/docs/en/kakaotalk-channel/common)
* [WeChat](https://apps.apple.com/us/app/wechat/id414478124)
* [Zalo](https://developers.zalo.me/docs/social/share)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
