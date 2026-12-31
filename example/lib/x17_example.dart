import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(
    SnappPassenger.openRidePreview(link: Uri.parse('https://app.snapp.taxi/ride/example')),
  );
}
