import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'gmx_mail': 'assets/gmx_mail.jpg',
  'tuta_mail': 'assets/tuta_mail.jpg',
  'web_de_mail': 'assets/web_de_mail.jpg',
  'yandex_mail': 'assets/yandex_mail.jpg',
  'zoho_mail': 'assets/zoho_mail.jpg',
};

/// Mail workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'gmx_mail',
    name: 'GMX Mail',
    assetName: providerAssets['gmx_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'GmxMail.open()',
        buttonLabel: 'Open GMX Mail',
        runner: OpenAppRunner(GmxMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'GmxMail.compose(draft)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
        ],
        runner: AppActionRunner(
          (v) => GmxMail.compose(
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
    id: 'tuta_mail',
    name: 'Tuta Mail',
    assetName: providerAssets['tuta_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TutaMail.open()',
        buttonLabel: 'Open Tuta Mail',
        runner: OpenAppRunner(TutaMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'TutaMail.compose(draft, allowDesktopArguments)',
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
          (v) => TutaMail.compose(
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
    id: 'web_de_mail',
    name: 'WEB.DE Mail',
    assetName: providerAssets['web_de_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'WebDeMail.open()',
        buttonLabel: 'Open WEB.DE Mail',
        runner: OpenAppRunner(WebDeMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'WebDeMail.compose(draft)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
        ],
        runner: AppActionRunner(
          (v) => WebDeMail.compose(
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
    id: 'yandex_mail',
    name: 'Yandex Mail',
    assetName: providerAssets['yandex_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'YandexMail.open()',
        buttonLabel: 'Open Yandex Mail',
        runner: OpenAppRunner(YandexMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'YandexMail.compose(draft)',
        buttonLabel: 'Compose',
        fields: const [
          ActionField(key: 'to', label: 'To', defaultValue: 'reader@example.org'),
          ActionField(key: 'cc', label: 'CC', optional: true),
          ActionField(key: 'bcc', label: 'BCC', optional: true),
          ActionField(key: 'subject', label: 'Subject', defaultValue: 'Meeting notes', optional: true),
          ActionField(key: 'body', label: 'Body', defaultValue: 'Hello from DeeplinkX', optional: true),
        ],
        runner: AppActionRunner(
          (v) => YandexMail.compose(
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
    id: 'zoho_mail',
    name: 'Zoho Mail',
    assetName: providerAssets['zoho_mail']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'ZohoMail.open()',
        buttonLabel: 'Open Zoho Mail',
        runner: OpenAppRunner(ZohoMail.open),
      ),
      ActionSpec(
        icon: Icons.mail_outline_rounded,
        title: 'Compose',
        apiLabel: 'ZohoMail.compose(draft, allowDesktopArguments)',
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
          (v) => ZohoMail.compose(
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
