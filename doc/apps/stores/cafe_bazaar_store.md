# Cafe Bazaar Store Deeplinks

DeeplinkX provides support for opening the Cafe Bazaar app store and specific app pages.

## Available Actions

### Launch Cafe Bazaar Store
```dart
final deeplinkX = DeeplinkX();

// Simple launch
await deeplinkX.launchApp(CafeBazaarStore.open());

// Launch with fallback disabled
await deeplinkX.launchApp(CafeBazaarStore.open(), fallback: DeeplinkFallback.none);
```

### Launch Cafe Bazaar App Page Action
```dart
final deeplinkX = DeeplinkX();

// Simple action
await deeplinkX.launchAction(CafeBazaarStore.openAppPage(
  packageName: 'com.example.app',
  referrer: 'utm_source=deeplink_x',  // Optional
));

// Action with fallback disabled
await deeplinkX.launchAction(
  CafeBazaarStore.openAppPage(
    packageName: 'com.example.app',
  ),
  fallback: DeeplinkFallback.none,
);
```

## Parameters

- `packageName` (required): The package name of the app to open (e.g., 'com.example.app')
- `referrer` (optional): A parameter for tracking the source of the install

## Platform-Specific Configuration

### Android
Add the following to your `android/app/src/main/AndroidManifest.xml` inside the `<queries>` tag:
```xml
<queries>
    <package android:name="com.farsitel.bazaar" />
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
    </intent>
</queries>
```

## URL Schemes

### Native App URIs

- Open App Page: `bazaar://details?id=com.example.app`

### Web Fallback URIs

- Open App Page: `https://cafebazaar.ir/app/com.example.app`

## Fallback Behavior

`redirectToStore` tries eligible native listings in the order supplied. It returns a failure if none accepts the handoff. To allow an HTTPS fallback for a single listing, use `launchAction` with `webOnly` (the default) or `storeThenWeb`. `none` and `storeOnly` never add a browser route.

## Fallback Support for Actions

| Action      | Web Fallback |
| ----------- | ------------ |
| open        | ✅            |
| openAppPage | ✅            |

## Check If Cafe Bazaar Store Is Installed

```dart
final deeplinkX = DeeplinkX();
final isInstalled = await deeplinkX.isAppInstalled(CafeBazaarStore());
```
