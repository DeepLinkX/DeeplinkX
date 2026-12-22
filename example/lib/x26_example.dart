import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(GoogleMeet.openLink(link: Uri.parse('https://meet.google.com/abc-defg-hij')));
}
