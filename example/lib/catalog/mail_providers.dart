import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'airmail': 'assets/airmail.jpg',
  'apple_mail': 'assets/apple_mail.jpg',
  'spark': 'assets/spark.jpg',
};

/// Mail workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'airmail',
    name: 'Airmail',
    assetName: providerAssets['airmail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Airmail.open()',
        buttonLabel: 'Open Airmail',
        runner: OpenAppRunner(Airmail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Airmail.compose(draft, allowDesktopArguments)',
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
          (v) => Airmail.compose(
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
    id: 'apple_mail',
    name: 'Apple Mail',
    assetName: providerAssets['apple_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'AppleMail.open()',
        buttonLabel: 'Open Apple Mail',
        runner: OpenAppRunner(AppleMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'AppleMail.compose(draft, allowDesktopArguments)',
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
          (v) => AppleMail.compose(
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
    id: 'spark',
    name: 'Spark',
    assetName: providerAssets['spark']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Spark.open()',
        buttonLabel: 'Open Spark',
        runner: OpenAppRunner(Spark.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Spark.compose(draft, allowDesktopArguments)',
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
          (v) => Spark.compose(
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
