# Add Tumblr, Medium destinations

Open a publication or story and test a link composer. Preserve canonical URL, title and caption. Keep private story links out of logs.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| Tumblr | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Medium | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(Tumblr.openLink(link:Uri.parse('https://www.tumblr.com/example/123')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.tumblr
* com.medium.reader

## Remaining checks

* Tumblr — Blog, post and link composer. Preserve canonical URL and title. Require confirmation in the composer.
* Medium — Profile, publication and story. Verify custom domains. Keep access-bearing links private.

## Other examples

```dart
await DeeplinkX().launchAction(Medium.openLink(link:Uri.parse('https://medium.com/@example')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [Tumblr Android identity](https://play.google.com/store/apps/details?id=com.tumblr)
* [Medium Android identity](https://play.google.com/store/apps/details?id=com.medium.reader)
* [Tumblr](https://help.tumblr.com/knowledge-base/share-button-documentation/)
* [Medium](https://help.medium.com/hc/en-us/articles/115004746707-Your-profile-page-URL)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
