import 'package:deeplink_x/src/core/core.dart';

/// MatrixRoom destination. Uses the target platform’s registered handler.
final class MatrixRoom extends ProviderDestination implements Fallbackable {
  MatrixRoom._(Uri link)
    : super('matrix_room', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'io.element.android.x');

  /// Builds the alias destination for MatrixRoom.
  factory MatrixRoom.openAlias({required String alias, required String server}) {
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(alias) ||
        !RegExp(r'^[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+$').hasMatch(server)) {
      throw ArgumentError('Invalid MatrixRoom destination.');
    }
    return MatrixRoom._(Uri.parse('https://matrix.to/#/%23$alias:$server'));
  }

  @override
  Uri get fallbackLink => website;
}
