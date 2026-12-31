/// A single public handle with no scheme, path, query or invitation token.
bool isPublicHandle(String value) => RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(value);

/// Keep numeric post identifiers as decimal text on every platform.
bool isPublicPostId(String value) => RegExp(r'^[1-9][0-9]*$').hasMatch(value);
