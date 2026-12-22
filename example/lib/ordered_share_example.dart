import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Future<DeeplinkLaunchResult> share(String text) =>
    DeeplinkX().launchShareAction([WhatsApp.shareText(text: text), Threads.createPost(text: text)]);
