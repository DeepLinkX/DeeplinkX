import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockLauncherUtil extends Mock implements LauncherUtil {}

class MockApp extends Mock implements App {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockDownloadableApp extends Mock implements DownloadableApp {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockIntentAction extends Mock implements IntentAppLinkAction {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockFallbackableIntentAction extends Mock implements IntentAppLinkAction, Fallbackable {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockUniversalLinkAction extends Mock implements UniversalLinkAppAction {
  @override
  String get androidPackageName => 'test.package';

  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockAppLinkAction extends Mock implements AppLinkAppAction {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockIntentAppLinkFallbackAction extends Mock implements IntentAppLinkAction, AppLinkAppAction, Fallbackable {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockIntentAppUniversalAction extends Mock
    implements IntentAppLinkAction, AppLinkAppAction, UniversalLinkAppAction, Fallbackable {
  @override
  String get androidPackageName => 'test.package';

  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockFallbackAction extends Mock implements AppAction, Fallbackable {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockDownloadableAction extends Mock implements AppAction, DownloadableApp {
  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

class MockStoreAction extends Mock implements StoreOpenAppPageAction, UniversalLinkAppAction {
  @override
  String get androidPackageName => 'test.package';

  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
}

void main() {
  late DeeplinkX deeplinkX;
  late MockLauncherUtil mockLauncherUtil;

  setUp(() {
    mockLauncherUtil = MockLauncherUtil();
    deeplinkX = DeeplinkX(
      launcherUtil: mockLauncherUtil,
      platformType: PlatformType.android,
    );

    when(() => mockLauncherUtil.isAppInstalled(any())).thenAnswer((_) async => true);
    when(() => mockLauncherUtil.launchApp(any())).thenAnswer((_) async => true);
    when(() => mockLauncherUtil.launchUrl(any())).thenAnswer((_) async => true);
    when(() => mockLauncherUtil.launchIntent(any())).thenAnswer((_) async => true);
    when(() => mockLauncherUtil.launchNativeUrl(any(), packageName: any(named: 'packageName')))
        .thenAnswer((_) async => true);
  });

  setUpAll(() {
    registerFallbackValue(Uri.parse('fallback://'));
    registerFallbackValue(const AndroidIntentOption(action: 'test'));
    registerFallbackValue(MockApp());
    registerFallbackValue(MockStoreAction());
    registerFallbackValue(PlatformType.android);
  });

  test('default launcher uses the Flutter target platform', () {
    final expected = kIsWeb
        ? PlatformType.web
        : PlatformType.fromOperatingSystem(defaultTargetPlatform.name.toLowerCase());
    expect(DeeplinkX().currentPlatform, expected);
  });

  group('isAppInstalled', () {
    test('delegates to launcher util', () async {
      final app = MockApp();

      final result = await deeplinkX.isAppInstalled(app);

      expect(result, isTrue);
      verify(() => mockLauncherUtil.isAppInstalled(app)).called(1);
    });

    test('reports unavailable when the platform probe throws', () async {
      final app = MockApp();
      when(() => mockLauncherUtil.isAppInstalled(app)).thenThrow(PlatformException(code: 'unavailable'));

      expect(await deeplinkX.isAppInstalled(app), isFalse);
      verify(() => mockLauncherUtil.isAppInstalled(app)).called(1);
    });
  });

  group('launchApp', () {
    test('calls launcher when installed', () async {
      final app = MockApp();

      final result = await deeplinkX.launchApp(app);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.isAppInstalled(app)).called(1);
      verify(() => mockLauncherUtil.launchApp(app)).called(1);
    });

    test('redirects to store when not installed when app is downloadable', () async {
      final app = MockDownloadableApp();
      final store = MockStoreAction();
      final storeLink = Uri.parse('https://store');

      when(() => mockLauncherUtil.isAppInstalled(app)).thenAnswer((_) async => false);

      when(() => app.storeActions).thenReturn([store]);
      when(() => store.platform).thenReturn(PlatformType.android);
      when(() => store.universalLink).thenReturn(storeLink);
      when(() => mockLauncherUtil.launchNativeUrl(storeLink, packageName: 'test.package'))
          .thenAnswer((_) async => true);

      final result = await deeplinkX.launchApp(app, fallback: DeeplinkFallback.storeThenWeb);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.isAppInstalled(app)).called(1);
      verify(() => mockLauncherUtil.isAppInstalled(store)).called(1);
      verify(() => mockLauncherUtil.launchNativeUrl(storeLink, packageName: 'test.package')).called(1);
      verifyNever(() => mockLauncherUtil.launchApp(app));
      verifyNever(() => mockLauncherUtil.launchUrl(app.website));
    });

    test('opens website when not installed when app is not downloadable', () async {
      final app = MockApp();
      final website = Uri.parse('https://website');

      when(() => mockLauncherUtil.isAppInstalled(app)).thenAnswer((_) async => false);
      when(() => app.website).thenReturn(website);

      final result = await deeplinkX.launchApp(app);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.isAppInstalled(app)).called(1);
      verify(() => mockLauncherUtil.launchUrl(app.website)).called(1);
      verifyNever(() => mockLauncherUtil.launchApp(app));
    });

    test('returns false when fallback disabled', () async {
      final launcher = MockLauncherUtil();
      final app = MockApp();
      when(() => launcher.isAppInstalled(app)).thenAnswer((_) async => false);
      final deeplinkX = DeeplinkX(
        launcherUtil: launcher,
        platformType: PlatformType.android,
      );

      final result = await deeplinkX.launchApp(app, fallback: DeeplinkFallback.none);

      expect(result.succeeded, isFalse);
      verifyNever(() => launcher.launchUrl(any()));
    });
  });

  group('launchAction', () {
    group('WhatsApp username chat', () {
      late WhatsAppChatByUsernameAction action;

      setUp(() {
        action = WhatsApp.chatByUsername(username: 'example_user', message: 'Hello World');
      });

      for (final platform in [PlatformType.android, PlatformType.ios, PlatformType.macos, PlatformType.windows]) {
        test('launches the native username URL on $platform', () async {
          deeplinkX = DeeplinkX(launcherUtil: mockLauncherUtil, platformType: platform);

          expect((await deeplinkX.launchAction(action)).succeeded, isTrue);

          verify(() => mockLauncherUtil.launchUrl(action.appLink)).called(1);
          verifyNever(() => mockLauncherUtil.launchUrl(action.fallbackLink));
          verifyNever(() => mockLauncherUtil.launchIntent(any()));
        });
      }

      test('opens the username web link when WhatsApp is not installed', () async {
        when(() => mockLauncherUtil.isAppInstalled(action)).thenAnswer((_) async => false);

        expect((await deeplinkX.launchAction(action)).succeeded, isTrue);

        verify(() => mockLauncherUtil.launchUrl(action.fallbackLink)).called(1);
        verifyNever(() => mockLauncherUtil.launchUrl(action.appLink));
      });

      test('opens the username web link after native launch fails', () async {
        when(() => mockLauncherUtil.launchUrl(action.appLink)).thenAnswer((_) async => false);

        expect((await deeplinkX.launchAction(action)).succeeded, isTrue);

        verifyInOrder([
          () => mockLauncherUtil.launchUrl(action.appLink),
          () => mockLauncherUtil.launchUrl(action.fallbackLink),
        ]);
      });

      test('opens the store before the web link when enabled', () async {
        action = WhatsApp.chatByUsername(username: 'example_user');
        final storeLink = PlayStore.openAppPage(packageName: 'com.whatsapp').universalLink;
        when(() => mockLauncherUtil.isAppInstalled(action)).thenAnswer((_) async => false);

        expect((await deeplinkX.launchAction(action, fallback: DeeplinkFallback.storeThenWeb)).succeeded, isTrue);

        verify(() => mockLauncherUtil.launchNativeUrl(storeLink, packageName: 'com.android.vending')).called(1);
        verifyNever(() => mockLauncherUtil.launchUrl(action.appLink));
        verifyNever(() => mockLauncherUtil.launchUrl(action.fallbackLink));
      });

      test('opens the username web link if store launch fails', () async {
        action = WhatsApp.chatByUsername(username: 'example_user');
        final storeLink = PlayStore.openAppPage(packageName: 'com.whatsapp').universalLink;
        when(() => mockLauncherUtil.isAppInstalled(action)).thenAnswer((_) async => false);
        when(() => mockLauncherUtil.launchNativeUrl(storeLink, packageName: 'com.android.vending'))
            .thenAnswer((_) async => false);

        expect((await deeplinkX.launchAction(action, fallback: DeeplinkFallback.storeThenWeb)).succeeded, isTrue);

        verifyInOrder([
          () => mockLauncherUtil.launchNativeUrl(storeLink, packageName: 'com.android.vending'),
          () => mockLauncherUtil.launchUrl(action.fallbackLink),
        ]);
      });

      test('does not open the store or web when fallback is disabled and WhatsApp is absent', () async {
        action = WhatsApp.chatByUsername(username: 'example_user');
        when(() => mockLauncherUtil.isAppInstalled(action)).thenAnswer((_) async => false);

        expect((await deeplinkX.launchAction(action, fallback: DeeplinkFallback.none)).succeeded, isFalse);

        verifyNever(() => mockLauncherUtil.launchUrl(any()));
      });

      test('does not fall back after a failed native launch when fallback is disabled', () async {
        action = WhatsApp.chatByUsername(username: 'example_user');
        when(() => mockLauncherUtil.launchUrl(action.appLink)).thenAnswer((_) async => false);

        expect((await deeplinkX.launchAction(action, fallback: DeeplinkFallback.none)).succeeded, isFalse);

        verify(() => mockLauncherUtil.launchUrl(action.appLink)).called(1);
        verifyNever(() => mockLauncherUtil.launchUrl(action.fallbackLink));
        verifyNever(
          () => mockLauncherUtil.launchNativeUrl(
            PlayStore.openAppPage(packageName: 'com.whatsapp').universalLink,
            packageName: 'com.android.vending',
          ),
        );
      });
    });

    test('launches intent action', () async {
      final action = MockIntentAction();
      const options = AndroidIntentOption(action: 'action');
      when(() => action.androidIntentOptions).thenReturn(options);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchIntent(options)).called(1);
    });

    test('falls back to app link when intent fails', () async {
      final action = MockIntentAction();
      const options = AndroidIntentOption(action: 'action');
      final appLink = Uri.parse('scheme://path');
      when(() => mockLauncherUtil.launchIntent(options)).thenAnswer((_) async => false);
      when(() => action.androidIntentOptions).thenReturn(options);
      when(() => action.appLink).thenReturn(appLink);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchIntent(options)).called(1);
      verify(() => mockLauncherUtil.launchUrl(appLink)).called(1);
    });

    test('does not retry the same app link for combined intent actions', () async {
      final action = MockIntentAppLinkFallbackAction();
      const options = AndroidIntentOption(action: 'action');
      final appLink = Uri.parse('scheme://path');
      final fallback = Uri.parse('https://fallback');

      when(() => action.androidIntentOptions).thenReturn(options);
      when(() => action.appLink).thenReturn(appLink);
      when(() => action.fallbackLink).thenReturn(fallback);
      when(() => mockLauncherUtil.launchIntent(options)).thenAnswer((_) async => false);
      when(() => mockLauncherUtil.launchUrl(appLink)).thenAnswer((_) async => false);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchUrl(appLink)).called(1);
      verify(() => mockLauncherUtil.launchUrl(fallback)).called(1);
    });

    test('tries a distinct universal link after a combined intent app link', () async {
      final action = MockIntentAppUniversalAction();
      const options = AndroidIntentOption(action: 'action');
      final appLink = Uri.parse('scheme://path');
      final universalLink = Uri.parse('https://universal');

      when(() => action.androidIntentOptions).thenReturn(options);
      when(() => action.appLink).thenReturn(appLink);
      when(() => action.universalLink).thenReturn(universalLink);
      when(() => mockLauncherUtil.launchIntent(options)).thenAnswer((_) async => false);
      when(() => mockLauncherUtil.launchUrl(appLink)).thenAnswer((_) async => false);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verifyInOrder([
        () => mockLauncherUtil.launchIntent(options),
        () => mockLauncherUtil.launchUrl(appLink),
        () => mockLauncherUtil.launchNativeUrl(universalLink, packageName: 'test.package'),
      ]);
    });

    test('launches universal link action', () async {
      final action = MockUniversalLinkAction();
      final link = Uri.parse('https://example.com');

      when(() => action.universalLink).thenReturn(link);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchNativeUrl(link, packageName: 'test.package')).called(1);
    });

    test('launches app link action', () async {
      final action = MockAppLinkAction();
      final link = Uri.parse('scheme://app');

      when(() => action.appLink).thenReturn(link);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchUrl(link)).called(1);
    });

