import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x/testing.dart';
import 'package:deeplink_x_example/use_cases/update_app_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('preview and reordering do not resolve the host ID', (tester) async {
    var lookups = 0;
    final dl = DeeplinkX(
      launcherUtil: FakeLauncher(
        PlatformType.android,
        applicationId: () async {
          lookups++;
          return 'app.test';
        },
      ),
    );
    await tester.pumpWidget(MaterialApp(home: UpdateAppPage(deeplinkX: dl)));
    for (final target in [
      find.text('Use this app instead of Telegram'),
      find.text('Try web listings last'),
      find.byTooltip('Move Myket up'),
    ]) {
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await tester.pumpAndSettle();
    }
    expect(lookups, 0);
    expect(tester.getTopLeft(find.text('Myket')).dy, lessThan(tester.getTopLeft(find.text('Cafe Bazaar')).dy));
    final launch = find.text('Try store order');
    await tester.ensureVisible(launch);
    await tester.pumpAndSettle();
    await tester.tap(launch);
    await tester.pumpAndSettle();
    expect(lookups, 1);
    expect(find.text('Accepted via store'), findsOneWidget);
  });
}
