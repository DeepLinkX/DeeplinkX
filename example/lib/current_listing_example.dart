import 'package:deeplink_x/deeplink_x.dart';

/// Opens the running Android build's listing in the requested store order.
///
/// Call on Android and handle lookup errors before offering a manual listing.
/// Supply [appGalleryId] only when it belongs to this build.
Future<DeeplinkLaunchResult> showListing({String? appGalleryId}) async {
  final packageName = await CurrentAppPage.packageName();
  return DeeplinkX().redirectToStore(
    storeActions: [
      PlayStore.openAppPage(packageName: packageName),
      CafeBazaarStore.openAppPage(packageName: packageName),
      MyketStore.openAppPage(packageName: packageName),
      if (appGalleryId != null && appGalleryId.isNotEmpty)
        HuaweiAppGalleryStore.openAppPage(packageName: packageName, appId: appGalleryId),
      AndroidMarket.openAppPage(packageName: packageName),
    ],
  );
}
