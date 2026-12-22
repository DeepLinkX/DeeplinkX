# Add Google Meet, Cisco Webex, Jitsi Meet destinations

Open a meeting URL in the intended client. Retain tenant host and opaque invite data. No meeting creation or host mode.

| Destination | Android | iOS | macOS | Windows | Linux | Web fallback |
| --- | --- | --- | --- | --- | --- | --- |
| GoogleMeet | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| Webex | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |
| JitsiMeet | Package HTTPS | Associated HTTPS | — | — | — | HTTPS |

```dart
await DeeplinkX().launchAction(GoogleMeet.openLink(link:Uri.parse('https://meet.google.com/abc-defg-hij')));
```

These are experimental actions outside the verified app catalog. Use launchAction, not installation discovery. The table shows attempted routes. An associated HTTPS request uses iOS universal-links-only dispatch. Android targets the listed package where specified. A dash means no native route is selected. A native URI uses the registered handler unless package targeting is available. For HTTPS destinations all hosts can use the exact browser fallback if allowed. Use DeeplinkFallback.none to prohibit browser fallback. Validate the specific content, missing handler and competing clients on physical devices. Use synthetic data, never log invitations, and keep user confirmation in the target app.



Android visibility for installation checks

* com.google.android.apps.tachyon
* com.cisco.webex.meetings
* org.jitsi.meet

## Remaining checks

* Google Meet — Meeting by code or full invitation. Validate the meeting host. Test signed-out and waiting room behavior.
* Cisco Webex — Meeting URL and personal room. Verify tenant domain and preserve encoded invitation data.
* Jitsi Meet — Open an existing room on a chosen server. Restrict to the supplied trusted origin. Do not silently create a new room or switch hosts.

## Other examples

```dart
await DeeplinkX().launchAction(Webex.openLink(link:Uri.parse('https://example.webex.com/meet/room')));
await DeeplinkX().launchAction(JitsiMeet.openLink(instance:Uri.https('meet.jit.si'),link:Uri.parse('https://meet.jit.si/ExampleRoom')));
```

## Evidence

Reviewed on 22 December 2026. Verify each claimed destination on an installed device before release.

* [GoogleMeet Android identity](https://play.google.com/store/apps/details?id=com.google.android.apps.tachyon)
* [Webex Android identity](https://play.google.com/store/apps/details?id=com.cisco.webex.meetings)
* [JitsiMeet Android identity](https://play.google.com/store/apps/details?id=org.jitsi.meet)
* [Google Meet](https://support.google.com/meet/answer/9303069/join-a-meeting?co=GENIE.Platform%3DDesktop)
* [Cisco Webex](https://help.webex.com/en-us/article/ga1mli)
* [Jitsi Meet](https://jitsi.github.io/handbook/docs/user-guide/user-guide-start-a-jitsi-meeting/)
* [iOS native-only opening](https://developer.apple.com/documentation/uikit/uiapplication/openexternalurloptionskey/universallinksonly)
* [Android intents](https://developer.android.com/guide/components/intents-common)
