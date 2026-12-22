import 'dart:io';

import 'package:deeplink_x/src/utils/mail_io.dart';
import 'package:flutter_test/flutter_test.dart';

class _Process implements Process {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('OS guard, installation and a single encoded draft argument', () async {
    expect(await openMailTarget('wrong', 'missing', null), isFalse);
    final mac = Platform.isMacOS;
    final target = mac ? Directory.current.path : Platform.resolvedExecutable;
    final draft = Uri.parse('mailto:a@example.com?subject=A%20%26%20B');
    final apple = mailCommand('macos', '/Applications/Test Client.app', draft);
    expect(apple.executable, '/usr/bin/open');
    expect(apple.arguments, ['-a', '/Applications/Test Client.app', draft.toString()]);
    for (final os in ['linux', 'windows']) {
      final native = mailCommand(os, 'test client', draft);
      expect(native.executable, 'test client');
      expect(native.arguments, [draft.toString()]);
      expect(mailCommand(os, 'test client', null).arguments, isEmpty);
    }
    final commands = <List<String>>[];
    expect(
      await openMailTarget(
        Platform.operatingSystem,
        target,
        draft,
        start: (file, args, {mode = ProcessStartMode.normal}) async {
          commands.add([file, ...args]);
          return _Process();
        },
      ),
      isTrue,
    );
    expect(commands.single, [
      if (mac) ...['/usr/bin/open', '-a'],
      target,
      draft.toString(),
    ]);
  });
}
