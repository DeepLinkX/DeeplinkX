import 'package:deeplink_x/src/core/core.dart';

/// Open the system phone dialer without assuming an installed provider.
final class SystemPhone implements AppAction {
  /// Creates a request. The user must confirm the action in the destination app.
  SystemPhone.dial({required String number}) : uri = Uri(scheme: 'tel', path: number) {
    if (!RegExp(r'^\+?[0-9]+$').hasMatch(number)) {
      throw ArgumentError('Expected digits with an optional leading plus.');
    }
  }

  /// URI handed to the registered handler on non-Android hosts.
  final Uri uri;

  /// Android system request without a handler package.
  AndroidIntentOption get intent => AndroidIntentOption(action: 'android.intent.action.DIAL', data: uri.toString());

  @override
  List<PlatformType> get supportedPlatforms => PlatformType.values;
  @override
  String? get androidPackageName => null;
  @override
  String? get macosBundleIdentifier => null;
  @override
  String get customScheme => 'tel';
  @override
  Uri get website => uri;
}
