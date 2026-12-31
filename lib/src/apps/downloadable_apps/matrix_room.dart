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
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(alias) || !_validServer(server)) {
      throw ArgumentError('Invalid MatrixRoom destination.');
    }
    return MatrixRoom._(Uri.parse('https://matrix.to/#/%23$alias:$server'));
  }

  /// Opens a room by its complete Matrix ID, including the leading !.
  factory MatrixRoom.openRoom({required String roomId, String? via}) => MatrixRoom._(_permalink(roomId, via: via));

  /// Opens an event in a room. Both identifiers must retain their sigils.
  factory MatrixRoom.openEvent({required String roomId, required String eventId, String? via}) {
    if (!RegExp(r'^\$[A-Za-z0-9_+/-]+(?::[A-Za-z0-9.-]+)?$').hasMatch(eventId)) {
      throw ArgumentError('Invalid Matrix event ID.');
    }
    return MatrixRoom._(_permalink(roomId, eventId: eventId, via: via));
  }

  static Uri _permalink(String roomId, {String? eventId, String? via}) {
    final parts = roomId.split(':');
    if (parts.length != 2 ||
        !RegExp(r'^![A-Za-z0-9_-]+$').hasMatch(parts.first) ||
        !_validServer(parts.last) ||
        (via != null && !_validServer(via)) ||
        (eventId != null && eventId.contains(':') && !_validServer(eventId.split(':').last))) {
      throw ArgumentError('Invalid Matrix room or server.');
    }
    final room = Uri.encodeComponent(roomId);
    final event = eventId == null ? '' : '/${Uri.encodeComponent(eventId)}';
    final route = via == null ? '' : '?via=$via';
    return Uri.parse('https://matrix.to/#/$room$event$route');
  }

  static bool _validServer(String value) =>
      value.contains('.') &&
      value.split('.').every((part) => RegExp(r'^[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?$').hasMatch(part));

  /// Opens the app independently of any content destination.
  static ProviderHome open() => ProviderHome('matrix_room', appleId: '1631335820', playListing: true);

  @override
  Uri get fallbackLink => website;
}