    test('falls back to fallback link', () async {
      final action = MockFallbackAction();
      final fallback = Uri.parse('https://fallback');

      when(() => action.fallbackLink).thenReturn(fallback);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchUrl(fallback)).called(1);
    });

    test('falls back to store when enabled', () async {
      final action = MockDownloadableAction();
      final store = MockStoreAction();
      final storeLink = Uri.parse('https://store');

      when(() => mockLauncherUtil.isAppInstalled(action)).thenAnswer((_) async => false);
      when(() => mockLauncherUtil.isAppInstalled(store)).thenAnswer((_) async => true);

      when(() => action.storeActions).thenReturn([store]);

      when(() => store.platform).thenReturn(PlatformType.android);
      when(() => store.universalLink).thenReturn(storeLink);

      final result = await deeplinkX.launchAction(action, fallback: DeeplinkFallback.storeThenWeb);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchNativeUrl(storeLink, packageName: 'test.package')).called(1);
    });

    test('returns false when fallback disabled and not installed', () async {
      final action = MockAppLinkAction();

      when(() => mockLauncherUtil.isAppInstalled(action)).thenAnswer((_) async => false);
      when(() => action.appLink).thenReturn(Uri.parse('scheme://app'));

      final result = await deeplinkX.launchAction(action, fallback: DeeplinkFallback.none);

      expect(result.succeeded, isFalse);
      verifyNever(() => mockLauncherUtil.launchUrl(any()));
    });

