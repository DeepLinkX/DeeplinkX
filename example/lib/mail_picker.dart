import 'package:deeplink_x/deeplink_x.dart';
import 'package:material_ui/material_ui.dart';

/// Offers only visible clients. Dismissing the picker cancels the request.
Future<DeeplinkLaunchResult?> chooseMailClient(BuildContext context, Map<MailApp, String> clients) async {
  final launcher = DeeplinkX();
  final installed = await launcher.filterInstalledApps(clients.keys.toList());
  if (!context.mounted) {
    return null;
  }
  final selected = await showDialog<MailApp>(
    context: context,
    builder: (context) => SimpleDialog(
      title: Text(installed.isEmpty ? 'No available mail apps' : 'Choose a mail app'),
      children: [
        for (final client in installed)
          SimpleDialogOption(onPressed: () => Navigator.pop(context, client), child: Text(clients[client]!)),
        SimpleDialogOption(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      ],
    ),
  );
  if (selected == null) {
    return null;
  }
  return launcher.launchMailApp([selected]);
}
