import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    Mastodon.openLink(instance: Uri.https('mastodon.social'), link: Uri.parse('https://mastodon.social/@example/123')),
  );
}
