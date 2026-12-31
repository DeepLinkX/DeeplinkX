/// Accepts an HTTPS origin without an account, port, path or access data.
/// No host lookup or server request is made during construction.
bool isInstanceOrigin(Uri instance) =>
    instance.isScheme('https') &&
    instance.host.isNotEmpty &&
    instance.userInfo.isEmpty &&
    !instance.hasPort &&
    !instance.hasQuery &&
    !instance.hasFragment &&
    (instance.path.isEmpty || instance.path == '/') &&
    instance.host.split('.').every((part) => RegExp(r'^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$').hasMatch(part));
