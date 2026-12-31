import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'typed actions retain destination identity and reject malformed fields',
    () {
      expect(
        Webex.openRoom(tenant: 'example', room: 'room').website,
        Uri.parse('https://example.webex.com/meet/room'),
      );
      expect(
        () => Webex.openRoom(tenant: '../bad', room: 'room'),
        throwsArgumentError,
      );
      expect(
        GoogleMeet.openMeeting(code: 'abc-defg-hij').website,
        Uri.parse('https://meet.google.com/abc-defg-hij'),
      );
      expect(() => GoogleMeet.openMeeting(code: '../bad'), throwsArgumentError);
      expect(
        JitsiMeet.openRoom(
          instance: Uri.https('meet.jit.si'),
          room: 'ExampleRoom',
        ).website,
        Uri.parse('https://meet.jit.si/ExampleRoom'),
      );
      expect(
        () => JitsiMeet.openRoom(
          instance: Uri.https('meet.jit.si'),
          room: '../bad',
        ),
        throwsArgumentError,
      );
      expect(
        () => JitsiMeet.openRoom(
          instance: Uri.parse('https://user@other.example/path'),
          room: 'ExampleRoom',
        ),
        throwsArgumentError,
      );
    },
  );
}
