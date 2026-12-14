import 'package:deeplink_x/deeplink_x.dart'; // Make sure to import the deeplink_x package
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mock interfaces
class MockApp extends Mock implements App {}

class MockAppAction extends Mock implements AppAction {}

class MockDownloadableApp extends Mock implements DownloadableApp {}

class MockStoreApp extends Mock implements StoreApp {}

class MockStoreOpenAppPageAction extends Mock implements StoreOpenAppPageAction {}

class MockAppLinkAppAction extends Mock implements AppLinkAppAction {}

class MockFallbackable extends Mock implements Fallbackable {}

class MockUniversalLinkAppAction extends Mock implements UniversalLinkAppAction {}

class MockIntentAppLinkAction extends Mock implements IntentAppLinkAction {}

class MockMapAppAction extends Mock implements MapAppAction {}

class MockMapViewAction extends Mock implements MapViewAction {}

class MockMapSearchAction extends Mock implements MapSearchAction {}

class MockMapDirectionsAction extends Mock implements MapDirectionsAction {}

class MockMapDirectionsWithCoordsAction extends Mock implements MapDirectionsWithCoordsAction {}

class MockDeeplinkX extends Mock implements DeeplinkX {}

void expectVerifiedProvider(CatalogProvider provider, String expectedId) {
  expect(provider.providerId, expectedId);
  expect(providerCatalog[expectedId]?.status, ProviderStatus.verified);
}

