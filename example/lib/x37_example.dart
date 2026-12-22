import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    Spotify.openLink(link: Uri.parse('https://open.spotify.com/track/0123456789012345678901')),
  );
}
