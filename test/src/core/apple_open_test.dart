import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('IOSAppStore supports ID only and retains attribution', () {
    final link = IOSAppStore.openAppPage(appId: '1234', country: 'gb', campaignToken: 'a+b');
    expect(link.appName, isEmpty);
    expect(link.appLink.path, '/gb/app/id1234');
    expect(link.appLink.queryParameters['ct'], 'a+b');
    expect(link.fallbackLink.path, '/gb/app/id1234');
    expect(link.fallbackLink.queryParameters['ct'], 'a+b');
    expect(IOSAppStore.openAppPage(appId: '1234').appLink.path, '/app/id1234');
  });
  test('MacAppStore supports ID only and retains attribution', () {
    final link = MacAppStore.openAppPage(appId: '1234', country: 'gb', campaignToken: 'a+b');
    expect(link.appName, isEmpty);
    expect(link.appLink.path, '/gb/app/id1234');
    expect(link.appLink.queryParameters['ct'], 'a+b');
    expect(link.fallbackLink.path, '/gb/app/id1234');
    expect(link.fallbackLink.queryParameters['ct'], 'a+b');
    expect(MacAppStore.openAppPage(appId: '1234').appLink.path, '/app/id1234');
  });
}
