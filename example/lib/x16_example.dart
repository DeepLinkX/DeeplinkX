import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    NavitimeJourney.openLink(link: Uri.parse('https://www.navitime.co.jp/poi?node=00006668')),
  );
}
