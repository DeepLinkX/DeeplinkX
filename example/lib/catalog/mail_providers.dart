import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'betterbird': 'assets/betterbird.png',
  'mailspring': 'assets/mailspring.png',
  'thunderbird': 'assets/thunderbird.png',
};

/// Mail workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'betterbird',
    name: 'Betterbird',
    assetName: providerAssets['betterbird']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Betterbird.open()',
        buttonLabel: 'Open Betterbird',
        runner: OpenAppRunner(Betterbird.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Betterbird.compose(draft, allowDesktopArguments)',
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
          (v) => Betterbird.compose(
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
    id: 'mailspring',
    name: 'Mailspring',
    assetName: providerAssets['mailspring']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Mailspring.open()',
        buttonLabel: 'Open Mailspring',
        runner: OpenAppRunner(Mailspring.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Mailspring.compose(draft, allowDesktopArguments)',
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
          (v) => Mailspring.compose(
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
    id: 'thunderbird',
    name: 'Thunderbird',
    assetName: providerAssets['thunderbird']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Thunderbird.open()',
        buttonLabel: 'Open Thunderbird',
        runner: OpenAppRunner(Thunderbird.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Thunderbird.compose(draft, allowDesktopArguments)',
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
          (v) => Thunderbird.compose(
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
