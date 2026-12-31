import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'google_meet': 'assets/google_meet.jpg',
  'jitsi_meet': 'assets/jitsi_meet.jpg',
  'webex': 'assets/webex.png',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'google_meet',
    name: 'Google Meet',
    assetName: providerAssets['google_meet']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'GoogleMeet.open()',
        buttonLabel: 'Open Google Meet',
        runner: OpenAppRunner(GoogleMeet.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open meeting',
        apiLabel: 'GoogleMeet.openMeeting(code)',
        buttonLabel: 'Open meeting',
        fields: const [ActionField(key: 'code', label: 'Code', defaultValue: 'abc-defg-hij')],
        runner: AppActionRunner((v) => GoogleMeet.openMeeting(code: v.value('code'))),
      ),
    ],
  ),
  AppSpec(
    id: 'jitsi_meet',
    name: 'Jitsi Meet',
    assetName: providerAssets['jitsi_meet']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'JitsiMeet.open()',
        buttonLabel: 'Open Jitsi Meet',
        runner: OpenAppRunner(JitsiMeet.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open room',
        apiLabel: 'JitsiMeet.openRoom(instance, room)',
        buttonLabel: 'Open room',
        fields: const [
          ActionField(key: 'instance', label: 'Instance', defaultValue: 'https://meet.jit.si'),
          ActionField(key: 'room', label: 'Room', defaultValue: 'example'),
        ],
        runner: AppActionRunner(
          (v) => JitsiMeet.openRoom(instance: Uri.parse(v.value('instance')), room: v.value('room')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'webex',
    name: 'Webex',
    assetName: providerAssets['webex']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Webex.open()',
        buttonLabel: 'Open Webex',
        runner: OpenAppRunner(Webex.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open room',
        apiLabel: 'Webex.openRoom(tenant, room)',
        buttonLabel: 'Open room',
        fields: const [
          ActionField(key: 'tenant', label: 'Tenant', defaultValue: 'example'),
          ActionField(key: 'room', label: 'Room', defaultValue: 'example'),
        ],
        runner: AppActionRunner((v) => Webex.openRoom(tenant: v.value('tenant'), room: v.value('room'))),
      ),
    ],
  ),
];
