/// Validates an international number without inferring the caller's region.
String normalizeInternationalNumber(String input) {
  final digits = input.trim().replaceAll(RegExp('[ ()-]'), '').replaceFirst(RegExp(r'^\+'), '');
  if (!RegExp(r'^[1-9][0-9]{0,14}$').hasMatch(digits)) {
    throw ArgumentError('Include the country code and use at most 15 digits.');
  }
  return digits;
}
