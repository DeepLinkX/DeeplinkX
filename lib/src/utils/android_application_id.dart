/// Whether [value] can identify an Android app in a market request.
bool isAndroidApplicationId(String value) =>
    RegExp(r'^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+$').hasMatch(value);
