import 'dart:async';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:deeplink_x_example/home.dart';
import 'package:deeplink_x_example/use_cases/about_support_page.dart';
import 'package:deeplink_x_example/use_cases/fallback_playground_page.dart';
import 'package:deeplink_x_example/use_cases/installed_apps_page.dart';
import 'package:deeplink_x_example/use_cases/map_selector_page.dart';
import 'package:deeplink_x_example/use_cases/meeting_community_page.dart';
import 'package:deeplink_x_example/use_cases/promoted_app_page.dart';
import 'package:deeplink_x_example/use_cases/rate_review_page.dart';
import 'package:deeplink_x_example/use_cases/share_message_page.dart';
import 'package:deeplink_x_example/use_cases/update_app_page.dart';
import 'package:deeplink_x_example/use_cases/use_case_support.dart';
import 'package:deeplink_x_example/widgets/tiles.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('home use cases', () {
    testWidgets('filter chips reveal every section', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HomePage()));

      expect(find.text('View all 10'), findsOneWidget);
      expect(find.text('View all 42'), findsOneWidget);
      expect(find.text('View all 7'), findsOneWidget);

      const titles = [
        'Update App',
        'About & Support',
        'Map Selector',
        'Rate & Review',
        'Share & Message',
        'Installed Apps',
        'Meeting & Community',
        'Promoted App CTA',
        'Fallback Playground',
        'Android intents',
      ];
      await tester.tap(find.byKey(const ValueKey('filter-use-cases')));
      await tester.pump();
      for (final title in titles) {
        expect(find.text(title), findsOneWidget);
      }

      await tester.tap(find.byKey(const ValueKey('filter-apps')));
      await tester.pump();
      expect(find.byType(AppTile), findsNWidgets(42));

      await tester.tap(find.byKey(const ValueKey('filter-stores')));
      await tester.pump();
      expect(find.byType(AppTile), findsNWidgets(7));

      await tester.tap(find.byKey(const ValueKey('filter-stores')));
      await tester.pump();
      expect(find.text('View all 10'), findsOneWidget);
      expect(find.byType(AppTile), findsNWidgets(12));
    });
  });

  group('selector', () {
    testWidgets('keeps Automatic first and prevents duplicate launches', (tester) async {
      final deeplinkX = _FakeDeeplinkX(installationResolver: (app) => app is PlayStore);
      final completer = Completer<DeeplinkLaunchResult>();
      var automaticCalls = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => FilledButton(
                onPressed: () => showLaunchSelector<PlayStoreOpenAppPageAction>(
                  context: context,
                  title: 'Choose store',
                  automaticSubtitle: 'Automatic store selection.',
                  deeplinkX: deeplinkX,
                  options: [
                    LaunchOption(
                      id: 'play',
                      title: 'Google Play',
                      app: PlayStore.openAppPage(packageName: 'com.example.app'),
                      fallbackLabel: 'Browser listing',
                      assetName: 'assets/google_play.png',
                    ),
                  ],
                  onAutomatic: () {
                    automaticCalls++;
                    return completer.future;
                  },
                  onSelected: (app) async => DeeplinkLaunchSucceeded(app, route: DeeplinkRoute.app),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(
        tester.getTopLeft(find.byKey(const ValueKey('selector-automatic'))).dy,
        lessThan(tester.getTopLeft(find.byKey(const ValueKey('selector-play'))).dy),
      );
      expect(find.text('Installed'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('selector-automatic')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('selector-automatic')), warnIfMissed: false);
      expect(automaticCalls, 1);

      completer.complete(DeeplinkLaunchSucceeded(PlayStore(), route: DeeplinkRoute.store));
      await tester.pumpAndSettle();
      expect(find.text('Launch request succeeded.'), findsOneWidget);
    });

    testWidgets('shows fallback status and launches a manual option', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      PlayStoreOpenAppPageAction? selected;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => FilledButton(
                onPressed: () => showLaunchSelector<PlayStoreOpenAppPageAction>(
                  context: context,
                  title: 'Choose store',
                  automaticSubtitle: 'Automatic store selection.',
                  deeplinkX: deeplinkX,
                  options: [
                    LaunchOption(
                      id: 'play',
                      title: 'Google Play',
                      app: PlayStore.openAppPage(packageName: 'com.example.app'),
                      fallbackLabel: 'Browser listing',
                      assetName: 'assets/google_play.png',
                    ),
                  ],
                  onAutomatic: () async => DeeplinkLaunchSucceeded(PlayStore(), route: DeeplinkRoute.store),
                  onSelected: (app) async {
                    selected = app;
                    return DeeplinkLaunchSucceeded(app, route: DeeplinkRoute.app);
                  },
                ),
                child: const Text('Open manual selector'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open manual selector'));
      await tester.pumpAndSettle();
      expect(find.text('Not installed • Browser listing'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('selector-play')));
      await tester.pumpAndSettle();
      expect(selected, isNotNull);
    });
  });

  group('requested use cases', () {
    testWidgets('update selector redirects with Telegram store metadata', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, UpdateAppPage(deeplinkX: deeplinkX));

      await tester.tap(find.byKey(const ValueKey('open-store-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('selector-automatic')));
      await tester.pumpAndSettle();

      expect(deeplinkX.redirectedStoreActions.single, hasLength(5));
      expect(deeplinkX.redirectedStoreActions.single.first, isA<PlayStoreOpenAppPageAction>());
    });

    testWidgets('update page delegates the Telegram listing to Android', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, UpdateAppPage(deeplinkX: deeplinkX));
      await tester.tap(find.byKey(const ValueKey('open-android-market')));
      await tester.pumpAndSettle();

      final action = deeplinkX.redirectedStoreActions.single.single as AndroidMarket;
      expect(action.packageName, 'org.telegram.messenger');

      await _pumpPage(
        tester,
        UpdateAppPage(
          key: const ValueKey('ios-update'),
          deeplinkX: _FakeDeeplinkX(platformType: PlatformType.ios),
        ),
      );
      expect(find.byKey(const ValueKey('open-android-market')), findsNothing);
      expect(find.text('Android store order'), findsNothing);
    });

    testWidgets('about page launches fixed public profile actions', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, AboutSupportPage(deeplinkX: deeplinkX));

      await tester.tap(find.byKey(const ValueKey('about-telegram')));
      await tester.pumpAndSettle();

      final action = deeplinkX.launchedActions.single as TelegramOpenProfileAction;
      expect(action.username, 'durov');
    });

    testWidgets('map selector rejects non-finite coordinates', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, MapSelectorPage(deeplinkX: deeplinkX));
      await tester.enterText(find.byKey(const ValueKey('map-longitude')), 'NaN');
      await tester.tap(find.byKey(const ValueKey('open-map-selector')));
      await tester.pump();
      expect(find.textContaining('Enter valid latitude'), findsOneWidget);
      expect(find.byKey(const ValueKey('selector-automatic')), findsNothing);
      expect(deeplinkX.mapDirectionsActions, isEmpty);
    });

    testWidgets('map selector validates coordinates and passes all providers in order', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, MapSelectorPage(deeplinkX: deeplinkX));

      await tester.enterText(find.byKey(const ValueKey('map-latitude')), '120');
      await tester.tap(find.byKey(const ValueKey('open-map-selector')));
      await tester.pump();
      expect(find.textContaining('Latitude must be'), findsOneWidget);
      expect(deeplinkX.mapDirectionsActions, isEmpty);

      await tester.enterText(find.byKey(const ValueKey('map-latitude')), '37.5665');
      await tester.enterText(find.byKey(const ValueKey('map-longitude')), '126.9780');
      await tester.tap(find.byKey(const ValueKey('open-map-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('selector-automatic')));
      await tester.pumpAndSettle();

      final actions = deeplinkX.mapDirectionsActions.single;
      expect(actions, hasLength(25));
      expect(actions.first, isA<GoogleMapsDirectionsWithCoordsAction>());
      expect(actions[3], isA<NaverMapDirectionsWithCoordsAction>());
      expect(actions[7], isA<SygicDirectionsWithCoordsAction>());
      expect(actions[8], isA<SygicTruckDirectionsWithCoordsAction>());
      expect(actions[9], isA<CopilotDirectionsWithCoordsAction>());
      expect(actions[10], isA<TomTomGoFleetDirectionsWithCoordsAction>());
      expect(actions[11], isA<TomTomGoExpertDirectionsWithCoordsAction>());
      expect(actions[13], isA<AirNavigationProDirectToAction>());
      expect(actions[14], isA<MapplsDirectionsWithCoordsAction>());
      expect(actions[15], isA<MapyCzDirectionsWithCoordsAction>());
      expect(actions[16], isA<TMapDirectionsWithCoordsAction>());
      expect(actions[17], isA<KakaoMapDirectionsWithCoordsAction>());
      expect(actions[18], isA<HereWeGoDirectionsWithCoordsAction>());
      expect(actions[19], isA<CitymapperDirectionsWithCoordsAction>());
      expect(actions[20], isA<OsmAndDirectionsWithCoordsAction>());
      expect(actions[22], isA<YandexMapsDirectionsWithCoordsAction>());
      expect(actions[23], isA<YandexNavigatorDirectionsWithCoordsAction>());
      expect(actions.last, isA<TencentMapsDirectionsWithCoordsAction>());
    });

    testWidgets('map selector omits NAVER Map outside its documented coordinate range', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, MapSelectorPage(deeplinkX: deeplinkX));

      await tester.enterText(find.byKey(const ValueKey('map-latitude')), '35.6892');
      await tester.enterText(find.byKey(const ValueKey('map-longitude')), '51.3890');
      await tester.tap(find.byKey(const ValueKey('open-map-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('selector-automatic')));
      await tester.pumpAndSettle();

      final actions = deeplinkX.mapDirectionsActions.single;
      expect(actions, hasLength(24));
      expect(actions.whereType<NaverMapDirectionsWithCoordsAction>(), isEmpty);
    });

    testWidgets('rating selector uses Android listing alternatives', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, RateReviewPage(deeplinkX: deeplinkX));

      await tester.tap(find.byKey(const ValueKey('open-rating-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('selector-automatic')));
      await tester.pumpAndSettle();

      final stores = deeplinkX.redirectedStoreActions.single;
      expect(stores, hasLength(2));
      expect(stores.first, isA<PlayStoreOpenAppPageAction>());
      expect(stores.last, isA<HuaweiAppGalleryStoreOpenAppPageAction>());
    });

    testWidgets('share page validates and creates WhatsApp and Telegram actions', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, ShareMessagePage(deeplinkX: deeplinkX));

      await tester.enterText(find.byKey(const ValueKey('whatsapp-share-text')), '');
      await tester.tap(find.byKey(const ValueKey('share-whatsapp')));
      await tester.pump();
      expect(find.text('Enter text to share.'), findsOneWidget);

      await tester.enterText(find.byKey(const ValueKey('whatsapp-share-text')), 'Share me');
      await tester.tap(find.byKey(const ValueKey('share-whatsapp')));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedActions.single, isA<WhatsAppShareTextAction>());

      await tester.ensureVisible(find.byKey(const ValueKey('message-telegram')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('message-telegram')));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedActions.last, isA<TelegramSendMessageAction>());
    });

    testWidgets('installed-app page reports states and launches only installed entries', (tester) async {
      final deeplinkX = _FakeDeeplinkX(installationResolver: (app) => app is Telegram);
      await _pumpPage(tester, InstalledAppsPage(deeplinkX: deeplinkX));
      await tester.pump();

      expect(find.text('Installed'), findsOneWidget);
      expect(find.text('Not installed'), findsWidgets);

      await tester.tap(find.byKey(const ValueKey('installed-Telegram')));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedApps.single, isA<Telegram>());
      expect(deeplinkX.launchAppPolicies.single, DeeplinkFallback.none);
    });

    testWidgets('meeting page validates then creates Zoom and Slack actions', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, MeetingCommunityPage(deeplinkX: deeplinkX));

      await tester.tap(find.byKey(const ValueKey('join-zoom')));
      await tester.pump();
      expect(find.text('Enter a Zoom meeting ID.'), findsOneWidget);

      await tester.enterText(find.byKey(const ValueKey('zoom-meeting-id')), '0000000000');
      await tester.tap(find.byKey(const ValueKey('join-zoom')));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedActions.single, isA<ZoomJoinMeetingAction>());

      await tester.ensureVisible(find.byKey(const ValueKey('slack-team-id')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('slack-team-id')), 'T00000000');
      await tester.enterText(find.byKey(const ValueKey('slack-channel-id')), 'C00000000');
      await tester.ensureVisible(find.byKey(const ValueKey('open-slack')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('open-slack')));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedActions.last, isA<SlackOpenChannelAction>());
    });

    testWidgets('meeting cards validate input and keep rooms separate', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, MeetingCommunityPage(deeplinkX: deeplinkX));
      Future<void> reveal(String key) async {
        final field = find.byKey(ValueKey(key));
        await tester.scrollUntilVisible(field, 160, scrollable: find.byType(Scrollable).first);
        await tester.ensureVisible(field);
        await tester.pumpAndSettle();
      }

      Future<void> input(String key, String value) async {
        await reveal(key);
        await tester.enterText(find.byKey(ValueKey(key)), value);
      }

      Future<void> open(String key) async {
        await reveal(key);
        await tester.tap(find.byKey(ValueKey(key)));
        await tester.pumpAndSettle();
      }

      await open('join-meet');
      expect(deeplinkX.launchedActions, isEmpty);
      await input('meet-code', 'abc-defg-hij');
      await open('join-meet');
      expect(deeplinkX.launchedActions.single, isA<GoogleMeet>());
      await input('webex-tenant', 'team');
      await input('webex-room', 'daily');
      await open('join-webex');
      expect(deeplinkX.launchedActions.last, isA<Webex>());
      await input('jitsi-room', 'standup');
      await open('join-jitsi');
      expect(deeplinkX.launchedActions.last, isA<JitsiMeet>());
      expect(deeplinkX.launchedActions, hasLength(3));
    });

    testWidgets('promoted CTA keeps platform tracking actions together', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, PromotedAppPage(deeplinkX: deeplinkX));

      await tester.tap(find.byKey(const ValueKey('open-promoted-app')));
      await tester.pumpAndSettle();

      final stores = deeplinkX.redirectedStoreActions.single;
      final play = stores.first as PlayStoreOpenAppPageAction;
      final ios = stores.last as IOSAppStoreOpenAppPageAction;
      expect(play.referrer, contains('utm_campaign=summer_launch'));
      expect(ios.campaignToken, 'deeplink_x_example');
      expect(ios.uniqueOrigin, 'use_cases');
    });

    testWidgets('Facebook page falls back to the web when Facebook is unavailable on iOS', (tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final opened = <Uri>[];
      final deeplinkX = DeeplinkX(
        launcherUtil: FakeLauncher(
          PlatformType.ios,
          installed: (_) => false,
          openUrl: (uri) {
            opened.add(uri);
            return true;
          },
        ),
      );
      await _pumpPage(tester, FallbackPlaygroundPage(deeplinkX: deeplinkX));
      await tester.tap(find.byKey(const ValueKey('fallback-preset')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Facebook page').last);
      await tester.pumpAndSettle();
      expect(find.text('Not installed'), findsOneWidget);
      final firstRow = tester.getTopLeft(find.text('Disabled')).dy;
      expect(tester.getTopLeft(find.text('Store then web')).dy, greaterThan(firstRow));

      await tester.tap(find.byKey(const ValueKey('launch-fallback-preset')));
      await tester.pumpAndSettle();
      expect(opened, [Uri.parse('https://www.facebook.com/facebookapp')]);
      expect(find.text('facebook · web · accepted'), findsOneWidget);
      expect(find.text('Fallback accepted (web)'), findsOneWidget);
    });

    testWidgets('fallback playground applies the selected policy without inferring a stage', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      await _pumpPage(tester, FallbackPlaygroundPage(deeplinkX: deeplinkX));
      await tester.pump();

      await tester.tap(find.byKey(const ValueKey('launch-fallback-preset')));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedActions.single, isA<TelegramOpenProfileAction>());
      expect(deeplinkX.launchActionPolicies.single, DeeplinkFallback.webOnly);

      expect(find.text('Success'), findsOneWidget);

      await tester.tap(
        find.descendant(of: find.byKey(const ValueKey('fallback-policy')), matching: find.text('Store then web')),
      );
      await tester.pump();
      deeplinkX.result = false;
      await tester.tap(find.byKey(const ValueKey('launch-fallback-preset')));
      await tester.pumpAndSettle();

      expect(deeplinkX.launchedActions.last, isA<TelegramOpenProfileAction>());
      expect(deeplinkX.launchActionPolicies.last, DeeplinkFallback.storeThenWeb);
      expect(find.text('Failure'), findsOneWidget);
    });
  });
}

