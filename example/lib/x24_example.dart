import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(Discord.openLink(link: Uri.parse('https://discord.com/channels/123/456/789')));
}
