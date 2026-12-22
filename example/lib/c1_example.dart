import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(GitHub.openLink(link: Uri.parse('https://github.com/DeepLinkX/DeeplinkX/issues/1')));
}
