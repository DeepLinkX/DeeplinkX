# Myket Store Deeplinks

DeeplinkX provides support for opening the Myket app store and specific app pages, including app details and reviews.

## Available Actions

### Launch Myket Store
```dart
final deeplinkX = DeeplinkX();

// Simple launch
await deeplinkX.launchApp(MyketStore.open());

// Launch with fallback disabled
await deeplinkX.launchApp(MyketStore.open(), fallback: DeeplinkFallback.none);
```

### Launch Myket App Page Action
```dart
final deeplinkX = DeeplinkX();

// Simple action
await deeplinkX.launchAction(MyketStore.openAppPage(
  packageName: 'com.example.app',
  referrer: 'utm_source=deeplink_x',  // Optional
));

// Action with fallback disabled
await deeplinkX.launchAction(
  MyketStore.openAppPage(
    packageName: 'com.example.app',
  ),
  fallback: DeeplinkFallback.none,
);
```

### Launch App Review Page Action
```dart
final deeplinkX = DeeplinkX();

// Simple action
await deeplinkX.launchAction(MyketStore.rateApp(
  packageName: 'com.example.app',
));

// Action with fallback disabled
await deeplinkX.launchAction(
  MyketStore.rateApp(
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
    <package android:name="ir.mservices.market" />
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
    </intent>
</queries>
```

## URL Schemes

### Native App URIs

- Open App Page: `myket://details?id=com.example.app`
- Rate App: `myket://comment?id=com.example.app`

### Web Fallback URIs

- Open App Page: `https://myket.ir/app/com.example.app`

## Fallback Behavior

`redirectToStore` tries eligible native listings in the order supplied. It returns a failure if none accepts the handoff. To allow an HTTPS fallback for a single listing, use `launchAction` with `webOnly` (the default) or `storeThenWeb`. `none` and `storeOnly` never add a browser route.

## Fallback Support for Actions

| Action      | Web Fallback |
| ----------- | ------------ |
| open        | ✅            |
| openAppPage | ✅            |
| rateApp     | ❌            |

## Check If Myket Store Is Installed

```dart
final deeplinkX = DeeplinkX();
final isInstalled = await deeplinkX.isAppInstalled(MyketStore());
```
