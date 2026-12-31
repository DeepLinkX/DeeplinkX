import 'dart:async';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/use_cases/update_app_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _Recorder extends DeeplinkX {
  _Recorder() : super(platformType: PlatformType.android);

  final launches = <List<StoreOpenAppPageAction>>[];
  List<StoreOpenAppPageAction>? previewedActions;
  DeeplinkFallback? policy;

  @override
  List<DeeplinkRoute> previewStores(
    List<StoreOpenAppPageAction> stores, {
    DeeplinkFallback fallback = DeeplinkFallback.none,
  }) {
    previewedActions = stores;
    policy = fallback;
    return super.previewStores(stores, fallback: fallback);
  }

  @override
  Future<DeeplinkLaunchResult> redirectToStore({
    required List<StoreOpenAppPageAction> storeActions,
    DeeplinkFallback fallback = DeeplinkFallback.none,
    DeeplinkObserver? onAttempt,
  }) async {
    expect(storeActions, same(previewedActions));
    expect(fallback, policy);
    launches.add(storeActions);
    return DeeplinkLaunchSucceeded(storeActions.first, route: DeeplinkRoute.store);
  }
}

void main() {
  late _Recorder launcher;
  late int reads;
  final current = find.text('Use this app instead of Telegram');
  final launch = find.text('Try store order');

  Future<void> mount(WidgetTester tester, {Future<String> Function()? read}) async {
    launcher = _Recorder();
    reads = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: UpdateAppPage(
          deeplinkX: launcher,
          readPackageName: () async {
            reads++;
            return read == null ? 'app.example.beta' : await read();
          },
        ),
      ),
    );
  }

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('reordering, disabling and changing fallback do not read the package', (tester) async {
    await mount(tester);
    await tap(tester, current);
    await tap(tester, find.text('Try web listings last'));
    await tap(tester, find.byTooltip('Move Myket up'));
    await tap(tester, find.text('Google Play'));
    expect(reads, 0);
    expect(launcher.previewedActions, isNull);
    await tap(tester, launch);
    expect(reads, 1);
    final actions = launcher.launches.single;
    expect(actions, hasLength(3));
    expect((actions.first as MyketStoreOpenAppPageAction).packageName, 'app.example.beta');
    expect((actions[1] as CafeBazaarStoreOpenAppPageAction).packageName, 'app.example.beta');
    expect((actions.last as AndroidMarket).packageName, 'app.example.beta');
    expect(launcher.policy, DeeplinkFallback.storeThenWeb);
    expect(find.text('Myket · store · primary'), findsOneWidget);
  });

  testWidgets('Telegram and the current app use separate AppGallery IDs', (tester) async {
    await mount(tester);
    await tap(tester, launch);
    expect(reads, 0);
    expect(launcher.policy, DeeplinkFallback.none);
    final telegram = launcher.launches.single.whereType<HuaweiAppGalleryStoreOpenAppPageAction>().single;
    expect(telegram.appId, 'C101184875');
    expect(telegram.packageName, 'org.telegram.messenger');
    await tap(tester, current);
    final tile = find.widgetWithText(CheckboxListTile, 'AppGallery');
    expect(tester.widget<CheckboxListTile>(tile).onChanged, isNull);
    await tester.enterText(find.byType(TextField), ' C12345 ');
    await tester.pumpAndSettle();
    await tap(tester, launch);
    final app = launcher.launches.last.whereType<HuaweiAppGalleryStoreOpenAppPageAction>().single;
    expect(app.appId, 'C12345');
    expect(app.packageName, 'app.example.beta');
    expect(reads, 1);
  });

  testWidgets('one running package lookup supplies every selected alternative store', (tester) async {
    await mount(tester);
    await tap(tester, current);
    await tap(tester, find.text('Xiaomi GetApps'));
    await tap(tester, find.text('OPPO App Market'));
    await tap(tester, find.text('vivo App Store'));
    await tap(tester, launch);
    expect(reads, 1);
    final actions = launcher.launches.single;
    expect(actions.whereType<XiaomiGetApps>().single.website.toString(), contains('app.example.beta'));
    expect(actions.whereType<OppoAppMarket>().single.website.toString(), contains('app.example.beta'));
    expect(actions.whereType<VivoAppStore>().single.website.toString(), contains('app.example.beta'));
  });

  testWidgets('lookup failure prevents launch and enables retry', (tester) async {
    await mount(
      tester,
      read: () async {
        if (reads == 1) {
          throw StateError('missing package');
        }
        return 'app.retry';
      },
    );
    await tap(tester, current);
    await tap(tester, launch);
    expect(find.textContaining('Could not read'), findsOneWidget);
    expect(launcher.launches, isEmpty);
    await tap(tester, launch);
    expect(reads, 2);
    expect(launcher.launches, hasLength(1));
  });

  testWidgets('a pending lookup blocks a second tap and stops on disposal', (tester) async {
    final pending = Completer<String>();
    await mount(tester, read: () => pending.future);
    await tap(tester, current);
    await tap(tester, launch);
    await tap(tester, launch);
    expect(reads, 1);
    await tester.pumpWidget(const SizedBox.shrink());
    pending.complete('app.example');
    await tester.pumpAndSettle();
    expect(launcher.launches, isEmpty);
  });
}
