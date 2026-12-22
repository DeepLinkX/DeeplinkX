import 'dart:io';

/// Checks for the fixed installation path on the matching operating system.
Future<bool> hasMailTarget(String os, String path) async {
  if (Platform.operatingSystem != os) {
    return false;
  }
  return os == 'macos' ? Directory(path).existsSync() : File(path).existsSync();
}

/// Starts one installed client without invoking a shell or waiting for exit.
Future<bool> openMailTarget(
  String os,
  String path,
  Uri? draft, {
  Future<Process> Function(String, List<String>, {ProcessStartMode mode}) start = Process.start,
}) async {
  if (!await hasMailTarget(os, path)) {
    return false;
  }
  final mac = os == 'macos';
  await start(mac ? '/usr/bin/open' : path, [
    if (mac) ...['-a', path],
    if (draft != null) draft.toString(),
  ], mode: ProcessStartMode.detached);
  return true;
}
