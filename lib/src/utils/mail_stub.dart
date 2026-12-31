/// Desktop installation checks are unavailable in browsers.
Future<bool> hasMailTarget(String os, String path) async => false;

/// Browsers cannot address local executables.
Future<bool> openMailTarget(String os, String path, Uri? draft) async => false;
