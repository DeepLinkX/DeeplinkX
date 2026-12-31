# Add Tumblr, Medium destinations

Open a publication or story and test a link composer. Preserve canonical URL, title and caption. Keep private story links out of logs.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Tumblr | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Medium | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Tumblr.openPost(blog: 'example', postId: '123'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.tumblr
* com.medium.reader

## Device checks

* Tumblr — Blog, post and link composer. Preserve canonical URL and title. Require confirmation in the composer.
* Medium — Profile, publication and story. Verify custom domains. Keep access-bearing links private.

## Other examples

```dart
await DeeplinkX().launchAction(Medium.openProfile(username: 'example'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [Tumblr Android identity](https://play.google.com/store/apps/details?id=com.tumblr)
* [Medium Android identity](https://play.google.com/store/apps/details?id=com.medium.reader)
* [Tumblr](https://help.tumblr.com/knowledge-base/share-button-documentation/)
* [Medium](https://help.medium.com/hc/en-us/articles/115004746707-Your-profile-page-URL)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `Medium.open()` · `medium` · [Google Play](https://play.google.com/store/apps/details?id=com.medium.reader) · [App Store](https://apps.apple.com/app/id828256236) · [Medium](https://medium.com/)
* `Tumblr.open()` · `tumblr` · [Google Play](https://play.google.com/store/apps/details?id=com.tumblr) · [App Store](https://apps.apple.com/app/id305343404) · [Tumblr](https://www.tumblr.com/)
