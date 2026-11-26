import 'dart:convert';
import 'dart:io';

import 'package:deeplink_x/catalog.dart';

/// Checks or updates the website selector's projection of the package catalog.
void main(List<String> args) {
  if (args.isEmpty || args.length > 2 || (args.length == 2 && args.last != '--write')) {
    stderr.writeln('Usage: dart run tool/sync_hub_catalog.dart <hub catalog.json> [--write]');
    exitCode = 64;
    return;
  }
  final file = File(args.first);
  final catalog = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  final providers = [...catalog['apps'] as List, ...catalog['stores'] as List].cast<Map<String, dynamic>>();
  final ids = providers.map((row) => row['id']).toSet();
  if (ids.length != providers.length ||
      ids.length != providerCatalog.length ||
      !ids.containsAll(providerCatalog.keys)) {
    throw const FormatException('Provider IDs differ between the plugin and website.');
  }
  var changed = false;
  for (final provider in providers) {
    final id = provider['id'] as String;
    final entry = providerCatalog[id]!;
    final actionNames = (provider['actions'] as List)
        .cast<Map<String, dynamic>>()
        .map((action) => action['name'])
        .toList();
    if (entry.status.name != provider['status'] ||
        entry.name != provider['displayName'] ||
        entry.website != provider['website'] ||
        jsonEncode(actionNames) != jsonEncode(entry.actions) ||
        jsonEncode(provider['declaredNativePlatforms']) != jsonEncode(entry.platforms)) {
      throw FormatException('Review the website description and actions for $id.');
    }
    final setup = {
      'iosScheme': entry.iosScheme,
      'androidPackage': entry.androidPackage,
      'intentSchemes': entry.intentSchemes,
    };
    if (jsonEncode(provider['configuration']) != jsonEncode(setup)) {
      changed = true;
      if (!args.contains('--write')) {
        throw FormatException('Visibility declarations for $id differ. Run with --write to sync.');
      }
      provider['configuration'] = setup;
    }
  }
  if (changed) {
    file.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(catalog)}\n');
  }
  stdout.writeln('Verified ${providers.length} providers against the package catalog.');
}
