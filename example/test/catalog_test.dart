import 'dart:io';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/catalog.dart';
import 'package:deeplink_x_example/catalog/detail_page.dart';
import 'package:deeplink_x_example/widgets/fallback_pill.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final allSpecs = [...catalogApps, ...catalogStores];

  group('catalog data', () {
    test('covers every supported app and store exactly once', () {
      expect(catalogApps, hasLength(46));
      expect(catalogStores, hasLength(7));
      final ids = allSpecs.map((spec) => spec.id).toList();
      expect(ids.toSet(), hasLength(ids.length));
      expect(ids.toSet(), providerCatalog.keys.toSet());
      for (final entry in providerCatalog.values) {
        expect(
          entry.status,
          const ['Google Maps Go', 'OsmAnd+', 'Petal Maps', 'MAPS.ME'].contains(entry.name)
              ? ProviderStatus.experimental
              : ProviderStatus.verified,
        );
        expect(entry.actions, isNotEmpty);
      }
      expect(providerCatalog['tomtom_go_expert']?.status, ProviderStatus.verified);
    });

    test('public catalog matches provider classes and example actions', () {
      for (final spec in allSpecs) {
        final entry = providerCatalog[spec.id]!;
        final app = (spec.actions.first.runner as OpenAppRunner).build();
        expect((app as CatalogProvider).providerId, spec.id);
        expect(app.website, Uri.parse(entry.website), reason: spec.id);
        expect(app.supportedPlatforms.map((p) => p.name), unorderedEquals(entry.platforms), reason: spec.id);
        expect(app.androidPackageName, entry.androidPackage, reason: spec.id);
        expect(app.macosBundleIdentifier, entry.macosBundleIdentifier, reason: spec.id);
        expect(app.customScheme, entry.customScheme, reason: spec.id);
        final methods = spec.actions.map((a) => a.apiLabel.split('(').first.split('.').last).toSet();
        expect(methods, entry.actions.toSet(), reason: spec.id);
      }
    });

    test('every referenced logo asset is bundled', () {
      for (final spec in allSpecs) {
        expect(File(spec.assetName).existsSync(), isTrue, reason: spec.assetName);
      }
    });

    test('WhatsApp catalog builds username chats after phone chats', () {
      final spec = catalogApps.singleWhere((spec) => spec.id == 'whatsapp');
      expect(spec.actions.map((action) => action.title), [
        'Open app',
        'Chat with number',
        'Chat with username',
        'Share text',
      ]);
      final chatSpec = spec.actions[2];
      expect(chatSpec.apiLabel, 'WhatsApp.chatByUsername(username, message)');
      final values = ActionValues({for (final field in chatSpec.fields) field.key: field.defaultValue});
      final runner = chatSpec.runner as AppActionRunner;
      final chat = runner.build(values) as WhatsAppChatByUsernameAction;
      expect(chat.username, 'example_user');
      expect(chat.message, 'Hello! How are you?');
      expect(chat.appLink.queryParameters['username'], 'example_user');
      expect(chat.fallbackLink.path, '/example_user');

      final withoutMessage =
          runner.build(const ActionValues({'username': 'other_user', 'message': ''})) as WhatsAppChatByUsernameAction;
      expect(withoutMessage.username, 'other_user');
      expect(withoutMessage.message, isNull);
    });

    test('OsmAnd catalog builds the HTTPS view and package-targeted route', () {
      final spec = catalogApps.singleWhere((spec) => spec.id == 'osmand');
      expect(spec.category, CatalogCategory.maps);
      expect(spec.actions.map((action) => action.title), ['Open app', 'View map', 'Directions with coordinates']);
      final viewSpec = spec.actions[1];
      final values = ActionValues({for (final field in viewSpec.fields) field.key: field.defaultValue});
      final view = (viewSpec.runner as AppActionRunner).build(values) as OsmAndViewAction;
      expect(view.appLink.scheme, 'https');
      expect(view.appLink.queryParameters['pin'], '52.516275,13.377704');
      expect(view.androidIntentOptions.package, 'net.osmand');
    });

    test('Citymapper view is labeled as directions to a point', () {
      final spec = catalogApps.singleWhere((spec) => spec.id == 'citymapper');
      expect(spec.category, CatalogCategory.maps);
      expect(spec.actions.map((action) => action.title), ['Open app', 'View map', 'Directions with coordinates']);
      final view = spec.actions[1];
      expect(view.buttonLabel, 'Get directions to point');
      final values = ActionValues({for (final field in view.fields) field.key: field.defaultValue});
      final built = (view.runner as AppActionRunner).build(values) as CitymapperViewAction;
      expect(built.appLink.host, 'directions');
      expect(built.appLink.queryParameters['endcoord'], '51.503399,-0.119519');
    });

    test('every action builds from its default values under both fallback flags', () {
      for (final spec in allSpecs) {
        for (final action in spec.actions) {
          final values = ActionValues({for (final field in action.fields) field.key: field.defaultValue});
          expect(action.validate?.call(values), isNull, reason: '${spec.id} ${action.title}');
          final built = switch (action.runner) {
            final OpenAppRunner runner => runner.build(),
            final AppActionRunner runner => runner.build(values),
          };
          expect(
            built,
            isA<App>(),
            reason: '${spec.id} ${action.title}',
          );
        }
      }
    });
  });

  group('detail page', () {
    testWidgets('launches an open-app action and honors the fallback toggle', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      final spec = catalogApps.firstWhere((spec) => spec.id == 'telegram');
      await tester.pumpWidget(
        MaterialApp(
          home: DetailPage(spec: spec, deeplinkX: deeplinkX),
        ),
      );

      await tester.pump();
      expect(find.text('Not installed'), findsOneWidget);

      await tester.tap(find.text('Open Telegram'));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedApps.single, isA<Telegram>());
      expect(deeplinkX.policies.last, DeeplinkFallback.storeThenWeb);
      expect(find.textContaining('fallback disabled'), findsNothing);

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await tester.tap(find.descendant(of: find.byType(FallbackPill), matching: find.byType(GestureDetector)));
      await tester.pump();
      await tester.tap(find.text('Open Telegram'));
      await tester.pumpAndSettle();
      expect(deeplinkX.policies.last, DeeplinkFallback.webOnly);
      expect(find.textContaining('fallback disabled'), findsOneWidget);
    });

    testWidgets('launches a field-backed action with the entered values', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      final spec = catalogApps.firstWhere((spec) => spec.id == 'instagram');
      await tester.pumpWidget(
        MaterialApp(
          home: DetailPage(spec: spec, deeplinkX: deeplinkX),
        ),
      );

      await tester.ensureVisible(find.text('Open profile').last);
      await tester.tap(find.text('Open profile').last);
      await tester.pumpAndSettle();
      final action = deeplinkX.launchedActions.single as InstagramOpenProfileAction;
      expect(action.username, 'instagram');
      expect(deeplinkX.policies.last, DeeplinkFallback.storeThenWeb);
    });

    testWidgets('blocks a launch when a required field is empty', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      final spec = catalogApps.firstWhere((spec) => spec.id == 'instagram');
      await tester.pumpWidget(
        MaterialApp(
          home: DetailPage(spec: spec, deeplinkX: deeplinkX),
        ),
      );

      await tester.enterText(find.byType(TextField), '');
      await tester.ensureVisible(find.text('Open profile').last);
      await tester.tap(find.text('Open profile').last);
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedActions, isEmpty);
      expect(find.text('Enter username.'), findsOneWidget);
    });

    testWidgets('rejects an out-of-range coordinate', (tester) async {
      final deeplinkX = _FakeDeeplinkX();
      final spec = catalogApps.firstWhere((spec) => spec.id == 'google_maps');
      await tester.pumpWidget(
        MaterialApp(
          home: DetailPage(spec: spec, deeplinkX: deeplinkX),
        ),
      );

      await tester.enterText(find.widgetWithText(TextField, '37.7749').first, '120');
      await tester.ensureVisible(find.text('View location'));
      await tester.tap(find.text('View location'));
      await tester.pumpAndSettle();
      expect(deeplinkX.launchedActions, isEmpty);
      expect(find.text('Latitude must be between -90 and 90.'), findsOneWidget);
    });
  });
}

class _FakeDeeplinkX extends DeeplinkX {
  _FakeDeeplinkX() : super(platformType: PlatformType.android);

  final List<DeeplinkFallback> policies = [];
  final List<App> launchedApps = [];
  final List<AppAction> launchedActions = [];

  @override
  Future<bool> isAppInstalled(App app) async => false;

  @override
  Future<DeeplinkLaunchResult> launchApp(
    App app, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) async {
    launchedApps.add(app);
    policies.add(fallback);
    return DeeplinkLaunchSucceeded(app, route: DeeplinkRoute.app);
  }

  @override
  Future<DeeplinkLaunchResult> launchAction(
    AppAction action, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) async {
    launchedActions.add(action);
    policies.add(fallback);
    return DeeplinkLaunchSucceeded(action, route: DeeplinkRoute.appLink);
  }
}
