# Add X, LinkedIn, Facebook, Messenger, Reddit destinations

Open the selected destination from Flutter.  Messenger opens a business thread only. It cannot safely inherit post or attachment content. X, LinkedIn, Facebook and Reddit receive link composer requests. Reconcile with R30 after its ShareAction API is available.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| XPost | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| LinkedInShare | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| FacebookShare | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| RedditShare | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Messenger | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(XPost.shareUrl(url:Uri.https('example.org')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.twitter.android
* com.linkedin.android
* com.facebook.katana
* com.reddit.frontpage
* com.facebook.orca

## Other examples

```dart
await DeeplinkX().launchAction(LinkedInShare.shareUrl(url:Uri.https('example.org')));
await DeeplinkX().launchAction(FacebookShare.shareUrl(url:Uri.https('example.org')));
await DeeplinkX().launchAction(RedditShare.shareUrl(url:Uri.https('example.org')));
await DeeplinkX().launchAction(Messenger.openLink(link:Uri.parse('https://m.me/example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [X intent](https://developer.x.com/en/docs/x-for-websites/tweet-button/guides/web-intent)
* [Reddit sharing](https://support.reddithelp.com/hc/en-us/articles/53602138490388-How-do-I-share-Reddit-content-off-Reddit)
* [Meta sharing](https://developers.facebook.com/docs/sharing/)
* [RedditShare Android identity](https://play.google.com/store/apps/details?id=com.reddit.frontpage)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
