import 'package:deeplink_x/deeplink_x.dart';

/// Android only. Hide this button on other platforms.
/// A successful result confirms that Android accepted the chooser request.
Future<AndroidIntentResult<void>> runExample() =>
    DeeplinkX().androidIntents.shareText(text: 'Hello', chooserTitle: 'Share with');
