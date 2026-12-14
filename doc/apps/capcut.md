# CapCut Deeplinks

Open CapCut on Android, iOS and Windows. Native template links require Android or iOS.

## References

- CapCut template jump support: <https://www.capcut.com/help/template-jump-exception>

## Available Actions

### Launch CapCut

```dart
final deeplinkX = DeeplinkX();

await deeplinkX.launchApp(CapCut.open());
await deeplinkX.launchApp(CapCut.open(), fallback: DeeplinkFallback.storeThenWeb);
await deeplinkX.launchApp(CapCut.open(), fallback: DeeplinkFallback.none);
```

### Open a Template Link

Use an absolute HTTPS template URL with a host. A custom `capcut:` URI cannot stand in for that template URL. Windows can use the HTTPS fallback or a matching store when the selected policy permits it.

```dart
await deeplinkX.launchAction(
  CapCut.openTemplate(
    templateLink: Uri.parse('https://www.capcut.com/template-detail/example/1'),
  ), fallback: DeeplinkFallback.storeThenWeb);
```

## Platform Configuration

### iOS

Add the CapCut scheme to `ios/Runner/Info.plist`:

```xml
<key>LSApplicationQueriesSchemes</key>
<array>
    <string>capcut</string>
</array>
```

### Android

Add the CapCut package to `<queries>` in `android/app/src/main/AndroidManifest.xml`:

```xml
<package android:name="com.lemon.lvoverseas" />
```

## Link Formats

- Open app: `capcut://`
- Template links: CapCut share/template URLs such as `https://www.capcut.com/template-detail/...`

## Fallback Behavior

1. DeeplinkX opens CapCut when installed.
2. If CapCut is not installed and the launch policy includes stores, DeeplinkX redirects to Google Play, the iOS App Store, or the Microsoft Store.
3. Only `webOnly` and `storeThenWeb` permit an automatic HTTPS fallback. The action must provide a fallback link.
4. Disable all fallbacks with `fallback: DeeplinkFallback.none`.

## Fallback Support Matrix

| Action             | Store Fallback | Web Fallback |
| ------------------ | -------------- | ------------ |
| Open app           | Yes            | Yes          |
| Open template link | Yes            | Yes          |

## Check If CapCut Is Installed

```dart
final deeplinkX = DeeplinkX();
final isInstalled = await deeplinkX.isAppInstalled(CapCut());
```
