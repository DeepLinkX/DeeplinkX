import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Future<DeeplinkLaunchResult> chooseMarket(String packageName) =>
    DeeplinkX().redirectToStore(storeActions: [AndroidMarket.openAppPage(packageName: packageName)]);
