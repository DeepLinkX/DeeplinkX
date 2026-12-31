import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    Mastodon.openPost(instance: Uri.https('mastodon.social'), username: 'example', postId: '123'),
  );
}
