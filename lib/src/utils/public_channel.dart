/// A single public handle with no scheme, path, query or invitation token.
bool isPublicHandle(String value) => RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(value);
