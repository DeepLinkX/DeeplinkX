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
    expect(stored.route, DeeplinkRoute.store);
    expect(launcher.previewStores([store]), [DeeplinkRoute.store]);
    final explicit = await launcher.redirectToStore(storeActions: [store]) as DeeplinkLaunchSucceeded;
    expect(explicit.selectedCandidate, same(store));
    expect(explicit.usedFallback, isFalse);
    expect(explicit.route, DeeplinkRoute.store);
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

  test('fake direct intents stay isolated from registered platform services', () async {
    const options = AndroidIntentOption(action: 'view');
    final launcher = DeeplinkX(launcherUtil: FakeLauncher(PlatformType.android));
    expect(launcher.currentPlatform, PlatformType.android);
    expect(await launcher.androidIntents.launch(options), isA<AndroidIntentSucceeded<void>>());
    expect(
      (await launcher.androidIntents.sendService(options) as AndroidIntentFailed<void>).reason,
      AndroidIntentFailure.invalidInput,
    );
    final rejected = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(PlatformType.android, openIntent: (_) => false),
    );
    expect(
      (await rejected.androidIntents.launch(options) as AndroidIntentFailed<void>).reason,
      AndroidIntentFailure.noHandler,
    );
    final recorder = _IntentRecorder();
    final injected = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(PlatformType.android, androidPlatform: recorder),
    );
    await injected.androidIntents.sendBroadcast(options);
    expect(recorder.calls, ['broadcast']);
  });

  test('strict HTTP routes and async observers never cause browser retries', () async {
    final urls = <Uri>[];
    final packages = <String?>[];
    final launcher = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openNativeUrl: (uri, package) {
          packages.add(package);
          return false;
        },
        openUrl: (uri) {
          urls.add(uri);
          return true;
        },
      ),
      onAttempt: (event) async => throw StateError('observer'),
    );
    final app = CustomApp(
      website: Uri.https('example.org'),
      androidPackageName: 'app',
      supportedPlatforms: [PlatformType.android, PlatformType.macos],
    );
    final uri = Uri.http('example.org', '/launch');
    final action = app.action(uri, web: uri);
    expect(launcher.preview(action), [DeeplinkRoute.appLink]);
    expect((await launcher.launchAction(action)).succeeded, isFalse);
    expect(packages, ['app']);
    final store = PlayStore.openAppPage(packageName: 'app');
    expect((await launcher.redirectToStore(storeActions: [store])).succeeded, isFalse);
    expect(packages.last, 'com.android.vending');
    expect((await launcher.launchAction(Waze.search(query: 'query'))).succeeded, isFalse);
    expect(urls, isEmpty);
    final linked = app.action(uri, web: app.website);
    final web = await launcher.launchAction(linked) as DeeplinkLaunchSucceeded;
    expect(web.route, DeeplinkRoute.web);
    expect(urls, [app.website]);
    final desktop = DeeplinkX(platformType: PlatformType.macos);
    expect(desktop.preview(linked), [DeeplinkRoute.web]);
    expect(desktop.preview(app.action(Uri.parse('sample://map'))), [DeeplinkRoute.appLink]);
    final untargeted = CustomApp(website: uri, supportedPlatforms: [PlatformType.android]);
    expect(launcher.preview(untargeted.action(uri)), isEmpty);
    for (final invalid in [Uri.parse('https:/missing'), Uri.parse('private://example'), Uri.parse('relative')]) {
      expect(launcher.preview(Temu.openLink(link: invalid)), isEmpty);
      expect(launcher.preview(CapCut.openTemplate(templateLink: invalid)), isEmpty);
    }
    await Future<void>.delayed(Duration.zero);
  });

  test('intent flags and extras use the same contract for direct and custom launches', () async {
    final sent = <AndroidIntentOption>[];
    final launcher = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(
        PlatformType.android,
        openIntent: (options) {
          sent.add(options);
          return true;
        },
      ),
    );
    final app = CustomApp(website: Uri.https('example.org'), supportedPlatforms: [PlatformType.android]);
    final cycle = <String, dynamic>{};
    cycle['self'] = cycle;
    final valid = AndroidIntentOption(
      action: 'view',
      flags: const [1, 0x10000000],
      arguments: {
        'bytes': Uint8List(2),
        'nested': const {
          'count': 7,
          'tags': ['one', 'two'],
        },
        'numbers': const [1, 2],
        'text': 'ok',
        'enabled': true,
        'factor': 1.5,
      },
      arrayArguments: const {
        'flags': [true, false],
        'doubles': [1.2, 3.4],
        'numbers2': [1, 2],
        'longs': [0x100000000, 0x100000001],
      },
    );
    expect(await launcher.androidIntents.launch(valid), isA<AndroidIntentSucceeded<void>>());
    for (final invalid in [
      const AndroidIntentOption(action: 'view', flags: [0]),
      const AndroidIntentOption(action: 'view', flags: [3]),
      const AndroidIntentOption(action: 'view', flags: [-1]),
      const AndroidIntentOption(action: 'view', flags: [0x100000000]),
      AndroidIntentOption(action: 'view', arguments: cycle),
      const AndroidIntentOption(
        action: 'view',
        arguments: {
          'nested': {1: true},
        },
      ),
      const AndroidIntentOption(action: 'view', arguments: {'foo': null}),
      const AndroidIntentOption(
        action: 'view',
        arguments: {
          'mixed': ['key', 2],
        },
      ),
      const AndroidIntentOption(
        action: 'view',
        arguments: {'foo': true},
        arrayArguments: {
          'foo': [1],
        },
      ),
      const AndroidIntentOption(action: 'view', arrayArguments: {'empty': []}),
      const AndroidIntentOption(
        action: 'view',
        arrayArguments: {
          'mixed': [1, 0x100000000],
        },
      ),
      const AndroidIntentOption(
        action: 'view',
        arrayArguments: {
          'invalid': [null],
        },
      ),
    ]) {
      final result = await launcher.androidIntents.launch(invalid) as AndroidIntentFailed<void>;
      expect(result.reason, AndroidIntentFailure.invalidInput);
      expect(launcher.preview(app.intentAction(invalid)), isEmpty);
    }
    expect(sent, [valid]);
  });

  test('map fallbacks finish one candidate before the next store', () async {
    final events = <DeeplinkObservation>[];
    final launcher = DeeplinkX(
      platformType: PlatformType.android,
      launcherUtil: FakeLauncher(PlatformType.android, openNativeUrl: (_, _) => false, openUrl: (_) => false),
      onAttempt: events.add,
    );
    final first = Waze.view(coordinate: const Coordinate(latitude: 1, longitude: 2));
    final second = Waze.view(coordinate: const Coordinate(latitude: 3, longitude: 4));
    final result = await launcher.launchMapViewAction(
      actions: [first, second],
      fallback: DeeplinkFallback.storeThenWeb,
    );
    expect((result as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.launchRejected);
    expect(events.map((e) => e.route), [
      DeeplinkRoute.universalLink,
      DeeplinkRoute.universalLink,
      DeeplinkRoute.store,
      DeeplinkRoute.web,
      DeeplinkRoute.store,
      DeeplinkRoute.web,
    ]);
    expect(
      launcher.previewActions([first, second], fallback: DeeplinkFallback.storeThenWeb),
      events.map((e) => e.route),
    );
  });

  test('installation failures are distinct from an absent target', () async {
    final launcher = DeeplinkX(
      platformType: PlatformType.ios,
      launcherUtil: FakeLauncher(PlatformType.ios, installed: (_) => throw MissingPluginException()),
    );
    final app = WhatsApp();
    expect(await launcher.isAppInstalled(app), isFalse);
    final failed = await launcher.launchApp(app, fallback: DeeplinkFallback.none);
    expect((failed as DeeplinkLaunchFailed).reason, DeeplinkFailureReason.platformError);
    final recovered = await launcher.launchApp(app);
    expect((recovered as DeeplinkLaunchSucceeded).route, DeeplinkRoute.web);
  });

  test('Android adapter errors retain their public failure categories', () async {
    final original = LauncherUtilPlatform.instance;
    addTearDown(() => LauncherUtilPlatform.instance = original);
    final platform = _IntentRecorder();
    LauncherUtilPlatform.instance = platform;
    final intents = DeeplinkX(platformType: PlatformType.android).androidIntents;
    const options = AndroidIntentOption(action: 'android.intent.action.VIEW', package: 'example');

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
