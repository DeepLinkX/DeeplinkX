# Add Google Meet, Cisco Webex, Jitsi Meet destinations

Open a meeting URL in the intended client. Retain tenant host and opaque invite data. No meeting creation or host mode.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| GoogleMeet | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Webex | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| JitsiMeet | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(GoogleMeet.openMeeting(code: 'abc-defg-hij'));
```

Use `launchAction` to open these destinations directly. They do not require installation discovery. The table lists the route for each platform. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.google.android.apps.tachyon
* com.cisco.wx2.android
* org.jitsi.meet

## Device checks

* Google Meet — Meeting by code or full invitation. Validate the meeting host. Test signed-out and waiting room behavior.
* Cisco Webex — Meeting URL and personal room. Verify tenant domain and preserve encoded invitation data.
* Jitsi Meet — Open an existing room on a chosen server. Restrict to the supplied trusted origin. Do not silently create a new room or switch hosts.

## Other examples

```dart
await DeeplinkX().launchAction(Webex.openRoom(tenant: 'example', room: 'room'));
await DeeplinkX().launchAction(JitsiMeet.openRoom(instance: Uri.https('meet.jit.si'), room: 'ExampleRoom'));
```

## Evidence

Reviewed on 22 December 2026. Before release, test each destination with the target app installed.

* [GoogleMeet Android identity](https://play.google.com/store/apps/details?id=com.google.android.apps.tachyon)
* [Webex Android identity](https://play.google.com/store/apps/details?id=com.cisco.wx2.android)
* [JitsiMeet Android identity](https://play.google.com/store/apps/details?id=org.jitsi.meet)
* [Google Meet](https://support.google.com/meet/answer/9303069/join-a-meeting?co=GENIE.Platform%3DDesktop)
* [Cisco Webex](https://help.webex.com/en-us/article/ga1mli)
* [Jitsi Meet](https://jitsi.github.io/handbook/docs/user-guide/user-guide-start-a-jitsi-meeting/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)

## App and setup

Use the ID below with `--apps`. Open the app separately from the requested action. An accepted handoff cannot confirm the selected account or content. Associated links cannot establish installation. Check the destination on each supported host with competing clients and with fallback disabled.

Listing and identity checks on 31 December 2026

* `GoogleMeet.open()` · `google_meet` · [Google Play](https://play.google.com/store/apps/details?id=com.google.android.apps.tachyon) · [App Store](https://apps.apple.com/app/id1096918571) · [Google Meet](https://meet.google.com/)
* `JitsiMeet.open()` · `jitsi_meet` · [Google Play](https://play.google.com/store/apps/details?id=org.jitsi.meet) · [App Store](https://apps.apple.com/app/id1165103905) · [Jitsi Meet](https://meet.jit.si/)
* `Webex.open()` · `webex` · [Google Play](https://play.google.com/store/apps/details?id=com.cisco.wx2.android) · [App Store](https://apps.apple.com/app/id833967564) · [Webex](https://www.webex.com/)

Use the [Webex mobile app](https://help.webex.com/article/n030135/Connect-to-Webex-Meetings-from-a-mobile-device) for meeting links. Confirm the meeting identity and leave joining to the user. Checked 31 December 2026.
