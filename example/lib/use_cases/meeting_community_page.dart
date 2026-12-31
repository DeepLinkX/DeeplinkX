import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/use_cases/use_case_support.dart';
import 'package:deeplink_x_example/widgets/blocks.dart';
import 'package:deeplink_x_example/widgets/buttons.dart';
import 'package:deeplink_x_example/widgets/inputs.dart';
import 'package:deeplink_x_example/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// Demonstrates meeting and community deeplink workflows.
class MeetingCommunityPage extends StatefulWidget {
  /// Creates the meeting-and-community use case.
  const MeetingCommunityPage({this.deeplinkX, super.key});

  /// Optional launcher override used by widget tests.
  final DeeplinkX? deeplinkX;

  @override
  State<MeetingCommunityPage> createState() => _MeetingCommunityPageState();
}

class _MeetingCommunityPageState extends State<MeetingCommunityPage> {
  late final DeeplinkX _deeplinkX = widget.deeplinkX ?? DeeplinkX();
  final _meetingIdController = TextEditingController();
  final _meetingPasswordController = TextEditingController();
  final _displayNameController = TextEditingController(text: 'DeeplinkX Guest');
  final _teamIdController = TextEditingController();
  final _channelIdController = TextEditingController();
  final _meetCode = TextEditingController();
  final _webexTenant = TextEditingController();
  final _webexRoom = TextEditingController();
  final _jitsiInstance = TextEditingController(text: 'https://meet.jit.si');
  final _jitsiRoom = TextEditingController();
  bool _launching = false;

  @override
  void dispose() {
    _meetingIdController.dispose();
    _meetingPasswordController.dispose();
    _displayNameController.dispose();
    _teamIdController.dispose();
    _channelIdController.dispose();
    _meetCode.dispose();
    _webexTenant.dispose();
    _webexRoom.dispose();
    _jitsiInstance.dispose();
    _jitsiRoom.dispose();
    super.dispose();
  }

  Future<void> _launch(AppAction action) async {
    if (_launching) {
      return;
    }
    setState(() => _launching = true);
    final result = await _deeplinkX.launchAction(action);
    if (!mounted) {
      return;
    }
    setState(() => _launching = false);
    showLaunchResult(context, succeeded: result.succeeded);
  }

  Future<void> _joinMeeting() async {
    final meetingId = _meetingIdController.text.trim();
    if (meetingId.isEmpty) {
      showInputError(context, 'Enter a Zoom meeting ID.');
      return;
    }
    await _launch(
      Zoom.joinMeeting(
        meetingId: meetingId,
        password: _meetingPasswordController.text.trim().isEmpty ? null : _meetingPasswordController.text.trim(),
        displayName: _displayNameController.text.trim().isEmpty ? null : _displayNameController.text.trim(),
      ),
    );
  }

  bool _validMeeting(String id) {
    final room = RegExp(r'^[A-Za-z0-9_-]+$');
    if (id == 'meet') {
      return RegExp(r'^[a-z]{3}-[a-z]{4}-[a-z]{3}$').hasMatch(_meetCode.text.trim());
    }
    if (id == 'webex') {
      return RegExp(r'^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$').hasMatch(_webexTenant.text.trim()) &&
          room.hasMatch(_webexRoom.text.trim());
    }
    final server = Uri.tryParse(_jitsiInstance.text.trim());
    return server != null &&
        server.isScheme('https') &&
        server.host.isNotEmpty &&
        server.userInfo.isEmpty &&
        !server.hasPort &&
        !server.hasQuery &&
        !server.hasFragment &&
        server.path.isEmpty &&
        room.hasMatch(_jitsiRoom.text.trim());
  }

  Widget _meetingCard(String name, String id, List<LabeledField> fields, AppAction Function() action) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: BlockCard(
      child: Column(
        children: [
          for (final field in fields) Padding(padding: const EdgeInsets.only(bottom: 12), child: field),
          AccentButton(
            key: ValueKey('join-$id'),
            label: 'Open $name',
            icon: Icons.videocam_rounded,
            onPressed: () async {
              if (!_validMeeting(id)) {
                showInputError(context, 'Check the $name meeting details.');
                return;
              }
              final target = action();
              await _launch(target);
            },
          ),
        ],
      ),
    ),
  );

  Future<void> _openChannel() async {
    final teamId = _teamIdController.text.trim();
    final channelId = _channelIdController.text.trim();
    if (teamId.isEmpty || channelId.isEmpty) {
      showInputError(context, 'Enter both Slack workspace and channel IDs.');
      return;
    }
    await _launch(Slack.openChannel(teamId: teamId, channelId: channelId));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          const ScreenHeader(title: 'Meeting & Community'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              children: [
                FormCard(
                  assetName: 'assets/zoom.png',
                  title: 'Join a Zoom meeting',
                  fields: [
                    LabeledField(
                      key: const ValueKey('zoom-meeting-id'),
                      label: 'Meeting ID',
                      controller: _meetingIdController,
                      placeholder: '0000000000 (replace before launching)',
                      keyboardType: TextInputType.number,
                    ),
                    LabeledField(label: 'Password (optional)', controller: _meetingPasswordController),
                    LabeledField(label: 'Display name (optional)', controller: _displayNameController),
                  ],
                  buttonIcon: Icons.videocam_rounded,
                  buttonLabel: 'Join meeting',
                  buttonKey: const ValueKey('join-zoom'),
                  onPressed: _joinMeeting,
                ),
                const SizedBox(height: 12),
                FormCard(
                  assetName: 'assets/slack.png',
                  title: 'Open a Slack channel',
                  fields: [
                    LabeledField(
                      key: const ValueKey('slack-team-id'),
                      label: 'Workspace ID',
                      controller: _teamIdController,
                      placeholder: 'T00000000 (replace before launching)',
                    ),
                    LabeledField(
                      key: const ValueKey('slack-channel-id'),
                      label: 'Channel ID',
                      controller: _channelIdController,
                      placeholder: 'C00000000 (replace before launching)',
                    ),
                  ],
                  buttonIcon: Icons.forum_rounded,
                  buttonLabel: 'Open channel',
                  buttonKey: const ValueKey('open-slack'),
                  onPressed: _openChannel,
                ),
                _meetingCard('Google Meet', 'meet', [
                  LabeledField(
                    key: const ValueKey('meet-code'),
                    label: 'Google Meet code',
                    controller: _meetCode,
                    placeholder: 'abc-defg-hij',
                  ),
                ], () => GoogleMeet.openMeeting(code: _meetCode.text.trim())),
                _meetingCard('Webex', 'webex', [
                  LabeledField(
                    key: const ValueKey('webex-tenant'),
                    label: 'Webex site name',
                    controller: _webexTenant,
                    placeholder: 'company',
                  ),
                  LabeledField(key: const ValueKey('webex-room'), label: 'Personal room', controller: _webexRoom),
                ], () => Webex.openRoom(tenant: _webexTenant.text.trim(), room: _webexRoom.text.trim())),
                _meetingCard(
                  'Jitsi Meet',
                  'jitsi',
                  [
                    LabeledField(
                      key: const ValueKey('jitsi-server'),
                      label: 'Jitsi Meet server',
                      controller: _jitsiInstance,
                      keyboardType: TextInputType.url,
                    ),
                    LabeledField(key: const ValueKey('jitsi-room'), label: 'Room', controller: _jitsiRoom),
                  ],
                  () =>
                      JitsiMeet.openRoom(instance: Uri.parse(_jitsiInstance.text.trim()), room: _jitsiRoom.text.trim()),
                ),
                if (_launching)
                  const Center(
                    child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