    test('tries the HTTPS fallback after a platform exception', () async {
      final action = MockFallbackableIntentAction();
      const options = AndroidIntentOption(action: 'action');
      final fallbackUri = Uri.https('fallback.example');

      when(() => mockLauncherUtil.launchIntent(options)).thenThrow(PlatformException(code: 'err'));

      when(() => action.androidIntentOptions).thenReturn(options);
      when(() => action.fallbackLink).thenReturn(fallbackUri);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchUrl(fallbackUri)).called(1);
    });

    test('handles Exception and returns false', () async {
      final action = MockIntentAction();
      const options = AndroidIntentOption(action: 'action');

      when(() => mockLauncherUtil.launchIntent(options)).thenThrow(Exception('err'));

      when(() => action.androidIntentOptions).thenReturn(options);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isFalse);
    });

    test('handles some error and returns false', () async {
      final action = MockIntentAction();
      const options = AndroidIntentOption(action: 'action');

      when(() => mockLauncherUtil.launchIntent(options)).thenThrow(UnimplementedError('err'));

      when(() => action.androidIntentOptions).thenReturn(options);

      final result = await deeplinkX.launchAction(action);

      expect(result.succeeded, isFalse);
    });
  });

  test('throwing provider getters leave later candidates and fallback routes available', () async {
    final store = MockStoreAction();
    when(() => store.platform).thenThrow(StateError('platform'));
    final next = PlayStore.openAppPage(packageName: 'example');
    expect(deeplinkX.previewStores([store, next]), [DeeplinkRoute.store]);
    final result = await deeplinkX.redirectToStore(storeActions: [store, next]) as DeeplinkLaunchSucceeded;
    expect(result.selectedCandidate, same(next));

    final app = MockDownloadableApp();
    when(() => app.storeActions).thenThrow(StateError('stores'));
    when(() => app.website).thenReturn(Uri.https('example.org'));
    when(() => mockLauncherUtil.isAppInstalled(app)).thenAnswer((_) async => false);
    final web = await deeplinkX.launchApp(app, fallback: DeeplinkFallback.storeThenWeb) as DeeplinkLaunchSucceeded;
    expect(web.route, DeeplinkRoute.web);

    final action = MockFallbackableIntentAction();
    when(() => action.androidIntentOptions).thenThrow(StateError('intent'));
    when(() => action.fallbackLink).thenThrow(StateError('fallback'));
    when(() => action.appLink).thenReturn(Uri.https('example.org'));
    expect(deeplinkX.webLink(action), Uri.https('example.org'));
    expect(deeplinkX.preview(action), isEmpty);
    final failure = await deeplinkX.launchAction(action) as DeeplinkLaunchFailed;
    expect(failure.reason, DeeplinkFailureReason.platformError);
  });

  group('redirectToStore', () {
    test('stops at first success', () async {
      final first = MockStoreAction();
      final second = MockStoreAction();
      when(() => first.platform).thenReturn(PlatformType.android);
      when(() => second.platform).thenReturn(PlatformType.android);

      final link1 = Uri.parse('https://1');
      final link2 = Uri.parse('https://2');
      when(() => first.universalLink).thenReturn(link1);
      when(() => second.universalLink).thenReturn(link2);

      final result = await deeplinkX.redirectToStore(storeActions: [first, second]);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchNativeUrl(link1, packageName: 'test.package')).called(1);
      verifyNever(() => mockLauncherUtil.launchNativeUrl(link2, packageName: 'test.package'));
    });

    test('tries next store when first fails', () async {
      final first = MockStoreAction();
      final second = MockStoreAction();
      when(() => first.platform).thenReturn(PlatformType.android);
      when(() => second.platform).thenReturn(PlatformType.android);

      final link1 = Uri.parse('https://1');
      final link2 = Uri.parse('https://2');
      when(() => first.universalLink).thenReturn(link1);
      when(() => second.universalLink).thenReturn(link2);

      when(() => mockLauncherUtil.launchNativeUrl(link1, packageName: 'test.package')).thenAnswer((_) async => false);

      final result = await deeplinkX.redirectToStore(storeActions: [first, second]);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchNativeUrl(link1, packageName: 'test.package')).called(1);
      verify(() => mockLauncherUtil.launchNativeUrl(link2, packageName: 'test.package')).called(1);
    });

    test('returns false when no matching store', () async {
      final iosStore = MockStoreAction();
      when(() => iosStore.platform).thenReturn(PlatformType.ios);

      final result = await deeplinkX.redirectToStore(storeActions: [iosStore]);

      expect(result.succeeded, isFalse);
      verifyNever(() => mockLauncherUtil.launchUrl(any()));
    });
  });

  group('map action launchers', () {
    const firstCoordinate = Coordinate(latitude: 1, longitude: 2);
    const secondCoordinate = Coordinate(latitude: 3, longitude: 4);

    test('launchMapViewAction tries later native actions before fallback', () async {
      final first = Waze.view(
        coordinate: firstCoordinate,
      );
      final second = Waze.view(coordinate: secondCoordinate);

      when(() => mockLauncherUtil.launchNativeUrl(first.universalLink, packageName: first.androidPackageName))
          .thenAnswer((_) async => false);
      when(() => mockLauncherUtil.launchNativeUrl(second.universalLink, packageName: second.androidPackageName))
          .thenAnswer((_) async => true);

      final result = await deeplinkX.launchMapViewAction(actions: [first, second]);

      expect(result.succeeded, isTrue);
      verify(() => mockLauncherUtil.launchNativeUrl(first.universalLink, packageName: first.androidPackageName))
          .called(1);
      verify(() => mockLauncherUtil.launchNativeUrl(second.universalLink, packageName: second.androidPackageName))
          .called(1);
    });

    test('launchMapViewAction falls back after all native actions fail', () async {
      final first = Waze.view(coordinate: firstCoordinate);
      final second = Waze.view(coordinate: secondCoordinate);
      when(() => mockLauncherUtil.launchNativeUrl(any(), packageName: any(named: 'packageName')))
          .thenAnswer((_) async => false);

      final result = await deeplinkX.launchMapViewAction(actions: [first, second]) as DeeplinkLaunchSucceeded;

      expect(result.route, DeeplinkRoute.web);
      expect(result.selectedCandidate, same(first));
      verifyInOrder([
        () => mockLauncherUtil.launchNativeUrl(first.universalLink, packageName: first.androidPackageName),
        () => mockLauncherUtil.launchNativeUrl(second.universalLink, packageName: second.androidPackageName),
        () => mockLauncherUtil.launchUrl(first.fallbackLink),
      ]);
    });

    test('launchMapViewAction respects native-only policy', () async {
      final first = Waze.view(coordinate: firstCoordinate);
      final second = Waze.view(coordinate: secondCoordinate);
      when(() => mockLauncherUtil.launchNativeUrl(any(), packageName: any(named: 'packageName')))
          .thenAnswer((_) async => false);
      final result = await deeplinkX.launchMapViewAction(actions: [first, second], fallback: DeeplinkFallback.none);
      expect(result.succeeded, isFalse);
      verify(() => mockLauncherUtil.launchNativeUrl(first.universalLink, packageName: first.androidPackageName))
          .called(1);
      verify(() => mockLauncherUtil.launchNativeUrl(second.universalLink, packageName: second.androidPackageName))
          .called(1);
      verifyNever(() => mockLauncherUtil.launchUrl(any()));
    });

    test('launchMapSearchAction returns false for empty actions', () async {
      final result = await deeplinkX.launchMapSearchAction(actions: []);

      expect(result.succeeded, isFalse);
      verifyNever(() => mockLauncherUtil.isAppInstalled(any()));
      verifyNever(() => mockLauncherUtil.launchUrl(any()));
    });

    test('map action methods accept each supported action type', () async {
      final viewResult = await deeplinkX.launchMapViewAction(
        actions: [Waze.view(coordinate: firstCoordinate)],
      );
      final searchResult = await deeplinkX.launchMapSearchAction(
        actions: [Waze.search(query: 'Central Park')],
      );
      final directionsResult = await deeplinkX.launchMapDirectionsAction(
        actions: [Waze.directions(destination: 'Central Park')],
      );
      final coordsResult = await deeplinkX.launchMapDirectionsWithCoordsAction(
        actions: [Waze.directionsWithCoords(destination: firstCoordinate)],
      );

      expect(viewResult.succeeded, isTrue);
      expect(searchResult.succeeded, isTrue);
      expect(directionsResult.succeeded, isTrue);
      expect(coordsResult.succeeded, isTrue);
    });
  });
}
