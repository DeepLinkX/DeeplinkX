import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    MicrosoftTeams.openLink(link: Uri.parse('https://teams.microsoft.com/l/message/example/123')),
  );
}
