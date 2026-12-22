import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    ApplePodcasts.openLink(link: Uri.parse('https://podcasts.apple.com/us/podcast/example/id123?i=456')),
  );
}
