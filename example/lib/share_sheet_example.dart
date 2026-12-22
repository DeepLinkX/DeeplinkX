import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Future<AndroidIntentResult<void>> runExample() =>
    DeeplinkX().androidIntents.shareText(text: 'Hello', chooserTitle: 'Share with');