// Tests APIs exposed correctly
void main() {
  late MockDeeplinkX deeplinkX;

  setUp(() {
    deeplinkX = MockDeeplinkX();

    when(() => deeplinkX.launchAction(any()))
        .thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));
    when(() => deeplinkX.isAppInstalled(any())).thenAnswer((_) async => true);
    when(() => deeplinkX.launchApp(any()))
        .thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));
  });

  setUpAll(() {
    registerFallbackValue(MockAppAction());
  });

  group('Exposed Api Access Check:', () {
    group('Apps:', () {
      test('Instagram', () {
        final action = Instagram.open();
        expectVerifiedProvider(action, 'instagram');
        expect(action, isA<App>());
      });

      test('Telegram', () {
        final action = Telegram.open();
        expectVerifiedProvider(action, 'telegram');
        expect(action, isA<App>());
      });

      test('WhatsApp', () {
        final action = WhatsApp.open();
        expectVerifiedProvider(action, 'whatsapp');
        final usernameChat = WhatsApp.chatByUsername(username: 'example_user');
        expect(action, isA<App>());
        expect(usernameChat, isA<WhatsAppChatByUsernameAction>());
      });

      test('LinkedIn', () {
        final action = LinkedIn.open();
        expectVerifiedProvider(action, 'linkedin');
        expect(action, isA<App>());
      });

      test('Facebook', () {
        final action = Facebook.open();
        expectVerifiedProvider(action, 'facebook');
        expect(action, isA<App>());
      });

      test('Youtube', () {
        final action = YouTube.open();
        expectVerifiedProvider(action, 'youtube');
        expect(action, isA<App>());
      });

      test('Twitter', () {
        final action = Twitter.open();
        expectVerifiedProvider(action, 'twitter');
        expect(action, isA<App>());
      });

      test('Threads', () {
        final action = Threads.open();
        expectVerifiedProvider(action, 'threads');
        final searchAction = Threads.search(query: 'flutter');
        final tagAction = Threads.openTag(tag: 'flutter');

        expect(action, isA<App>());
        expect(searchAction, isA<ThreadsSearchAction>());
        expect(tagAction, isA<ThreadsOpenTagAction>());
      });

      test('TikTok', () {
        final action = TikTok.open();
        expectVerifiedProvider(action, 'tiktok');
        expect(action, isA<App>());
      });

      test('Zoom', () {
        final action = Zoom.open();
        expectVerifiedProvider(action, 'zoom');
        expect(action, isA<App>());
      });

      test('Slack', () {
        final action = Slack.open();
        expectVerifiedProvider(action, 'slack');
        expect(action, isA<App>());
      });

      test('ChatGPT', () {
        final action = ChatGPT.open();
        expectVerifiedProvider(action, 'chatgpt');
        expect(action, isA<App>());
      });

      test('Netflix', () {
        final action = Netflix.open();
        expectVerifiedProvider(action, 'netflix');
        expect(action, isA<App>());
      });

      test('Temu', () {
        final action = Temu.open();
        expectVerifiedProvider(action, 'temu');
        expect(action, isA<App>());
      });

      test('Snapchat', () {
        final action = Snapchat.open();
        expectVerifiedProvider(action, 'snapchat');
        expect(action, isA<App>());
      });

      test('CapCut', () {
        final action = CapCut.open();
        expectVerifiedProvider(action, 'capcut');
        expect(action, isA<App>());
      });

      test('GoogleMaps', () {
        final action = GoogleMaps.open();
        expectVerifiedProvider(action, 'google_maps');
        expect(action, isA<App>());
      });

      test('Amap', () {
        final action = Amap.open();
        expectVerifiedProvider(action, 'amap');
        expect(action, isA<App>());
      });

      test('Baidu Maps', () {
        final action = BaiduMaps.open();
        expectVerifiedProvider(action, 'baidu_maps');
        expect(action, isA<App>());
      });

      test('NAVER Map', () {
        final openAction = NaverMap.open();
        expectVerifiedProvider(openAction, 'naver_map');
        final searchAction = NaverMap.search(
          query: 'Gangnam Station',
          launchParams: const NaverMapLaunchParams(
            androidAppName: 'com.example.android',
            iosAppName: 'com.example.ios',
          ),
        );

        expect(openAction, isA<App>());
        expect(searchAction, isA<MapSearchAction>());
      });

      test('2GIS', () {
        final openAction = TwoGis.open();
        expectVerifiedProvider(openAction, '2gis');
        final viewAction = TwoGis.view(
          coordinate: const Coordinate(latitude: 55.76009, longitude: 37.648801),
        );
        final routeAction = TwoGis.directionsWithCoords(
          origin: const Coordinate(latitude: 55.751244, longitude: 37.618423),
          destination: const Coordinate(latitude: 55.76009, longitude: 37.648801),
          mode: TwoGisTravelMode.walking,
        );

        expect(openAction, isA<App>());
        expect(viewAction, isA<MapViewAction>());
        expect(routeAction, isA<MapDirectionsWithCoordsAction>());
      });

      test('Waze', () {
        final action = Waze.open();
        expectVerifiedProvider(action, 'waze');
        expect(action, isA<App>());
      });

      test('Apple Maps', () {
        final action = AppleMaps.open();
        expectVerifiedProvider(action, 'apple_maps');
        expect(action, isA<App>());
      });

      test('Sygic', () {
        final action = Sygic.open();
        expectVerifiedProvider(action, 'sygic');
        expect(action, isA<App>());
      });

      test('Sygic Truck', () {
        final action = SygicTruck.open();
        expectVerifiedProvider(action, 'sygic_truck');
        expect(action, isA<App>());
      });

      test('Moovit', () {
        final action = Moovit.open();
        expectVerifiedProvider(action, 'moovit');
        expect(action, isA<App>());
      });

      test('Air Navigation Pro', () {
        final action = AirNavigationPro.open();
        expectVerifiedProvider(action, 'air_navigation_pro');
        expect(action, isA<App>());
      });

      test('Mappls', () {
        final action = Mappls.open();
        expectVerifiedProvider(action, 'mappls');
        expect(action, isA<App>());
      });

      test('Mapy.com', () {
        final action = MapyCz.open();
        expectVerifiedProvider(action, 'mapy_cz');
        expect(action, isA<App>());
      });

      test('TMAP', () {
        final action = TMap.open();
        expectVerifiedProvider(action, 'tmap');
        expect(action, isA<App>());
      });

      test('KakaoMap', () {
        final action = KakaoMap.open();
        expectVerifiedProvider(action, 'kakao_map');
        expect(action, isA<App>());
      });

      test('CoPilot', () {
        final action = Copilot.open();
        expectVerifiedProvider(action, 'copilot');
        expect(action, isA<App>());
      });

      test('TomTom GO Fleet', () {
        final action = TomTomGoFleet.open();
        expectVerifiedProvider(action, 'tomtom_go_fleet');
        expect(action, isA<App>());
      });

      test('TomTom GO Expert', () {
        final app = TomTomGoExpert.open();
        expectVerifiedProvider(app, 'tomtom_go_expert');
        expect(app, isA<App>());
      });

      test('HERE WeGo', () {
        final action = HereWeGo.open();
        expectVerifiedProvider(action, 'here_wego');
        expect(action, isA<App>());
      });

      test('Citymapper', () {
        final openAction = Citymapper.open();
        expectVerifiedProvider(openAction, 'citymapper');
        final viewAction = Citymapper.view(
          coordinate: const Coordinate(latitude: 51.503399, longitude: -0.119519),
        );
        final routeAction = Citymapper.directionsWithCoords(
          origin: const Coordinate(latitude: 51.500729, longitude: -0.124625),
          destination: const Coordinate(latitude: 51.503399, longitude: -0.119519),
          arriveBy: DateTime.utc(2026, 1, 2, 3, 4, 5),
        );

        expect(openAction, isA<App>());
        expect(viewAction, isA<MapViewAction>());
        expect(routeAction, isA<MapDirectionsWithCoordsAction>());
      });

      test('OsmAnd', () {
        final openAction = OsmAnd.open();
        expectVerifiedProvider(openAction, 'osmand');
        final viewAction = OsmAnd.view(
          coordinate: const Coordinate(latitude: 52.516275, longitude: 13.377704),
        );
        final routeAction = OsmAnd.directionsWithCoords(
          destination: const Coordinate(latitude: 52.516275, longitude: 13.377704),
        );

        expect(openAction, isA<App>());
        expect(viewAction, isA<MapViewAction>());
        expect(routeAction, isA<MapDirectionsWithCoordsAction>());
      });

      test('Neshan', () {
        final action = Neshan.open();
        expectVerifiedProvider(action, 'neshan');
        expect(action, isA<App>());
      });

      test('Yandex Maps', () {
        final action = YandexMaps.open();
        expectVerifiedProvider(action, 'yandex_maps');
        final searchAction = YandexMaps.search(query: 'Central Park');
        final routeAction = YandexMaps.directionsWithCoords(
          destination: const Coordinate(latitude: 1, longitude: 2),
          waypoints: const [
            YandexMapsWaypoint(coordinate: Coordinate(latitude: 3, longitude: 4)),
          ],
          mode: YandexMapsTravelMode.walking,
        );
        final openMapAction = YandexMaps.openMap(
          viewport: const YandexMapsViewport(longitudeDelta: 1, latitudeDelta: 2),
        );
        final panoramaAction = YandexMaps.panorama(
          coordinate: const Coordinate(latitude: 1, longitude: 2),
          direction: const YandexMapsPanoramaDirection(azimuth: 1, elevation: 2),
          span: const YandexMapsPanoramaSpan(horizontal: 3, vertical: 4),
        );

        expect(action, isA<App>());
        expect(searchAction, isA<MapSearchAction>());
        expect(routeAction, isA<MapDirectionsWithCoordsAction>());
        expect(openMapAction, isA<AppAction>());
        expect(panoramaAction, isA<AppAction>());
      });

      test('Yandex Navigator', () {
        final openAction = YandexNavigator.open();
        expectVerifiedProvider(openAction, 'yandex_navigator');
        final viewAction = YandexNavigator.view(
          coordinate: const Coordinate(latitude: 55.753716, longitude: 37.619902),
          launchParams: const YandexNavigatorLaunchParams(client: 'client-id'),
        );
        final searchAction = YandexNavigator.search(query: 'gas station');
        final routeAction = YandexNavigator.directionsWithCoords(
          destination: const Coordinate(latitude: 55.76009, longitude: 37.648801),
          waypoints: const [
            YandexNavigatorWaypoint(coordinate: Coordinate(latitude: 55.745719, longitude: 37.604337)),
          ],
        );

        expect(openAction, isA<App>());
        expect(viewAction, isA<MapViewAction>());
        expect(searchAction, isA<MapSearchAction>());
        expect(routeAction, isA<MapDirectionsWithCoordsAction>());
      });

      test('Tencent Maps', () {
        final openAction = TencentMaps.open();
        expectVerifiedProvider(openAction, 'tencent_maps');
        final viewAction = TencentMaps.view(
          coordinate: const Coordinate(latitude: 39.867192, longitude: 116.493187),
          referer: 'developer-key',
        );
        final searchAction = TencentMaps.search(
          query: 'coffee',
          referer: 'developer-key',
        );
        final nearbySearchAction = TencentMaps.nearbySearch(
          query: 'restaurant',
          referer: 'developer-key',
        );
        final routeAction = TencentMaps.directionsWithCoords(
          destination: const Coordinate(latitude: 39.867192, longitude: 116.493187),
          waypoints: const [
            TencentMapsWaypoint(
              title: 'Metro Station',
              coordinate: Coordinate(latitude: 30.248015, longitude: 120.207788),
            ),
          ],
          mode: TencentMapsTravelMode.walking,
          coordType: TencentMapsCoordType.gps,
          referer: 'developer-key',
        );

        expect(openAction, isA<App>());
        expect(viewAction, isA<MapViewAction>());
        expect(searchAction, isA<MapSearchAction>());
        expect(nearbySearchAction, isA<MapSearchAction>());
        expect(routeAction, isA<MapDirectionsWithCoordsAction>());
      });

      test('Pinterest', () {
        final action = Pinterest.open();
        expectVerifiedProvider(action, 'pinterest');
        expect(action, isA<App>());
      });

      test('IOSAppStore', () {
        final action = IOSAppStore.open();
        expectVerifiedProvider(action, 'ios_app_store');
        expect(action, isA<App>());
      });

      test('PlayStore', () {
        final action = PlayStore.open();
        expectVerifiedProvider(action, 'play_store');
        expect(action, isA<App>());
      });

      test('HuaweiAppGalleryStore', () {
        final action = HuaweiAppGalleryStore.openAppPage(
          packageName: 'packageName',
          appId: 'appId',
        );
        expectVerifiedProvider(action, 'huawei_app_gallery');
        expect(action, isA<App>());
      });

      test('CafeBazaarStore', () {
        final action = CafeBazaarStore.open();
        expectVerifiedProvider(action, 'cafe_bazaar');
        expect(action, isA<App>());
      });

      test('MyketStore', () {
        final action = MyketStore.open();
        expectVerifiedProvider(action, 'myket');
        expect(action, isA<App>());
      });

      test('MacAppStore', () {
        final action = MacAppStore.open();
        expectVerifiedProvider(action, 'mac_app_store');
        expect(action, isA<App>());
      });

      test('MicrosoftStore', () {
        final action = MicrosoftStore.open();
        expectVerifiedProvider(action, 'microsoft_store');
        expect(action, isA<App>());
      });
    });

    group('Enums:', () {
      test('PlatformType', () {
        const platform = PlatformType.android;
        expect(platform, isA<PlatformType>());
      });
    });

    group('Models:', () {
      test('Coordinate', () {
        const coordinate = Coordinate(latitude: 1, longitude: 2);
        expect(coordinate, isA<Coordinate>());
      });

      test('AndroidIntentOption', () {
        const androidIntentOption = AndroidIntentOption(
          action: 'android.intent.action.VIEW',
          package: 'com.test.app',
          data: '',
        );
        expect(androidIntentOption, isA<AndroidIntentOption>());
      });
    });

    group('Public methods:', () {
      test('launchAction', () async {
        final result = await deeplinkX.launchAction(MockAppAction());
        expect(result.succeeded, true);
      });

      test('isAppInstalled', () async {
        final result = await deeplinkX.isAppInstalled(MockAppAction());
        expect(result, true);
      });

      test('launchApp', () async {
        when(() => deeplinkX.launchApp(any()))
            .thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));
        final result = await deeplinkX.launchApp(MockAppAction());
        expect(result.succeeded, true);
      });

      test('redirectToStore', () async {
        when(
          () => deeplinkX.redirectToStore(
            storeActions: any(named: 'storeActions'),
          ),
        ).thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));
        final result = await deeplinkX.redirectToStore(storeActions: [MockStoreOpenAppPageAction()]);
        expect(result.succeeded, true);
      });

      test('launchMapViewAction', () async {
        final actions = <MapViewAction>[];
        when(() => deeplinkX.launchMapViewAction(actions: actions))
            .thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));

        final result = await deeplinkX.launchMapViewAction(actions: actions);

        expect(result.succeeded, true);
      });

      test('launchMapSearchAction', () async {
        final actions = <MapSearchAction>[];
        when(() => deeplinkX.launchMapSearchAction(actions: actions))
            .thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));

        final result = await deeplinkX.launchMapSearchAction(actions: actions);

        expect(result.succeeded, true);
      });

      test('launchMapDirectionsAction', () async {
        final actions = <MapDirectionsAction>[];
        when(() => deeplinkX.launchMapDirectionsAction(actions: actions))
            .thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));

        final result = await deeplinkX.launchMapDirectionsAction(actions: actions);

        expect(result.succeeded, true);
      });

      test('launchMapDirectionsWithCoordsAction', () async {
        final actions = <MapDirectionsWithCoordsAction>[];
        when(() => deeplinkX.launchMapDirectionsWithCoordsAction(actions: actions))
            .thenAnswer((_) async => DeeplinkLaunchSucceeded(MockAppAction(), route: DeeplinkRoute.appLink));

        final result = await deeplinkX.launchMapDirectionsWithCoordsAction(actions: actions);

        expect(result.succeeded, true);
      });
    });

    group('Interfaces:', () {
      test('App', () {
        final mock = MockApp();
        when(() => mock.customScheme).thenReturn('test');
        when(() => mock.androidPackageName).thenReturn('com.test.app');
        when(() => mock.website).thenReturn(Uri.parse('https://test.com'));
        when(() => mock.macosBundleIdentifier).thenReturn('com.test.app');

        when(() => mock.supportedPlatforms).thenReturn([
          PlatformType.android,
          PlatformType.ios,
          PlatformType.web,
        ]);

        expect(mock.customScheme, 'test');
        expect(mock.androidPackageName, 'com.test.app');
        expect(mock.website.toString(), 'https://test.com');
        expect(mock.macosBundleIdentifier, 'com.test.app');
        expect(mock.supportedPlatforms, contains(PlatformType.android));
        expect(mock.supportedPlatforms, contains(PlatformType.ios));
        expect(mock.supportedPlatforms, contains(PlatformType.web));
        expect(mock.supportedPlatforms.length, 3);
      });

      test('AppAction', () {
        final mock = MockAppAction();
        expect(mock, isA<AppAction>());
      });

      test('DownloadableApp', () {
        final mock = MockDownloadableApp();
        when(() => mock.storeActions).thenReturn([]);

        expect(mock.storeActions, isEmpty);
      });

      test('StoreApp', () {
        final mock = MockStoreApp();
        when(() => mock.platform).thenReturn(PlatformType.android);

        expect(mock.platform, PlatformType.android);
      });

      test('AppLinkAppAction', () {
        final mock = MockAppLinkAppAction();
        when(() => mock.appLink).thenReturn(Uri.parse('test://test'));

        expect(mock.appLink.toString(), 'test://test');
      });

      test('MapAppAction', () {
        final mock = MockMapAppAction();
        expect(mock, isA<MapAppAction>());
      });

      test('MapViewAction', () {
        final mock = MockMapViewAction();
        const coordinate = Coordinate(latitude: 1, longitude: 2);
        when(() => mock.coordinate).thenReturn(coordinate);

        expect(mock, isA<MapViewAction>());
        expect(mock.coordinate, coordinate);
      });

      test('MapSearchAction', () {
        final mock = MockMapSearchAction();
        when(() => mock.query).thenReturn('Central Park');

        expect(mock, isA<MapSearchAction>());
        expect(mock.query, 'Central Park');
      });

      test('MapDirectionsAction', () {
        final mock = MockMapDirectionsAction();
        when(() => mock.destination).thenReturn('Central Park');

        expect(mock, isA<MapDirectionsAction>());
        expect(mock.destination, 'Central Park');
      });

      test('MapDirectionsWithCoordsAction', () {
        final mock = MockMapDirectionsWithCoordsAction();
        const destination = Coordinate(latitude: 1, longitude: 2);
        when(() => mock.destination).thenReturn(destination);

        expect(mock, isA<MapDirectionsWithCoordsAction>());
        expect(mock.destination, destination);
      });

      test('Fallbackable', () {
        final mock = MockFallbackable();
        when(() => mock.fallbackLink).thenReturn(Uri.parse('https://test.com'));

        expect(mock.fallbackLink.toString(), 'https://test.com');
      });

      test('UniversalLinkAppAction', () {
        final mock = MockUniversalLinkAppAction();
        when(() => mock.universalLink).thenReturn(Uri.parse('https://test.com/universal'));

        expect(mock.universalLink.toString(), 'https://test.com/universal');
      });

      test('IntentAppLinkAction', () {
        final mock = MockIntentAppLinkAction();
        final androidIntentOptions = AndroidIntentOption(
          action: 'android.intent.action.VIEW',
          package: 'com.test.app',
          data: Uri.parse('test://test').toString(),
        );
        when(() => mock.androidIntentOptions).thenReturn(androidIntentOptions);
        when(() => mock.appLink).thenReturn(Uri.parse('test://test'));

        expect(mock.androidIntentOptions.action, 'android.intent.action.VIEW');
        expect(mock.androidIntentOptions.package, 'com.test.app');
        expect(mock.androidIntentOptions.data.toString(), 'test://test');
        expect(mock.appLink.toString(), 'test://test');
      });
    });
  });
}
