# Temu Deeplinks

DeeplinkX supports opening Temu, Temu links, and Temu searches on Android and iOS.

## Available Actions

### Launch Temu

```dart
final deeplinkX = DeeplinkX();

await deeplinkX.launchApp(Temu.open());
await deeplinkX.launchApp(Temu.open(), fallback: DeeplinkFallback.storeThenWeb);
await deeplinkX.launchApp(Temu.open(), fallback: DeeplinkFallback.none);
```

### Open a Temu Link

Pass an absolute HTTPS URL with a host. A relative URI or a custom scheme cannot serve as a universal link or an automatic web fallback. Validate the destination before using a link supplied by another user.

```dart
await deeplinkX.launchAction(
  Temu.openLink(
    link: Uri.parse('https://www.temu.com/search_result.html?search_key=shoes'),
  ), fallback: DeeplinkFallback.storeThenWeb);
```

### Search Temu

```dart
await deeplinkX.launchAction(
  Temu.search(query: 'running shoes'), fallback: DeeplinkFallback.storeThenWeb);
```

## Platform Configuration

### iOS

Add the Temu scheme to `ios/Runner/Info.plist`:

```xml
<key>LSApplicationQueriesSchemes</key>
<array>
    <string>temu</string>
</array>
```

### Android

Add the Temu package to `<queries>` in `android/app/src/main/AndroidManifest.xml`:

```xml
<package android:name="com.einnovation.temu" />
```

## Link Formats

- Open app: `temu://`
- Search: `https://www.temu.com/search_result.html?search_key={query}`
- Product, affiliate, and share links: pass the Temu URL to `Temu.openLink(...)`

## Fallback Behavior

1. DeeplinkX opens Temu when installed.
2. If Temu is not installed and the launch policy includes stores, DeeplinkX redirects to Google Play or the iOS App Store.
3. Only `webOnly` and `storeThenWeb` permit an automatic HTTPS fallback. The action must provide a fallback link.
4. Disable all fallbacks with `fallback: DeeplinkFallback.none`.

## Fallback Support Matrix

| Action       | Store Fallback | Web Fallback |
| ------------ | -------------- | ------------ |
| Open app     | Yes            | Yes          |
| Open link    | Yes            | Yes          |
| Search       | Yes            | Yes          |

## Check If Temu Is Installed

```dart
final deeplinkX = DeeplinkX();
final isInstalled = await deeplinkX.isAppInstalled(Temu());
```
