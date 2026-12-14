# Snapchat Deeplinks

DeeplinkX supports opening Snapchat and Snapchat profile links on Android, iOS, and Windows.

## References

- Snapchat public profile links: <https://help.snapchat.com/hc/en-us/articles/7012277563540-How-do-I-make-a-Snapcode-to-share-my-Public-Profile-on-Snapchat>

## Available Actions

### Launch Snapchat

```dart
final deeplinkX = DeeplinkX();

await deeplinkX.launchApp(Snapchat.open());
await deeplinkX.launchApp(Snapchat.open(), fallback: DeeplinkFallback.storeThenWeb);
await deeplinkX.launchApp(Snapchat.open(), fallback: DeeplinkFallback.none);
```

### Open a Profile

```dart
await deeplinkX.launchAction(
  Snapchat.openProfile(username: 'snapchat'), fallback: DeeplinkFallback.storeThenWeb);
```

## Platform Configuration

### iOS

Add the Snapchat scheme to `ios/Runner/Info.plist`:

```xml
<key>LSApplicationQueriesSchemes</key>
<array>
    <string>snapchat</string>
</array>
```

### Android

Add the Snapchat package to `<queries>` in `android/app/src/main/AndroidManifest.xml`:

```xml
<package android:name="com.snapchat.android" />
```

## Link Formats

- Open app: `snapchat://`
- Profile: `https://www.snapchat.com/add/{username}`

## Fallback Behavior

1. DeeplinkX opens Snapchat when installed.
2. If Snapchat is not installed and the launch policy includes stores, DeeplinkX redirects to Google Play, the iOS App Store, or the Microsoft Store.
3. Only `webOnly` and `storeThenWeb` permit an automatic HTTPS fallback. The action must provide a fallback link.
4. Disable all fallbacks with `fallback: DeeplinkFallback.none`.

## Fallback Support Matrix

| Action       | Store Fallback | Web Fallback |
| ------------ | -------------- | ------------ |
| Open app     | Yes            | Yes          |
| Open profile | Yes            | Yes          |

## Check If Snapchat Is Installed

```dart
final deeplinkX = DeeplinkX();
final isInstalled = await deeplinkX.isAppInstalled(Snapchat());
```
