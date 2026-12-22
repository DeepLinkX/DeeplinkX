import 'package:deeplink_x/src/core/core.dart';

/// MatrixRoom destination. Confirm the installed edition handles the link.
final class MatrixRoom extends ProviderDestination implements Fallbackable {
  MatrixRoom._(Uri link)
    : super('matrix_room', link, {
        PlatformType.android: link,
        PlatformType.ios: link,
      }, androidPackageName: 'io.element.android.x');

  /// A matrix.to room or event permalink.
  factory MatrixRoom.openLink({required Uri link}) {
    if (link.origin != 'https://matrix.to' ||
        link.userInfo.isNotEmpty ||
        link.path != '/' ||
        !link.fragment.startsWith('/') ||
        link.fragment.length < 3) {
      throw ArgumentError('Expected a Matrix room or event.');
    }
    return MatrixRoom._(link);
  }

  @override
  Uri get fallbackLink => website;
}
