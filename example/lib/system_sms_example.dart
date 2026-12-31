import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Future<DeeplinkLaunchResult> openComposer() => DeeplinkX().launchAction(SystemSms.compose(number: '+12025550123'));
