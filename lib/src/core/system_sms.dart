import 'package:deeplink_x/src/core/core.dart';

/// Open a text message for one recipient without assuming an installed provider.
final class SystemSms implements AppAction {
  /// Creates a request. The user must confirm the action in the destination app.
  SystemSms.compose({required String number}) : uri = Uri(scheme: 'sms', path: number) {
    if (!RegExp(r'^\+?[0-9]+$').hasMatch(number)) {
      throw ArgumentError('Expected digits with an optional leading plus.');
    }
  }

  /// URI handed to the registered handler on non-Android hosts.
  final Uri uri;

  /// Android system request without a handler package.
  AndroidIntentOption get intent => AndroidIntentOption(
    action: 'android.intent.action.SENDTO',
    data: uri.replace(scheme: 'smsto').toString(),
  );

  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
  @override
  String? get androidPackageName => null;
  @override
  String? get macosBundleIdentifier => null;
  @override
  String get customScheme => 'sms';
  @override
  Uri get website => uri;
}
