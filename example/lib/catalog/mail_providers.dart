import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'mail_ru': 'assets/mail_ru.png',
  'my_mail': 'assets/my_mail.jpg',
};

/// Mail workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'mail_ru',
    name: 'Mail.ru',
    assetName: providerAssets['mail_ru']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MailRu.open()',
        buttonLabel: 'Open Mail.ru',
        runner: OpenAppRunner(MailRu.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'MailRu.compose(draft)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
        ],
        runner: AppActionRunner(
          (v) => MailRu.compose(
            draft: MailDraft(
              to: [v.value('to')],
              cc: [if (v.optionalValue('cc') case final value?) value],
              bcc: [if (v.optionalValue('bcc') case final value?) value],
              subject: v.optionalValue('subject'),
              body: v.optionalValue('body'),
            ),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'my_mail',
    name: 'myMail',
    assetName: providerAssets['my_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MyMail.open()',
        buttonLabel: 'Open myMail',
        runner: OpenAppRunner(MyMail.open),
      ),
    ],
  ),
];