Future<void> _pumpPage(WidgetTester tester, Widget page) async {
  await tester.pumpWidget(MaterialApp(home: page));
  await tester.pump();
}

class _FakeDeeplinkX extends DeeplinkX {
  _FakeDeeplinkX({this.installationResolver, PlatformType platformType = PlatformType.android})
    : super(platformType: platformType);

  bool result = true;
  final bool Function(App app)? installationResolver;
  final List<AppAction> launchedActions = [];
  final List<DeeplinkFallback> launchActionPolicies = [];
  final List<App> launchedApps = [];
  final List<DeeplinkFallback> launchAppPolicies = [];
  final List<List<StoreOpenAppPageAction>> redirectedStoreActions = [];
  final List<List<MapDirectionsWithCoordsAction>> mapDirectionsActions = [];

  @override
  Future<bool> isAppInstalled(App app) async => installationResolver?.call(app) ?? false;

  @override
  Future<DeeplinkLaunchResult> launchAction(
    AppAction action, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) async {
    launchedActions.add(action);
    launchActionPolicies.add(fallback);
    return result
        ? DeeplinkLaunchSucceeded(action, route: DeeplinkRoute.appLink)
        : const DeeplinkLaunchFailed(DeeplinkFailureReason.launchRejected);
  }

  @override
  Future<DeeplinkLaunchResult> launchApp(
    App app, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) async {
    launchedApps.add(app);
    launchAppPolicies.add(fallback);
    return result
        ? DeeplinkLaunchSucceeded(app, route: DeeplinkRoute.app)
        : const DeeplinkLaunchFailed(DeeplinkFailureReason.launchRejected);
  }

  @override
  Future<DeeplinkLaunchResult> redirectToStore({
    required List<StoreOpenAppPageAction> storeActions,
    DeeplinkFallback fallback = DeeplinkFallback.none,
    DeeplinkObserver? onAttempt,
  }) async {
    redirectedStoreActions.add(storeActions);
    return result
        ? DeeplinkLaunchSucceeded(storeActions.first, route: DeeplinkRoute.store)
        : const DeeplinkLaunchFailed(DeeplinkFailureReason.launchRejected);
  }

  @override
  Future<DeeplinkLaunchResult> launchMapDirectionsWithCoordsAction({
    required List<MapDirectionsWithCoordsAction> actions,
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) async {
    mapDirectionsActions.add(actions);
    return result
        ? DeeplinkLaunchSucceeded(actions.first, route: DeeplinkRoute.appLink)
        : const DeeplinkLaunchFailed(DeeplinkFailureReason.launchRejected);
  }
}
