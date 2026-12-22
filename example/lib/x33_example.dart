import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(Behance.openLink(link: Uri.parse('https://www.behance.net/gallery/123/Example')));
}
