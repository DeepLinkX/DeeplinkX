import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(FieldMaps.openMap(itemId: '5dce807aeb5c4b33bce767d278df9c3d'));
}
