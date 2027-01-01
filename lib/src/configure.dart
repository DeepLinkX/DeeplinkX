import 'dart:io';

import 'package:args/args.dart';
import 'package:deeplink_x/catalog.dart';
import 'package:xml/xml.dart';

const _android = 'http://schemas.android.com/apk/res/android';

/// Merges the selected provider queries into a Flutter app's platform files.
void configure(List<String> arguments, {void Function(File staged, File target)? replaceFile}) {
  final parser = ArgParser()
    ..addOption('ios-sdk-major', help: 'Major version of the linked iOS SDK. Omit for a 25-entry budget.')
    ..addMultiOption('apps', help: 'Comma-separated app IDs from the catalog.')
    ..addMultiOption('stores', help: 'Comma-separated store IDs.')
    ..addOption('ios-plist', defaultsTo: 'ios/Runner/Info.plist')
    ..addOption('android-manifest', defaultsTo: 'android/app/src/main/AndroidManifest.xml')
    ..addFlag('dry-run', negatable: false, help: 'Print merged files without writing.')
    ..addFlag('help', abbr: 'h', negatable: false);
  try {
    final args = parser.parse(arguments);
    if (args.flag('help')) {
      stdout.writeln(parser.usage);
      return;
    }
    if (args.rest.isNotEmpty) {
      throw const FormatException('Unexpected positional arguments.');
    }
    final selected = <ProviderSetup>[];
    for (final group in ['apps', 'stores']) {
      for (final item in args.multiOption(group)) {
        final provider = providerCatalog[item.trim()];
        if (provider == null || provider.store != (group == 'stores')) {
          throw FormatException('Unknown --$group ID: $item');
        }
        selected.add(provider);
      }
    }
    if (selected.isEmpty) {
      throw const FormatException('Select at least one provider using --apps or --stores.');
    }
    final sdk = int.tryParse(args.option('ios-sdk-major') ?? '27', radix: 10);
    if (sdk == null || sdk < 1) {
      throw const FormatException('Expected a positive linked iOS SDK major.');
    }
    final limit = sdk >= 15 && sdk < 27 ? 50 : 25;
    final changes = <File, String>{};
    for (final option in ['ios-plist', 'android-manifest']) {
      final file = File(args.option(option)!);
      final original = file.readAsStringSync();
      final document = XmlDocument.parse(original);
      final changed = option == 'ios-plist' ? _ios(document, selected, limit) : _manifest(document, selected);
      if (changed) {
        changes[file] = document.toXmlString();
      }
      if (args.flag('dry-run')) {
        stdout
          ..writeln(file.path)
          ..writeln(changes[file] ?? original);
      }
    }
    if (!args.flag('dry-run')) {
      _writeChanges(changes, replaceFile);
      stdout.writeln('Updated ${changes.length} file(s).');
    }
  } on Exception catch (error) {
    stderr.writeln(error);
    exitCode = 1;
  }
}

// Stage each replacement next to the original so renames stay on the same
// filesystem. Keep a copy of every original until both writes have succeeded.
void _writeChanges(Map<File, String> changes, void Function(File, File)? replaceFile) {
  final staged = <File, File>{};
  final backups = <File, File>{};
  final directories = <Directory>[];
  final written = <File>[];
  try {
    for (final entry in changes.entries) {
      final target = entry.key.resolveSymbolicLinksSync();
      final file = File(target);
      final directory = file.parent.createTempSync('.deeplink_x-');
      directories.add(directory);
      backups[file] = file.copySync('${directory.path}/original');
      staged[file] = file.copySync('${directory.path}/updated')..writeAsStringSync(entry.value, flush: true);
    }
    for (final entry in staged.entries) {
      if (replaceFile == null) {
        entry.value.renameSync(entry.key.path);
      } else {
        replaceFile(entry.value, entry.key);
      }
      written.add(entry.key);
    }
  } on FileSystemException {
    for (final file in written.reversed) {
      final backup = backups[file]!;
      try {
        backup.renameSync(file.path);
      } on FileSystemException catch (error) {
        directories.removeWhere((directory) => directory.path == backup.parent.path);
        stderr.writeln('Could not restore ${file.path}. Original saved at ${backup.path}. $error');
      }
    }
    rethrow;
  } finally {
    for (final directory in directories) {
      directory.deleteSync(recursive: true);
    }
  }
}

void _append(XmlElement parent, XmlElement child) {
  final trailing = parent.children.lastOrNull;
  final indent = '  ' * (parent.ancestors.whereType<XmlElement>().length + 1);
  final index = trailing is XmlText && trailing.value.trim().isEmpty
      ? parent.children.length - 1
      : parent.children.length;
  parent.children.insertAll(index, [XmlText('\n$indent'), child]);
}

bool _hasUnexpectedText(XmlElement element) => element.children.any(
  (node) => (node is XmlText || node is XmlCDATA) && node.value!.trim().isNotEmpty,
);

