import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Future<DeeplinkLaunchResult> showListing() =>
    DeeplinkX().redirectToStore(storeActions: [PlayStore.openCurrentAppPage(), AndroidMarket.openCurrentAppPage()]);
