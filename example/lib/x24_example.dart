import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(Discord.openMessage(serverId: '123', channelId: '456', messageId: '789'));
}
