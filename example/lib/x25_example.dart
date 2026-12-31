import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(Signal.openGroupInvite(link: Uri.parse('https://signal.group/#example')));
}
