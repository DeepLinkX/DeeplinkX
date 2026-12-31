import 'package:deeplink_x/deeplink_x.dart';

/// Example entry point for a user-initiated action.
Future<DeeplinkLaunchResult> openListing(String packageName) => DeeplinkX().redirectToStore(
  storeActions: [
    PlayStore.openAppPage(packageName: packageName),
    MyketStore.openAppPage(packageName: packageName),
  ],
  fallback: DeeplinkFallback.storeThenWeb,
);