bool _ios(XmlDocument document, List<ProviderSetup> providers, int limit) {
  final root = document.rootElement;
  final dict = root.childElements.singleOrNull;
  if (root.name.qualified != 'plist' ||
      _hasUnexpectedText(root) ||
      dict == null ||
      dict.name.qualified != 'dict' ||
      _hasUnexpectedText(dict)) {
    throw const FormatException('Expected a plist with a single root dictionary.');
  }
  final children = dict.childElements.toList();
  final keys = <String, int>{};
  const valueTypes = {'array', 'dict', 'integer', 'real', 'string', 'data', 'date', 'true', 'false'};
  for (var i = 0; i < children.length; i += 2) {
    final key = children[i];
    if (key.name.qualified != 'key' ||
        key.childElements.isNotEmpty ||
        keys.containsKey(key.innerText) ||
        !valueTypes.contains(children.elementAtOrNull(i + 1)?.name.qualified)) {
      throw const FormatException('Expected unique plist keys followed by values.');
    }
    keys[key.innerText] = i;
  }
  final index = keys['LSApplicationQueriesSchemes'];
  final array = index == null ? XmlElement.tag('array') : children.elementAtOrNull(index + 1);
  if (array == null ||
      array.name.local != 'array' ||
      _hasUnexpectedText(array) ||
      array.childElements.any(
        (e) => e.name.qualified != 'string' || e.childElements.isNotEmpty || e.innerText.trim().isEmpty,
      )) {
    throw const FormatException('Expected a string array for LSApplicationQueriesSchemes.');
  }
  final existing = array.childElements.map((e) => e.innerText.toLowerCase()).toSet();
  final missing = providers
      .map((p) => p.iosScheme)
      .nonNulls
      .where((scheme) => existing.add(scheme.toLowerCase()))
      .toList();
  final count = existing.length;
  stdout.writeln('Merged iOS schemes: $count / $limit.');
  if (count > limit) {
    throw FormatException(
      'Merged iOS scheme count $count exceeds the $limit-entry limit. Select fewer providers or supply --ios-sdk-major for the linked SDK.',
    );
  }
  final entries = array.childElements.length + missing.length;
  if (entries > limit) {
    throw FormatException(
      'The merged plist would contain $entries entries including duplicates. '
      'Remove duplicate schemes in the host app to fit the $limit-entry limit.',
    );
  }
  if (entries > limit - 5) {
    stderr.writeln('Warning: merged iOS plist entries $entries / $limit.');
  }
  if (missing.isEmpty) {
    return false;
  }
  if (index == null) {
    _append(dict, XmlElement.tag('key', children: [XmlText('LSApplicationQueriesSchemes')]));
    _append(dict, array);
  }
  for (final scheme in missing) {
    _append(array, XmlElement.tag('string', children: [XmlText(scheme)]));
  }
  return true;
}

bool _manifest(XmlDocument document, List<ProviderSetup> providers) {
  final root = document.rootElement;
  if (root.name.qualified != 'manifest') {
    throw const FormatException('Expected an Android manifest root.');
  }
  final blocks = root.findElements('queries').toList();
  final target = blocks.firstOrNull ?? XmlElement.tag('queries');
  final existing = blocks
      .expand((b) => b.findElements('package'))
      .map((p) => p.getAttribute('name', namespaceUri: _android))
      .toSet();
  final schemes = <String?>{};
  for (final intent in blocks.expand((b) => b.findElements('intent'))) {
    final constrained =
        intent.findElements('category').isNotEmpty ||
        intent
            .findElements('data')
            .any((data) => data.attributes.any((a) => a.name.local != 'scheme' || a.namespaceUri != _android));
    if (!constrained &&
        intent
            .findElements('action')
            .any((a) => a.getAttribute('name', namespaceUri: _android) == 'android.intent.action.VIEW')) {
      schemes.addAll(intent.findElements('data').map((d) => d.getAttribute('scheme', namespaceUri: _android)));
    }
  }
  final missing = providers.map((p) => p.androidPackage).nonNulls.where(existing.add).toList();
  final missingSchemes = {
    'https',
    for (final provider in providers) ...provider.intentSchemes,
  }.difference(schemes.whereType<String>().toSet());
  if (missing.isEmpty && missingSchemes.isEmpty) {
    return false;
  }
  // Declarations on <queries> can override a prefix from <manifest>.
  final namespaces = <String, String>{
    for (final element in [root, target])
      for (final attribute in element.attributes)
        if (attribute.name.prefix == 'xmlns') attribute.name.local: attribute.value,
  };
  var prefix = namespaces.keys.where((name) => namespaces[name] == _android).firstOrNull;
  if (prefix == null) {
    prefix = 'android';
    for (var suffix = 1; namespaces.containsKey(prefix); suffix++) {
      prefix = 'android$suffix';
    }
    target.setAttribute('xmlns:$prefix', _android);
  }
  if (blocks.isEmpty) {
    _append(root, target);
  }
  for (final package in missing) {
    _append(target, XmlElement.tag('package')..setAttribute('$prefix:name', package));
  }
  for (final scheme in missingSchemes) {
    final intent = XmlElement.tag('intent');
    _append(target, intent);
    _append(intent, XmlElement.tag('action')..setAttribute('$prefix:name', 'android.intent.action.VIEW'));
    _append(intent, XmlElement.tag('data')..setAttribute('$prefix:scheme', scheme));
  }
  return true;
}
