# Open GitHub profiles, repositories, files, issues and pull requests

Open the selected destination from Flutter.  Use profile, repository, issue and pull request URLs. Existing contact providers remain separate. Use only a validated HTTPS URL for a public website.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| GitHub | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(GitHub.openIssue(owner: 'DeepLinkX', repository: 'DeeplinkX', issueNumber: '1'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.github.android

## Other examples

See the example above.

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [GitHub Mobile](https://docs.github.com/en/get-started/using-github/github-mobile)
* [GitHub Android identity](https://play.google.com/store/apps/details?id=com.github.android)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## Files

`GitHub.openFile(owner: 'DeepLinkX', repository: 'DeeplinkX', ref: 'master', pathSegments: ['lib', 'deeplink_x.dart'])` opens a file without fetching it. Pass raw path segments. Supply a commit SHA for a permanent link or when a branch contains slashes. Check that the selected ref and file survive the native handoff. [GitHub file links](https://docs.github.com/en/repositories/working-with-files/using-files/getting-permanent-links-to-files) checked 31 December 2026.

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `GitHub.open()` · `git_hub` · [Google Play](https://play.google.com/store/apps/details?id=com.github.android) · [App Store](https://apps.apple.com/app/id1477376905) · [GitHub](https://github.com/)
