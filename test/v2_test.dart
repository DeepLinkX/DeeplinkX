import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('map selection exhausts native candidates once before fallback', () async {
    const coordinate = Coordinate(latitude: 1, longitude: 2);
    final first = GoogleMaps.view(coordinate: coordinate);
    final second = AppleMaps.view(coordinate: coordinate);
    final seen = <App>[];
    final events = <DeeplinkObservation>[];
    final launcher = DeeplinkX(
      platformType: PlatformType.ios,
      launcherUtil: FakeLauncher(
        PlatformType.ios,
        installed: (app) {
          seen.add(app);
          return identical(app, second);
        },
      ),
      onAttempt: events.add,
    );
    expect(launcher.previewActions([first, second]), [
      ...launcher.preview(first, fallback: DeeplinkFallback.none),
      ...launcher.preview(second, fallback: DeeplinkFallback.none),
      DeeplinkRoute.web,
      DeeplinkRoute.web,
    ]);
    expect(seen, isEmpty);
    final result = await launcher.launchMapViewAction(actions: [first, second]);
    expect(seen, [first, second]);
    expect((result as DeeplinkLaunchSucceeded).selectedCandidate, same(second));
    expect(result.usedFallback, isFalse);
    expect(events.single.accepted, isTrue);
  });

  test('preview and web links do not launch or probe, installed order is stable', () async {
    final a = WhatsApp();
    final b = Telegram();
    final action = WhatsApp.shareText(text: 'sensitive');
    var probes = 0;
    final launcher = DeeplinkX(
      platformType: PlatformType.ios,
      launcherUtil: FakeLauncher(
        PlatformType.ios,
        installed: (app) {
          probes++;
          return identical(app, b);
        },
      ),
    );
    expect(launcher.preview(action), [DeeplinkRoute.appLink, DeeplinkRoute.web]);
    expect(launcher.webLink(action), action.fallbackLink);
    expect(probes, 0);
    expect(await launcher.filterInstalledApps([a, b, b]), [b, b]);
    expect(probes, 3);
  });

  test('fallback policy, failure priority and explicit store identity', () async {
    final app = WhatsApp();
    final store = PlayStore.openAppPage(packageName: 'com.whatsapp');
    final launcher = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(PlatformType.android, installed: (target) => !identical(target, app)),
    );
    final failed = await launcher.launchApp(app, fallback: DeeplinkFallback.none);
    expect((failed as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.noEligibleRoute);
    final stored = await launcher.launchApp(app, fallback: DeeplinkFallback.storeOnly) as DeeplinkLaunchSucceeded;
    expect(stored.selectedCandidate, same(app));
    expect(stored.usedFallback, isTrue);
    expect(launcher.previewStores([store]), [DeeplinkRoute.store]);
    final explicit = await launcher.redirectToStore(storeActions: [store]) as DeeplinkLaunchSucceeded;
    expect(explicit.selectedCandidate, same(store));
    expect(explicit.usedFallback, isFalse);
    final errors = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openApp: (_) => throw PlatformException(code: 'host'),
        openUrl: (_) => false,
      ),
    );
    expect((await errors.launchApp(app) as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.platformError);
  });

  test('sharing uses action-specific HTTPS and never a private scheme', () {
    final launcher = DeeplinkX(platformType: PlatformType.ios);
    final action = Waze.search(query: 'garden');
    expect(launcher.webLink(action), action.universalLink);
    final app = CustomApp(website: Uri.parse('private://home'), supportedPlatforms: [PlatformType.ios]);
    expect(launcher.webLink(app), isNull);
    expect(launcher.webLink(app.action(Uri.parse('private://action'))), isNull);
  });

  test('custom URI action retains native identity and opens its own web fallback', () async {
    final store = PlayStore.openAppPage(packageName: 'org.example.delivery');
    final app = CustomApp(
      website: Uri.https('example.org'),
      supportedPlatforms: [PlatformType.android, PlatformType.ios, PlatformType.macos],
      androidPackageName: 'org.example.delivery',
      customScheme: 'delivery',
      macosBundleIdentifier: 'org.example.delivery.mac',
      storeActions: [store],
    );
    final publicLink = Uri.https('example.org', '/orders/42');
    final order = app.action(Uri.parse('delivery://orders/42'), web: publicLink);
    expect(order.website, app.website);
    expect(order.supportedPlatforms, app.supportedPlatforms);
    expect(order.androidPackageName, app.androidPackageName);
    expect(order.customScheme, app.customScheme);
    expect(order.macosBundleIdentifier, app.macosBundleIdentifier);
    expect(order.storeActions, [same(store)]);

    final opened = <Uri>[];
    final launcher = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(
        PlatformType.android,
        installed: (_) => false,
        openUrl: (uri) {
          opened.add(uri);
          return true;
        },
      ),
    );
    final result = await launcher.launchAction(order) as DeeplinkLaunchSucceeded;
    expect(result.selectedCandidate, same(order));
    expect(result.usedFallback, isTrue);
    expect(opened, [publicLink]);
  });

  test('strict targeting and preview stay in sync when a provider also has a universal link', () async {
    final attempts = <DeeplinkObservation>[];
    final launcher = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(PlatformType.android, openIntent: (_) => false, openUrl: (_) => true),
    );
    final action = Threads.openPost(username: 'private-name', postId: 'private-id');
    final planned = launcher.preview(action);
    final result = await launcher.launchAction(action, onAttempt: attempts.add);
    expect(planned, [DeeplinkRoute.intent, DeeplinkRoute.web]);
    expect(attempts.map((a) => a.route), planned);
    expect(attempts.map((a) => a.outcome), [DeeplinkAttemptOutcome.rejected, DeeplinkAttemptOutcome.accepted]);
    expect(attempts.every((a) => a.providerId == 'threads' && a.operation == 'launchAction'), isTrue);
    expect(attempts.toString(), isNot(contains('private-')));
    expect((result as DeeplinkLaunchSucceeded).usedFallback, isTrue);
    expect(await launcher.launchAction(action, fallback: DeeplinkFallback.none), isA<DeeplinkLaunchFailed>());
  });

  test('custom intent preserves options and uses its iOS URI on iOS', () async {
    final app = CustomApp(
      website: Uri.https('example.org'),
      supportedPlatforms: [PlatformType.android, PlatformType.ios],
      androidPackageName: 'example.app',
      customScheme: 'private',
    );
    const options = AndroidIntentOption(
      action: 'android.intent.action.VIEW',
      package: 'example.app',
      componentName: 'example.app.Main',
      category: 'android.intent.category.DEFAULT',
      data: 'private://secret',
      flags: [1],
      arguments: {'key': 7},
      arrayArguments: {
        'list': ['a', 'b'],
      },
      type: 'text/plain',
    );
    final iosUri = Uri.parse('private://secret');
    final action = app.intentAction(options, appLink: iosUri);
    final launcher = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openIntent: (sent) {
          expect(sent, same(options));
          return true;
        },
      ),
    );
    expect(launcher.preview(action), [DeeplinkRoute.intent]);
    final web = Uri.https('example.org', '/public');
    final withFallback = app.intentAction(options, web: web);
    expect(launcher.preview(withFallback), [DeeplinkRoute.intent, DeeplinkRoute.web]);
    expect(launcher.webLink(withFallback), web);
    expect((await launcher.launchAction(action) as DeeplinkLaunchSucceeded).selectedCandidate, same(action));
    final ios = DeeplinkX(
      platformType: PlatformType.ios,
      launcherUtil: FakeLauncher(
        PlatformType.ios,
        openUrl: (uri) {
          expect(uri, iosUri);
          return true;
        },
      ),
    );
    expect((await ios.launchAction(action)).succeeded, isTrue);
  });

  test('Android facade forwards all seven operations and returns typed failures', () async {
    final original = LauncherUtilPlatform.instance;
    addTearDown(() => LauncherUtilPlatform.instance = original);
    final platform = _IntentRecorder();
    LauncherUtilPlatform.instance = platform;
    final intents = DeeplinkX(platformType: PlatformType.android).androidIntents;
    const options = AndroidIntentOption(action: 'action_view', package: 'com.example.map');
    expect(await intents.launch(options), isA<AndroidIntentSucceeded<void>>());
    expect(await intents.launchChooser(options, title: 'Open'), isA<AndroidIntentSucceeded<void>>());
    expect((await intents.canResolveActivity(options) as AndroidIntentSucceeded<bool>).value, isFalse);
    expect(
      (await intents.getResolvedActivity(options) as AndroidIntentFailed<AndroidResolvedActivity>).reason,
      AndroidIntentFailure.noHandler,
    );
    await intents.parseAndLaunch('intent://view');
    await intents.sendBroadcast(options);
    await intents.sendService(options);
    expect(platform.calls, ['launch', 'Open', 'canResolve', 'getResolved', 'intent://view', 'broadcast', 'service']);
    expect((await intents.parseAndLaunch('') as AndroidIntentFailed<void>).reason, AndroidIntentFailure.invalidInput);
    expect(
      (await DeeplinkX(
        platformType: PlatformType.ios,
      ).androidIntents.launch(options) as AndroidIntentFailed<void>).reason,
      AndroidIntentFailure.unsupportedPlatform,
    );
    for (final invalid in [
      const AndroidIntentOption(),
      const AndroidIntentOption(action: 'action_view', componentName: '  '),
      const AndroidIntentOption(componentName: 'example.Main'),
      const AndroidIntentOption(action: 'action_view', package: '  '),
    ]) {
      expect((await intents.launch(invalid) as AndroidIntentFailed<void>).reason, AndroidIntentFailure.invalidInput);
    }
    expect(platform.calls.length, 7);
    platform.onLaunch = () => throw PlatformException(code: 'host_error');
    expect((await intents.launch(options) as AndroidIntentFailed<void>).reason, AndroidIntentFailure.platformError);
  });

  test('Android adapter errors retain their public failure categories', () async {
    final original = LauncherUtilPlatform.instance;
    addTearDown(() => LauncherUtilPlatform.instance = original);
    final platform = _IntentRecorder();
    LauncherUtilPlatform.instance = platform;
    final intents = DeeplinkX(platformType: PlatformType.android).androidIntents;
    const options = AndroidIntentOption(action: 'android.intent.action.VIEW');

    platform.onLaunch = () => throw MissingPluginException();
    expect((await intents.launch(options) as AndroidIntentFailed<void>).reason, AndroidIntentFailure.platformError);
    platform.onLaunch = () => throw ArgumentError('Unsupported extra');
    expect((await intents.launch(options) as AndroidIntentFailed<void>).reason, AndroidIntentFailure.invalidInput);

    platform.canResolve = null;
    expect(
      (await intents.canResolveActivity(options) as AndroidIntentFailed<bool>).reason,
      AndroidIntentFailure.platformError,
    );
    LauncherUtilPlatform.instance = LauncherUtilPlatformFallback();
    expect(
      (await intents.sendService(options) as AndroidIntentFailed<void>).reason,
      AndroidIntentFailure.unsupportedPlatform,
    );
  });
}

class _IntentRecorder extends LauncherUtilPlatformFallback {
  final List<String> calls = [];
  void Function()? onLaunch;
  bool? canResolve = false;
  @override
  Future<void> launchIntent(AndroidIntentOption options) async {
    onLaunch?.call();
    calls.add('launch');
  }

  @override
  Future<void> launchChooser(AndroidIntentOption options, String title) async => calls.add(title);
  @override
  Future<bool?> canResolveActivity(AndroidIntentOption options) async {
    calls.add('canResolve');
    return canResolve;
  }

  @override
  Future<AndroidResolvedActivity?> getResolvedActivity(AndroidIntentOption options) async {
    calls.add('getResolved');
    return null;
  }

  @override
  Future<void> parseAndLaunch(String uri) async => calls.add(uri);
  @override
  Future<void> sendBroadcast(AndroidIntentOption options) async => calls.add('broadcast');
  @override
  Future<void> sendService(AndroidIntentOption options) async => calls.add('service');
}
