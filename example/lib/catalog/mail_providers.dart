import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'em_client': 'assets/em_client.jpg',
  'mailbird': 'assets/mailbird.png',
  'polymail': 'assets/polymail.jpg',
  'spike_mail': 'assets/spike_mail.jpg',
};

/// Mail workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'em_client',
    name: 'eM Client',
    assetName: providerAssets['em_client']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'EmClient.open()',
        buttonLabel: 'Open eM Client',
        runner: OpenAppRunner(EmClient.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'EmClient.compose(draft, allowDesktopArguments)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
          ActionField(
            key: 'desktop',
            label: 'Type YES to allow desktop arguments visible to other processes',
            optional: true,
          ),
        ],
        runner: AppActionRunner(
          (v) => EmClient.compose(
            draft: MailDraft(
              to: [v.value('to')],
              cc: [if (v.optionalValue('cc') case final value?) value],
              bcc: [if (v.optionalValue('bcc') case final value?) value],
              subject: v.optionalValue('subject'),
              body: v.optionalValue('body'),
            ),
            allowDesktopArguments: v.value('desktop') == 'YES',
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'mailbird',
    name: 'Mailbird',
    assetName: providerAssets['mailbird']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Mailbird.open()',
        buttonLabel: 'Open Mailbird',
        runner: OpenAppRunner(Mailbird.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Mailbird.compose(draft, allowDesktopArguments)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
          ActionField(
            key: 'desktop',
            label: 'Type YES to allow desktop arguments visible to other processes',
            optional: true,
          ),
        ],
        runner: AppActionRunner(
          (v) => Mailbird.compose(
            draft: MailDraft(
              to: [v.value('to')],
              cc: [if (v.optionalValue('cc') case final value?) value],
              bcc: [if (v.optionalValue('bcc') case final value?) value],
              subject: v.optionalValue('subject'),
              body: v.optionalValue('body'),
            ),
            allowDesktopArguments: v.value('desktop') == 'YES',
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'polymail',
    name: 'Polymail',
    assetName: providerAssets['polymail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Polymail.open()',
        buttonLabel: 'Open Polymail',
        runner: OpenAppRunner(Polymail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Polymail.compose(draft, allowDesktopArguments)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
          ActionField(
            key: 'desktop',
            label: 'Type YES to allow desktop arguments visible to other processes',
            optional: true,
          ),
        ],
        runner: AppActionRunner(
          (v) => Polymail.compose(
            draft: MailDraft(
              to: [v.value('to')],
              cc: [if (v.optionalValue('cc') case final value?) value],
              bcc: [if (v.optionalValue('bcc') case final value?) value],
              subject: v.optionalValue('subject'),
              body: v.optionalValue('body'),
            ),
            allowDesktopArguments: v.value('desktop') == 'YES',
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'spike_mail',
    name: 'Spike',
    assetName: providerAssets['spike_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'SpikeMail.open()',
        buttonLabel: 'Open Spike',
        runner: OpenAppRunner(SpikeMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'SpikeMail.compose(draft, allowDesktopArguments)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
          ActionField(
            key: 'desktop',
            label: 'Type YES to allow desktop arguments visible to other processes',
            optional: true,
          ),
        ],
        runner: AppActionRunner(
          (v) => SpikeMail.compose(
            draft: MailDraft(
              to: [v.value('to')],
              cc: [if (v.optionalValue('cc') case final value?) value],
              bcc: [if (v.optionalValue('bcc') case final value?) value],
              subject: v.optionalValue('subject'),
              body: v.optionalValue('body'),
            ),
            allowDesktopArguments: v.value('desktop') == 'YES',
          ),
        ),
      ),
    ],
  ),
];
