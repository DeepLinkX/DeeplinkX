import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    DisneyPlus.openLink(link: Uri.parse('https://www.disneyplus.com/browse/entity-example')),
  );
}
