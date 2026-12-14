import 'dart:typed_data';

import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';

/// Checks the common argument types supported by both Android intent channels.
bool isValidIntent(AndroidIntentOption options) {
  final package = options.package?.trim();
  final component = options.componentName?.trim();
  if (package != null && package.isEmpty) {
    return false;
  }
  if (component != null ? component.isEmpty || package == null : options.action?.trim().isNotEmpty != true) {
    return false;
  }
  for (final flag in options.flags ?? const <int>[]) {
    if (flag <= 0 || flag > 0x7fffffff || (flag & (flag - 1)) != 0) {
      return false;
    }
  }
  final extras = options.arguments;
  if (extras != null && !_validExtras(extras, Set.identity())) {
    return false;
  }
  final arrays = options.arrayArguments;
  if (arrays != null) {
    for (final entry in arrays.entries) {
      if ((extras?.containsKey(entry.key) ?? false) || !_validList(entry.value, array: true)) {
        return false;
      }
    }
  }
  return true;
}

bool _validExtras(Map<Object?, Object?> extras, Set<Object> parents) {
  if (!parents.add(extras)) {
    return false;
  }
  for (final entry in extras.entries) {
    if (entry.key is! String) {
      return false;
    }
    final valid = switch (entry.value) {
      String() || bool() || int() || double() => true,
      Uint8List() || Int32List() || Int64List() || Float64List() => true,
      final Map<Object?, Object?> nested => _validExtras(nested, parents),
      final List<Object?> items => _validList(items, array: false),
      _ => false,
    };
    if (!valid) {
      return false;
    }
  }
  parents.remove(extras);
  return true;
}

bool _validList(List<Object?> items, {required bool array}) {
  if (items.isEmpty || items is TypedData) {
    return false;
  }
  // The platform codec chooses Integer or Long for each value independently.
  bool isInt32(int value) => value >= -0x80000000 && value <= 0x7fffffff;
  return switch (items.first) {
    String() => items.every((value) => value is String),
    bool() => array && items.every((value) => value is bool),
    double() => array && items.every((value) => value is double),
    final int first =>
      (array || isInt32(first)) && items.every((value) => value is int && isInt32(value) == isInt32(first)),
    _ => false,
  };
}
