import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    Aptoide.openLink(link: Uri.parse('https://org-telegram-messenger-web.en.aptoide.com/app')),
  );
}
