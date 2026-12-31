# Play Store Deeplinks

DeeplinkX provides support for opening the Google Play Store and specific app pages.

## Available Actions

### Launch Play Store App
```dart
final deeplinkX = DeeplinkX();

// Simple launch
await deeplinkX.launchApp(PlayStore.open());

// Launch with fallback disabled
await deeplinkX.launchApp(PlayStore.open(), fallback: DeeplinkFallback.none);
```

### Launch App Page Action
```dart
final deeplinkX = DeeplinkX();

// Simple action
await deeplinkX.launchAction(PlayStore.openAppPage(
  packageName: 'com.example.app',
  referrer: 'utm_source=deeplink_x&utm_medium=example',  // Optional
  language: 'en',  // Optional
));

// Action with fallback disabled
await deeplinkX.launchAction(
  PlayStore.openAppPage(
    packageName: 'com.example.app',
  ),
  fallback: DeeplinkFallback.none,
);
```

## Parameters

### Package Name

The package name is the unique identifier for an Android app in the Play Store. It typically follows a reverse domain name pattern (e.g., `com.example.app`).

### Referrer

The referrer parameter is used for tracking the source of an app installation. It's commonly used for attribution and analytics purposes.

### Language (hl)

The `hl` parameter specifies the language to display the Play Store content in. It uses ISO 639-1 language codes (e.g., 'en' for English, 'fr' for French, 'de' for German, 'ja' for Japanese, etc.).

## Platform-Specific Configuration

### Android
Add the following to your `android/app/src/main/AndroidManifest.xml` inside the `<queries>` tag:
```xml
<queries>
    <package android:name="com.android.vending" />
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
    </intent>
</queries>
```

### iOS

On iOS the Play Store has no native route. Use a web-enabled policy for a browser handoff.

## URL Schemes

DeeplinkX uses the following URL schemes for Play Store actions:

### Listing links

`PlayStore.openAppPage` builds `https://play.google.com/store/apps/details?id=<package_name>` and includes `referrer` and `hl` when supplied. The Android native route targets `com.android.vending`. A browser can handle the URL only as a separate web fallback.

## Fallback Behavior

`redirectToStore` tries eligible native listings in the order supplied. It returns a failure if none accepts the handoff. To allow an HTTPS fallback for a single listing, use `launchAction` with `webOnly` (the default) or `storeThenWeb`. `none` and `storeOnly` never add a browser route.

## Fallback Support for Actions

| Action      | Web Fallback |
| ----------- | ------------ |
| open        | ✅            |
| openAppPage | ✅            |

## Check If Play Store Is Installed

```dart
final deeplinkX = DeeplinkX();
final isInstalled = await deeplinkX.isAppInstalled(PlayStore());
```


## Open Google Play subscriptions

Use launchAction to preserve the same destination when the browser handles the link. Subscription changes still require user action in Google Play.

```dart
await DeeplinkX().launchAction(PlayStore.openSubscriptions());
```

[Provider reference](https://developer.android.com/google/play/billing/subscriptions) checked on 2026-12-22. Verify the destination on each supported device before release.

## Search Google Play apps

Use launchAction to preserve the same destination when the browser handles the link. Search results are limited to apps.

```dart
await DeeplinkX().launchAction(PlayStore.search(query: 'Coffee & tea'));
```

[Provider reference](https://developer.android.com/distribute/marketing-tools/linking-to-google-play) checked on 2026-12-22. Verify the destination on each supported device before release.

## Open a Google Play developer page

Use launchAction to preserve the same destination when the browser handles the link. Pass the numeric developer ID as a string to preserve large IDs.

```dart
await DeeplinkX().launchAction(PlayStore.openDeveloperPage(developerId: '5700313618786177705'));
```

[Provider reference](https://developer.android.com/distribute/marketing-tools/linking-to-google-play) checked on 2026-12-22. Verify the destination on each supported device before release.
