import 'package:package_info_plus/package_info_plus.dart';

/// Reads the package name of the installed Android build.
Future<String?> readApplicationId() async => (await PackageInfo.fromPlatform()).packageName;
