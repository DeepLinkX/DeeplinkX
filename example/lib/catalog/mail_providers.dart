import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'hushmail': 'assets/hushmail.jpg',
  'infomaniak_mail': 'assets/infomaniak_mail.jpg',
  'mail_com': 'assets/mail_com.jpg',
  'mail_ru': 'assets/mail_ru.png',
  'my_mail': 'assets/my_mail.jpg',
  'shortwave': 'assets/shortwave.jpg',
};

/// Mail workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'hushmail',
    name: 'Hushmail',
    assetName: providerAssets['hushmail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Hushmail.open()',
        buttonLabel: 'Open Hushmail',
        runner: OpenAppRunner(Hushmail.open),
      ),
    ],
  ),
  AppSpec(
    id: 'infomaniak_mail',
    name: 'Infomaniak Mail',
    assetName: providerAssets['infomaniak_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'InfomaniakMail.open()',
        buttonLabel: 'Open Infomaniak Mail',
        runner: OpenAppRunner(InfomaniakMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'InfomaniakMail.compose(draft)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
        ],
        runner: AppActionRunner(
          (v) => InfomaniakMail.compose(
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
    id: 'mail_com',
    name: 'mail.com',
    assetName: providerAssets['mail_com']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'MailCom.open()',
        buttonLabel: 'Open mail.com',
        runner: OpenAppRunner(MailCom.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'MailCom.compose(draft)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
        ],
        runner: AppActionRunner(
          (v) => MailCom.compose(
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
  AppSpec(
    id: 'shortwave',
    name: 'Shortwave',
    assetName: providerAssets['shortwave']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Shortwave.open()',
        buttonLabel: 'Open Shortwave',
        runner: OpenAppRunner(Shortwave.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'Shortwave.compose(draft, allowDesktopArguments)',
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
          (v) => Shortwave.compose(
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
