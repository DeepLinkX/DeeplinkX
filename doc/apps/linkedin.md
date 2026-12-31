# LinkedIn Deeplinks

DeeplinkX provides support for LinkedIn deep linking actions.

## Available Actions

### Launch LinkedIn App
```dart
final deeplinkX = DeeplinkX();

// Simple launch
await deeplinkX.launchApp(LinkedIn.open());

// Launch with store fallback if not installed
await deeplinkX.launchApp(LinkedIn.open(), fallback: DeeplinkFallback.storeThenWeb);

// Launch with fallback disabled
await deeplinkX.launchApp(LinkedIn.open(), fallback: DeeplinkFallback.none);
```

### Launch Profile Action
```dart
final deeplinkX = DeeplinkX();

// Simple action
await deeplinkX.launchAction(LinkedIn.openProfile(
  profileId: 'johndoe',
));

// Action with store fallback if not installed
await deeplinkX.launchAction(
  LinkedIn.openProfile(
    profileId: 'johndoe',
  ), fallback: DeeplinkFallback.storeThenWeb);

// Action with fallback disabled
await deeplinkX.launchAction(
  LinkedIn.openProfile(
    profileId: 'johndoe',
  ),
  fallback: DeeplinkFallback.none,
);
```

### Launch Company Page Action
```dart
final deeplinkX = DeeplinkX();

// Simple action
await deeplinkX.launchAction(LinkedIn.openCompany(
  companyId: 'company-id',
));

// Action with store fallback if not installed
await deeplinkX.launchAction(
  LinkedIn.openCompany(
    companyId: 'company-id',
  ), fallback: DeeplinkFallback.storeThenWeb);

// Action with fallback disabled
await deeplinkX.launchAction(
  LinkedIn.openCompany(
    companyId: 'company-id',
  ),
  fallback: DeeplinkFallback.none,
);
```

## Parameter Validations

### Profile ID and Company ID Validation
LinkedIn profile IDs and company IDs should be valid identifiers as used by LinkedIn.

Example valid profile IDs:
- `johndoe`
- `jane-smith-123456789`

## Platform-Specific Configuration

### iOS
Add the following to your `ios/Runner/Info.plist`:
```xml
<key>LSApplicationQueriesSchemes</key>
<array>
    <string>linkedin</string>
    <string>itms-apps</string>
</array>
```

### Android
Add the following to your `android/app/src/main/AndroidManifest.xml` inside the `<queries>` tag:
```xml
<queries>
    <!-- For LinkedIn app -->
    <package android:name="com.linkedin.android" />
    
    <!-- For Play Store fallback (for store fallback) -->
    <package android:name="com.android.vending" />
    
    <!-- For web fallback (required for universal links) -->
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
    </intent>
</queries>
```

## URL Schemes

DeeplinkX uses the following URL schemes for LinkedIn:

### Native App Deep Links
When LinkedIn is installed, the following scheme is used:
- `linkedin://` - Native LinkedIn URL scheme

### Web Fallback URLs
After a failed native launch, `webOnly` and `storeThenWeb` can use the following links.

- `https://www.linkedin.com` - Official LinkedIn web URL

## Supported Fallback Stores
When the LinkedIn app is not installed, DeeplinkX can redirect users to download LinkedIn from the following app stores:

- iOS App Store
- Google Play Store
- Microsoft Store

To enable fallback to app stores, pass `fallback: DeeplinkFallback.storeThenWeb` to the launcher:

```dart
final deeplinkX = DeeplinkX();
await deeplinkX.launchApp(LinkedIn.open(), fallback: DeeplinkFallback.storeThenWeb);
```

## Fallback Behavior
LinkedIn uses universal links, which work seamlessly across platforms:

1. First, it attempts to open the LinkedIn app if it's installed on the device using universal links.
2. If the LinkedIn app is not installed and the launch policy includes stores, it will redirect to the appropriate app store based on the user's platform (iOS App Store, Google Play Store, or Microsoft Store).
3. Only `webOnly` and `storeThenWeb` permit an automatic HTTPS fallback. The action must provide a fallback link.
4. You can disable all fallbacks by setting `fallback: DeeplinkFallback.none` in the launch methods.

## Fallback Support for Actions

| Action      | Store Fallback | Web Fallback |
| ----------- | -------------- | ------------ |
| open        | ✅              | ✅            |
| openProfile | ✅              | ✅            |
| openCompany | ✅              | ✅            |

## Check If LinkedIn Is Installed

```dart
final deeplinkX = DeeplinkX();
final isInstalled = await deeplinkX.isAppInstalled(LinkedIn());
```

## Share URL

Use `LinkedIn.shareUrl(url: Uri.https('example.org'))` to prepare a link. The user decides whether to post. Pass `DeeplinkFallback.none` to limit the request to native handlers.
