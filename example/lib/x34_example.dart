import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(Weibo.openLink(link: Uri.parse('https://weibo.com/123/abc')));
}
